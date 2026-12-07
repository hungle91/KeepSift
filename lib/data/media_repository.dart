import 'dart:typed_data';

import 'core_api.g.dart';

/// Photo details and thumbnails from the native index.
class MediaRepository {
  MediaRepository(this._api);

  static const thumbnailSize = 256;
  static const photoSize = 2048;
  // About 15 KB each: a few screens of cards, not the whole library.
  static const _cacheLimit = 200;

  final CoreHostApi _api;
  final _thumbnails = <(int, int), Future<Uint8List?>>{};

  Future<List<MediaItem>> items(List<int> ids) => _api.mediaItems(ids);

  /// Largest first, read from MediaStore. [after] is the last item of the page
  /// before; the first page has none and carries the totals.
  Future<CategoryPage> categoryPage(
    CategoryKind kind, {
    CategoryItem? after,
    required int limit,
  }) => _api.categoryPage(kind, after?.media.sizeBytes, after?.media.id, limit);

  /// False when no app on the device can open it.
  Future<bool> openMedia(int mediaId, {required bool video}) =>
      _api.openMedia(mediaId, video);

  /// Null when native cannot make one; a miss is not cached, so a later ask retries.
  Future<Uint8List?> thumbnail(
    int mediaId, {
    int size = thumbnailSize,
    bool video = false,
  }) {
    final key = (mediaId, size);
    final cached = _thumbnails.remove(key);
    final future = cached ?? _load(key, video);
    _thumbnails[key] = future;
    if (_thumbnails.length > _cacheLimit) {
      _thumbnails.remove(_thumbnails.keys.first);
    }
    return future;
  }

  /// A large preview for the viewer; null when it cannot be made. Not cached: it
  /// would be megabytes each.
  Future<Uint8List?> photo(int mediaId) async {
    try {
      return await _api.thumbnail(mediaId, photoSize, false);
    } catch (_) {
      return null;
    }
  }

  Future<Uint8List?> _load((int, int) key, bool video) async {
    try {
      final bytes = await _api.thumbnail(key.$1, key.$2, video);
      if (bytes == null) _thumbnails.remove(key);
      return bytes;
    } catch (_) {
      _thumbnails.remove(key);
      return null;
    }
  }
}
