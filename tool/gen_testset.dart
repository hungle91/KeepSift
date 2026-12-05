// Writes the synthetic labeled photo set (SYSTEM_DESIGN §11). Run from the repo
// root; output stays under build/ and is never committed:
//   dart run tool/gen_testset.dart [seed] [output dir]
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:image/image.dart' as img;

const _width = 640, _height = 480;
const _minute = 60 * 1000;
const _epoch = 1750000000000;

class TestImage {
  TestImage(
    this.group,
    this.variant,
    this.takenAt,
    img.Image image, {
    int quality = 92,
    String suffix = '',
  }) : name = '${group}_$variant$suffix.jpg',
       width = image.width,
       height = image.height,
       bytes = img.encodeJpg(image, quality: quality);

  /// Images of one group show the same picture; every other pair differs.
  final String group;
  final String variant;
  final int takenAt;
  final String name;
  final int width, height;
  final Uint8List bytes;
}

List<TestImage> buildTestSet({required int seed, int scenes = 40}) {
  final random = Random(seed);
  return [
    for (var i = 0; i < scenes; i++) ..._scene(random, 'scene$i', i),
    ..._screenshots(random),
    ..._dark(random),
  ];
}

String imagesCsv(List<TestImage> set) => [
  'file,width,height,group,variant,taken_at_ms',
  for (final i in set)
    '${i.name},${i.width},${i.height},${i.group},${i.variant},${i.takenAt}',
  '',
].join('\n');

String pairsCsv(List<TestImage> set) => [
  'a,b,same',
  for (var a = 0; a < set.length; a++)
    for (var b = a + 1; b < set.length; b++)
      '${set[a].name},${set[b].name},${set[a].group == set[b].group ? 1 : 0}',
  '',
].join('\n');

typedef _Shape = ({int x, int y, int rx, int ry, img.Color color});

List<TestImage> _scene(Random random, String group, int index) {
  final top = _color(random), bottom = _color(random);
  final shapes = [
    for (var i = 0; i < 12; i++)
      (
        x: random.nextInt(_width),
        y: random.nextInt(_height),
        rx: 20 + random.nextInt(140),
        ry: 20 + random.nextInt(110),
        color: _color(random),
      ),
  ];
  final grain = random.nextInt(1 << 30);
  final original = _paint(top, bottom, shapes, grain);
  // Scenes sit hours apart, so only pictures of one moment share a window.
  final time = _epoch + index * 180 * _minute;

  TestImage variant(String name, img.Image image, {int quality = 92}) =>
      TestImage(group, name, time, image, quality: quality);

  final dx = (_width * 0.04).round(), dy = (_height * 0.04).round();
  final result = [
    variant('original', original),
    variant('resized', img.copyResize(original, width: 320)),
    variant('requality', original, quality: 40),
    variant(
      'cropped',
      img.copyCrop(
        original,
        x: dx,
        y: dy,
        width: _width - 2 * dx,
        height: _height - 2 * dy,
      ),
    ),
    variant(
      'brightness',
      img.adjustColor(
        original.clone(),
        brightness: random.nextBool() ? 1.2 : 0.8,
      ),
    ),
    variant('rotated', img.copyRotate(original, angle: 90)),
  ];

  // Gaps run from seconds to past the 10 minute window, so recall varies with W.
  var shot = time;
  var moved = shapes;
  for (var i = 0; i < 3; i++) {
    shot += const [2000, 30000, 4 * _minute, 12 * _minute][random.nextInt(4)];
    final jitterX = random.nextInt(13) - 6, jitterY = random.nextInt(9) - 4;
    moved = [
      for (final (n, s) in moved.indexed)
        (
          // The first two shapes are the moving subjects.
          x: s.x + jitterX + (n < 2 ? random.nextInt(31) - 15 : 0),
          y: s.y + jitterY,
          rx: s.rx,
          ry: s.ry,
          color: s.color,
        ),
    ];
    result.add(
      TestImage(
        group,
        'burst',
        shot,
        _paint(top, bottom, moved, grain + i + 1),
        suffix: '$i',
      ),
    );
  }
  return result;
}

img.Image _paint(
  img.Color top,
  img.Color bottom,
  List<_Shape> shapes,
  int grain, {
  int noise = 6,
}) {
  final image = img.Image(width: _width, height: _height);
  for (final p in image) {
    final t = p.y / (_height - 1);
    p
      ..r = top.r + (bottom.r - top.r) * t
      ..g = top.g + (bottom.g - top.g) * t
      ..b = top.b + (bottom.b - top.b) * t;
  }
  for (final s in shapes) {
    for (var y = max(0, s.y - s.ry); y < min(_height, s.y + s.ry); y++) {
      for (var x = max(0, s.x - s.rx); x < min(_width, s.x + s.rx); x++) {
        final dx = (x - s.x) / s.rx, dy = (y - s.y) / s.ry;
        if (dx * dx + dy * dy <= 1) image.setPixel(x, y, s.color);
      }
    }
  }
  final random = Random(grain);
  for (final p in image) {
    final n = random.nextInt(2 * noise + 1) - noise;
    p
      ..r = (p.r + n).clamp(0, 255)
      ..g = (p.g + n).clamp(0, 255)
      ..b = (p.b + n).clamp(0, 255);
  }
  return image;
}

img.Color _color(Random random, [int limit = 256]) => img.ColorRgb8(
  random.nextInt(limit),
  random.nextInt(limit),
  random.nextInt(limit),
);

// Different screens of three apps, each with a near copy taken a moment later.
// The screens of one app share their chrome and are hard negatives.
List<TestImage> _screenshots(Random random) {
  final result = <TestImage>[];
  var time = _epoch - 60 * _minute;
  for (var app = 0; app < 3; app++) {
    final accent = _color(random, 200);
    for (var screen = 0; screen < 4; screen++) {
      final rows = [
        for (var i = 0; i < 9; i++)
          (title: 80 + random.nextInt(160), body: 120 + random.nextInt(150)),
      ];
      final group = 'app${app}_screen$screen';
      img.Image draw(int clock) {
        final image = img.Image(width: 360, height: 800)
          ..clear(img.ColorRgb8(250, 250, 250));
        void box(int x, int y, int w, int h, img.Color color) => img.fillRect(
          image,
          x1: x,
          y1: y,
          x2: x + w - 1,
          y2: y + h - 1,
          color: color,
        );
        final ink = img.ColorRgb8(60, 60, 60);
        final faint = img.ColorRgb8(170, 170, 170);
        box(0, 0, 360, 80, accent);
        // Clock and battery are all that differ between near copies.
        box(12, 6, 20 + clock % 17, 10, img.ColorRgb8(255, 255, 255));
        box(320, 6, 10 + clock % 23, 10, img.ColorRgb8(255, 255, 255));
        box(16, 40, 140, 18, img.ColorRgb8(255, 255, 255));
        for (final (i, row) in rows.indexed) {
          final y = 96 + i * 70;
          box(16, y, 48, 48, faint);
          box(80, y + 6, row.title, 12, ink);
          box(80, y + 30, row.body, 10, faint);
        }
        box(0, 740, 360, 60, img.ColorRgb8(230, 230, 230));
        return image;
      }

      final clock = random.nextInt(1000);
      time += 10000;
      result
        ..add(TestImage(group, 'screenshot', time, draw(clock)))
        ..add(
          TestImage(group, 'screenshot_near', time + 5000, draw(clock + 7)),
        );
    }
  }
  return result;
}

List<TestImage> _dark(Random random) => [
  for (var i = 0; i < 12; i++)
    TestImage(
      'dark$i',
      'dark',
      _epoch - 30 * _minute + i * 10000,
      _paint(
        _color(random, 24),
        _color(random, 24),
        [
          for (var n = 0; n < 4; n++)
            (
              x: random.nextInt(_width),
              y: random.nextInt(_height),
              rx: 20 + random.nextInt(80),
              ry: 20 + random.nextInt(80),
              color: _color(random, 48),
            ),
        ],
        random.nextInt(1 << 30),
        noise: 4,
      ),
    ),
];

void main(List<String> args) {
  final seed = args.isEmpty ? 1 : int.parse(args[0]);
  final out = Directory(args.length > 1 ? args[1] : 'build/testset');
  final set = buildTestSet(seed: seed);
  // Stale images from another run would not match the labels.
  final images = Directory('${out.path}/images');
  if (images.existsSync()) images.deleteSync(recursive: true);
  images.createSync(recursive: true);
  for (final i in set) {
    File('${images.path}/${i.name}').writeAsBytesSync(i.bytes);
  }
  File('${out.path}/images.csv').writeAsStringSync(imagesCsv(set));
  File('${out.path}/pairs.csv').writeAsStringSync(pairsCsv(set));
  stdout.writeln('${set.length} images in ${out.path} (seed $seed)');
}
