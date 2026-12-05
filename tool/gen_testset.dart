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
  // Four scenes per outing, minutes apart, so W alone cannot separate them.
  final time =
      _epoch + (index ~/ 4) * 180 * _minute + (index % 4) * 2 * _minute;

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

// Screens of one app share their chrome, so they are hard negatives. The three
// layouts spread the distances from nearly identical to clearly different.
List<TestImage> _screenshots(Random random) {
  final result = <TestImage>[];
  var time = _epoch;
  for (var app = 0; app < 3; app++) {
    final accent = _color(random, 200);
    for (var screen = 0; screen < 4; screen++) {
      final content = random.nextInt(1 << 30);
      final group = 'app${app}_screen$screen';
      img.Image draw(int clock) {
        final random = Random(content);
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
        final white = img.ColorRgb8(255, 255, 255);
        box(0, 0, 360, 80, accent);
        // Clock and battery are all that differ between near copies.
        box(12, 6, 20 + clock % 17, 10, white);
        box(320, 6, 10 + clock % 23, 10, white);
        box(16, 40, 140, 18, white);
        switch (app) {
          case 0: // A list.
            for (var i = 0; i < 9; i++) {
              final y = 96 + i * 70;
              box(16, y, 48, 48, faint);
              box(80, y + 6, 80 + random.nextInt(160), 12, ink);
              box(80, y + 30, 120 + random.nextInt(150), 10, faint);
            }
          case 1: // A photo grid.
            for (var y = 84; y < 740; y += 110) {
              for (var x = 0; x < 360; x += 90) {
                box(x + 2, y, 86, 106, _color(random));
              }
            }
          default: // A chat.
            for (var y = 96; y < 700; y += 40 + random.nextInt(60)) {
              final w = 100 + random.nextInt(180);
              final mine = random.nextBool();
              box(mine ? 344 - w : 16, y, w, 36, mine ? accent : faint);
            }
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

// Each room has one lamp that dominates the picture; the faint objects are all
// that tell its photos apart. Photos of different rooms differ more.
List<TestImage> _dark(Random random) {
  final result = <TestImage>[];
  for (var room = 0; room < 3; room++) {
    final lampX = (room + 1) * _width ~/ 4;
    for (var i = 0; i < 4; i++) {
      final image = _paint(
        _color(random, 12),
        _color(random, 12),
        [
          for (var n = 0; n < 3; n++)
            (
              x: random.nextInt(_width),
              y: random.nextInt(_height),
              rx: 10 + random.nextInt(40),
              ry: 10 + random.nextInt(40),
              color: _color(random, 30),
            ),
        ],
        random.nextInt(1 << 30),
        noise: 3,
      );
      for (final p in image) {
        final glow = max(0, 40 - (p.x - lampX).abs() ~/ 10);
        p
          ..r = min(255, p.r + glow)
          ..g = min(255, p.g + glow)
          ..b = min(255, p.b + glow);
      }
      final n = room * 4 + i;
      result.add(TestImage('dark$n', 'dark', _epoch + n * 10000, image));
    }
  }
  return result;
}

void main(List<String> args) {
  final seed = args.isEmpty ? 1 : int.parse(args[0]);
  final out = Directory(args.length > 1 ? args[1] : 'build/testset');
  final set = buildTestSet(seed: seed);
  // Stale images from another run would not match the labels.
  final images = Directory('${out.path}/images');
  if (images.existsSync()) {
    // Never wipe a folder this tool did not write.
    if (!File('${out.path}/images.csv').existsSync()) {
      stderr.writeln('${images.path} exists without images.csv; not deleting.');
      exit(1);
    }
    images.deleteSync(recursive: true);
  }
  images.createSync(recursive: true);
  for (final i in set) {
    File('${images.path}/${i.name}').writeAsBytesSync(i.bytes);
  }
  File('${out.path}/images.csv').writeAsStringSync(imagesCsv(set));
  File('${out.path}/pairs.csv').writeAsStringSync(pairsCsv(set));
  stdout.writeln('${set.length} images in ${out.path} (seed $seed)');
}
