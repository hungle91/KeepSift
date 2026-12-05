import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/logic/other_bytes.dart';

StorageSummary summary({int? audio = 5, int free = 40}) => StorageSummary(
  totalBytes: 100,
  freeBytes: free,
  imageBytes: 10,
  videoBytes: 20,
  audioBytes: audio,
);

void main() {
  test('used minus the known categories', () {
    expect(otherBytes(summary()), 25);
  });

  test('audio without permission stays in Other', () {
    expect(otherBytes(summary(audio: null)), 30);
  });

  test('never negative', () {
    expect(otherBytes(summary(free: 90)), 0);
  });
}
