import 'dart:typed_data';

import 'core_api.g.dart';

/// Photo details and thumbnails from the native index.
class MediaRepository {
  MediaRepository(this._api);

  static const thumbnailSize = 256;
  // About 15 KB each: a few screens of cards, not the whole library.
  static const _cacheLimit = 200;

  final CoreHostApi _api;
  final _thumbnails = <int, Future<Uint8List?>>{};

  Future<List<MediaItem>> items(List<int> ids) => _api.mediaItems(ids);

  /// Null when native cannot make one; a miss is not cached, so a later ask retries.
  Future<Uint8List?> thumbnail(int mediaId) {
    final cached = _thumbnails.remove(mediaId);
    final future = cached ?? _load(mediaId);
    _thumbnails[mediaId] = future;
    if (_thumbnails.length > _cacheLimit) {
      _thumbnails.remove(_thumbnails.keys.first);
    }
    return future;
  }

  Future<Uint8List?> _load(int mediaId) async {
    try {
      final bytes = await _api.thumbnail(mediaId, thumbnailSize);
      if (bytes == null) _thumbnails.remove(mediaId);
      return bytes;
    } catch (_) {
      _thumbnails.remove(mediaId);
      return null;
    }
  }
}
