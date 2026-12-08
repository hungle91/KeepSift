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

CategoryItem sampleCategoryItem(int id, {int size = 1000000, String? name}) =>
    CategoryItem(
      media: sampleItem(id, size: size),
      name: name ?? 'IMG_$id.jpg',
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

  /// What [categoryPage] serves, any order; it pages them largest first.
  final categories = <CategoryKind, List<CategoryItem>>{};

  /// Thrown by [categoryPage] when set. With [pageErrorAfterFirst] only the
  /// pages after the first throw it.
  Object? pageError;
  var pageErrorAfterFirst = false;
  Future<void>? pageGate;
  final pageCalls = <({CategoryItem? after, int limit})>[];

  @override
  Future<CategoryPage> categoryPage(
    CategoryKind kind, {
    CategoryItem? after,
    required int limit,
  }) async {
    pageCalls.add((after: after, limit: limit));
    await pageGate;
    if (pageError case final error?
        when after != null || !pageErrorAfterFirst) {
      throw error;
    }
    final all = [...?categories[kind]]
      ..sort((a, b) {
        final bySize = b.media.sizeBytes.compareTo(a.media.sizeBytes);
        return bySize != 0 ? bySize : a.media.id.compareTo(b.media.id);
      });
    final start = after == null
        ? 0
        : all.indexWhere((i) => i.media.id == after.media.id) + 1;
    return CategoryPage(
      items: all.skip(start).take(limit).toList(),
      totalCount: after == null ? all.length : null,
      totalBytes: after == null
          ? all.fold<int>(0, (sum, i) => sum + i.media.sizeBytes)
          : null,
    );
  }

  final opened = <({int id, CategoryKind kind})>[];
  var canOpen = true;

  @override
  Future<bool> openMedia(int mediaId, CategoryKind kind) async {
    opened.add((id: mediaId, kind: kind));
    return canOpen;
  }
}
