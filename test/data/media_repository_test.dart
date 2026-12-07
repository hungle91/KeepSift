import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/media_repository.dart';

class _Api extends CoreHostApi {
  final calls = <int>[];

  /// Ids with no thumbnail.
  final missing = <int>{};
  final failing = <int>{};

  @override
  Future<Uint8List?> thumbnail(int mediaId, int size, bool video) async {
    calls.add(mediaId);
    if (failing.contains(mediaId)) throw StateError('bridge');
    return missing.contains(mediaId) ? null : Uint8List.fromList([mediaId]);
  }
}

void main() {
  late _Api api;
  late MediaRepository repository;

  setUp(() {
    api = _Api();
    repository = MediaRepository(api);
  });

  test('a thumbnail is asked for once while it stays cached', () async {
    final first = repository.thumbnail(1);
    final second = repository.thumbnail(1);

    expect(await first, [1]);
    expect(await second, [1]);
    expect(api.calls, [1]);
  });

  test('no thumbnail is not cached, so the next ask tries again', () async {
    api.missing.add(1);

    expect(await repository.thumbnail(1), isNull);
    api.missing.clear();

    expect(await repository.thumbnail(1), [1]);
    expect(api.calls, [1, 1]);
  });

  test('a failed call reads as no thumbnail and is not cached', () async {
    api.failing.add(1);

    expect(await repository.thumbnail(1), isNull);
    api.failing.clear();

    expect(await repository.thumbnail(1), [1]);
  });

  test('the oldest thumbnails leave when the cache is full', () async {
    for (var id = 0; id < 201; id++) {
      await repository.thumbnail(id);
    }
    api.calls.clear();

    await repository.thumbnail(200);
    await repository.thumbnail(0);

    expect(api.calls, [0]);
  });
}
