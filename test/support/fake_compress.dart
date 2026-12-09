import 'dart:async';

import 'package:keepsift/data/compress_repository.dart';
import 'package:keepsift/data/core_api.g.dart';

import 'fake_media.dart';

class FakeCompressRepository implements CompressRepository {
  /// What [candidates] serves, any order; it pages them largest first.
  var photos = <MediaItem>[];

  /// What [compressed] serves, newest id first.
  var done = <MediaItem>[];

  /// Thrown by [candidates] when set.
  Object? candidatesError;

  /// Pages [candidates] gives back empty before the real one, each with a
  /// cursor, as motion photos left out would.
  var emptyPages = 0;

  /// Awaited by [candidates] for every page after the first.
  Future<void>? pageGate;
  final candidateCalls = <({int? afterSize, int? afterId, int limit})>[];

  @override
  Future<CompressPage> candidates({
    int? afterSize,
    int? afterId,
    required int limit,
  }) async {
    candidateCalls.add((afterSize: afterSize, afterId: afterId, limit: limit));
    if (afterId != null) await pageGate;
    if (candidatesError case final error?) throw error;
    if (emptyPages > 0 && afterId == null) {
      emptyPages--;
      return CompressPage(items: [], afterSize: 1 << 40, afterId: 0);
    }
    final all = [...photos]
      ..sort((a, b) {
        final bySize = b.sizeBytes.compareTo(a.sizeBytes);
        return bySize != 0 ? bySize : a.id.compareTo(b.id);
      });
    final rest = afterSize == null
        ? all
        : all.where(
            (p) =>
                p.sizeBytes < afterSize ||
                p.sizeBytes == afterSize && p.id > afterId!,
          );
    final page = rest.take(limit).toList();
    final more = page.length == limit && rest.length > limit;
    return CompressPage(
      items: page,
      afterSize: more ? page.last.sizeBytes : null,
      afterId: more ? page.last.id : null,
    );
  }

  @override
  Future<List<MediaItem>> compressed({int? afterId, required int limit}) async {
    final all = [...done]..sort((a, b) => b.id.compareTo(a.id));
    return all
        .where((p) => afterId == null || p.id < afterId)
        .take(limit)
        .toList();
  }

  /// Answers [estimate]; the default halves the sizes. A [Future] is awaited first.
  Future<CompressEstimate> Function(List<int> ids, CompressLevel level)?
  onEstimate;
  final estimates = <(List<int>, CompressLevel)>[];

  @override
  Future<CompressEstimate> estimate(List<int> ids, CompressLevel level) {
    estimates.add((ids, level));
    if (onEstimate case final answer?) return answer(ids, level);
    final bytes = ids.length * 2000000;
    return Future.value(
      CompressEstimate(bytesBefore: bytes, bytesAfter: bytes ~/ 2),
    );
  }

  /// Thrown by [start] when set.
  Object? startError;
  final started = <(List<int>, CompressLevel)>[];

  @override
  Future<void> start(List<int> ids, CompressLevel level) async {
    if (startError case final error?) throw error;
    started.add((ids, level));
  }
}

/// Photos 1..[n], largest first, 2 MB each less a little.
List<MediaItem> photoList(int n) => [
  for (var i = 1; i <= n; i++) sampleItem(i, size: 2000000 - i),
];
