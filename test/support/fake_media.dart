import 'dart:typed_data';

import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/media_repository.dart';

MediaItem sampleItem(int id, {int size = 1000000, String? folder = 'Camera'}) =>
    MediaItem(
      id: id,
      uri: 'content://media/external_primary/images/media/$id',
      sizeBytes: size,
      dateMillis: 1750000000000 + id * 1000,
      folder: folder,
      width: 4000,
      height: 3000,
    );

class FakeMediaRepository implements MediaRepository {
  /// What [items] knows; an id missing here is "gone from the index".
  final known = <int, MediaItem>{};

  /// Thrown by [items] when set; a [Future] is awaited first.
  Object? itemsError;
  Future<void>? itemsGate;
  var itemCalls = 0;

  @override
  Future<List<MediaItem>> items(List<int> ids) async {
    itemCalls++;
    await itemsGate;
    if (itemsError case final error?) throw error;
    return [for (final id in ids) ?known[id]];
  }

  /// What [photo] returns by id; an id missing here is "cannot open".
  final photos = <int, Uint8List>{};
  Future<void>? photoGate;

  @override
  Future<Uint8List?> photo(int mediaId) async {
    await photoGate;
    return photos[mediaId];
  }

  @override
  Future<Uint8List?> thumbnail(
    int mediaId, {
    int size = 256,
    bool video = false,
  }) async => null;
}
