import 'core_api.g.dart';

/// What S12 and S13 read and start through the native compression engine
/// (SYSTEM_DESIGN §5.5).
class CompressRepository {
  CompressRepository(this._api);

  final CoreHostApi _api;

  /// JPEG photos worth compressing, largest first. Continue after the previous
  /// page's [CompressPage.afterSize] and [CompressPage.afterId].
  Future<CompressPage> candidates({
    int? afterSize,
    int? afterId,
    required int limit,
  }) => _api.compressCandidates(afterSize, afterId, limit);

  /// Compressed originals and copies, newest id first; a page shorter than
  /// [limit] is the last.
  Future<List<MediaItem>> compressed({int? afterId, required int limit}) =>
      _api.compressedItems(afterId, limit);

  /// Throws when no sample photo can be read.
  Future<CompressEstimate> estimate(List<int> ids, CompressLevel level) =>
      _api.compressEstimate(ids, level);

  /// Throws a `busy` error while a scan or another compression runs.
  Future<void> start(List<int> ids, CompressLevel level) =>
      _api.startCompress(ids, level);

  Stream<CompressEvent> get events => compressEvents();

  Future<void> cancel() => _api.cancelCompress();

  Future<bool> takeOpenRequest() => _api.takeOpenCompressRequest();

  /// The originals of [pairs] whose copy is still there and unchanged, so
  /// they may go to the trash.
  Future<List<int>> originalsStillPaired(List<CompressedPair> pairs) =>
      _api.compressedOriginals(pairs);
}
