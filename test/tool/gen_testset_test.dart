import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

import '../../tool/gen_testset.dart';

void main() {
  late List<TestImage> set;
  setUpAll(() => set = buildTestSet(seed: 1, scenes: 2));

  TestImage one(String group, String variant) =>
      set.singleWhere((i) => i.group == group && i.variant == variant);

  test('the same seed gives the same files', () {
    final again = buildTestSet(seed: 1, scenes: 2);
    expect(again.map((i) => i.name), set.map((i) => i.name));
    for (var i = 0; i < set.length; i++) {
      expect(again[i].bytes, set[i].bytes, reason: set[i].name);
      expect(again[i].takenAt, set[i].takenAt);
    }
  });

  test('another seed gives other pictures', () {
    final other = buildTestSet(seed: 2, scenes: 2);
    expect(other.first.bytes, isNot(set.first.bytes));
  });

  test('every variant kind of the spec is present', () {
    expect(set.map((i) => i.variant).toSet(), {
      'original',
      'resized',
      'requality',
      'cropped',
      'brightness',
      'rotated',
      'burst',
      'screenshot',
      'screenshot_near',
      'dark',
    });
  });

  test('variants change what they say they change', () {
    img.Image decode(String variant) =>
        img.decodeJpg(one('scene0', variant).bytes)!;
    final original = decode('original');
    expect(decode('resized').width, lessThan(original.width));
    expect(decode('cropped').width, lessThan(original.width));
    expect(decode('rotated').width, original.height);
    expect(
      one('scene0', 'requality').bytes.length,
      lessThan(one('scene0', 'original').bytes.length),
    );
  });

  test('every unordered pair is labeled, same group means positive', () {
    final lines = pairsCsv(set).trim().split('\n');
    expect(lines.first, 'a,b,same');
    expect(lines.length - 1, set.length * (set.length - 1) ~/ 2);
    final a = one('scene0', 'original').name;
    expect(lines, contains('$a,${one('scene0', 'resized').name},1'));
    expect(lines, contains('$a,${one('scene1', 'original').name},0'));
  });

  test('hard negatives are close in time so W cannot separate them', () {
    for (final variant in ['dark', 'screenshot']) {
      final items = set.where((i) => i.variant == variant).toList();
      expect(items.length, greaterThan(1));
      expect(items.map((i) => i.group).toSet().length, items.length);
      final times = items.map((i) => i.takenAt).toList()..sort();
      expect(times.last - times.first, lessThan(10 * 60 * 1000));
    }
  });

  // A rough stand-in for the dHash of §5.3, only to check the set is useful.
  int distance(TestImage a, TestImage b) {
    List<bool> hash(TestImage i) {
      final small = img.copyResize(
        img.decodeJpg(i.bytes)!,
        width: 9,
        height: 8,
        interpolation: img.Interpolation.average,
      );
      return [
        for (var y = 0; y < 8; y++)
          for (var x = 0; x < 8; x++)
            img.getLuminance(small.getPixel(x, y)) >
                img.getLuminance(small.getPixel(x + 1, y)),
      ];
    }

    final ha = hash(a), hb = hash(b);
    return [
      for (var n = 0; n < 64; n++)
        if (ha[n] != hb[n]) n,
    ].length;
  }

  List<int> negatives(String variant) {
    final items = set.where((i) => i.variant == variant).toList();
    return [
      for (var a = 0; a < items.length; a++)
        for (var b = a + 1; b < items.length; b++) distance(items[a], items[b]),
    ]..sort();
  }

  test('some dark and screenshot negatives look alike, some do not', () {
    for (final variant in ['dark', 'screenshot']) {
      final distances = negatives(variant);
      final close = distances.where((d) => d <= 10).length;
      expect(close, greaterThan(distances.length ~/ 20), reason: variant);
      expect(
        close,
        lessThan(distances.length * 3 ~/ 4),
        reason: '$variant $distances',
      );
    }
  });

  test('different scenes are also taken within one window', () {
    final gap =
        one('scene1', 'original').takenAt - one('scene0', 'original').takenAt;
    expect(gap.abs(), lessThan(10 * 60 * 1000));
  });

  test('the manifest lists each image with size, group and time', () {
    final lines = imagesCsv(set).trim().split('\n');
    expect(lines.first, 'file,width,height,group,variant,taken_at_ms');
    expect(lines.length - 1, set.length);
    final item = one('scene0', 'rotated');
    expect(
      lines,
      contains('${item.name},480,640,scene0,rotated,${item.takenAt}'),
    );
  });
}
