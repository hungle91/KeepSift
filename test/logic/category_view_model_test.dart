import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/logic/category_view_model.dart';
import 'package:keepsift/logic/media_permission_view_model.dart';

import '../support/fake_media.dart';
import '../support/fake_permissions.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeMediaRepository media;
  late FakePermissions permissions;
  late MediaPermissionViewModel access;
  late CategoryViewModel model;

  // Ids 1..n, the biggest first: id 1 has the most bytes.
  void fill(int n, {CategoryKind kind = CategoryKind.video}) {
    media.categories[kind] = [
      for (var i = 1; i <= n; i++)
        sampleCategoryItem(i, size: (n - i + 1) * 100),
    ];
  }

  List<int> ids() => [for (final i in model.items) i.media.id];

  setUp(() {
    media = FakeMediaRepository();
    permissions = FakePermissions();
    access = MediaPermissionViewModel(permissions);
    model = CategoryViewModel(CategoryKind.video, media, access, pageSize: 3);
  });

  tearDown(() {
    model.dispose();
    access.dispose();
  });

  test('loading until the first page arrives', () async {
    fill(5);
    expect(model.status, CategoryStatus.loading);

    await model.refresh();

    expect(model.status, CategoryStatus.ready);
    expect(ids(), [1, 2, 3]);
    expect(model.totalCount, 5);
    expect(model.totalBytes, 1500);
    expect(model.hasMore, isTrue);
  });

  test('an empty category is empty, not failed', () async {
    await model.refresh();

    expect(model.status, CategoryStatus.empty);
    expect(model.totalBytes, 0);
  });

  test('a first read that fails shows failed until a retry works', () async {
    fill(2);
    media.pageError = StateError('bridge');
    await model.refresh();
    expect(model.status, CategoryStatus.failed);

    media.pageError = null;
    await model.refresh();

    expect(model.status, CategoryStatus.ready);
    expect(ids(), [1, 2]);
  });

  test('loadMore asks after the last item and ends on a short page', () async {
    fill(5);
    await model.refresh();

    await model.loadMore();

    expect(ids(), [1, 2, 3, 4, 5]);
    expect(media.pageCalls.last.after?.media.id, 3);
    expect(model.hasMore, isFalse);
    final calls = media.pageCalls.length;
    await model.loadMore();
    expect(media.pageCalls.length, calls);
  });

  test('a page that fails keeps the list and retries', () async {
    fill(5);
    await model.refresh();
    media.pageError = StateError('bridge');
    media.pageErrorAfterFirst = true;

    await model.loadMore();

    expect(ids(), [1, 2, 3]);
    expect(model.moreFailed, isTrue);
    expect(model.status, CategoryStatus.ready);

    media.pageError = null;
    await model.loadMore();

    expect(ids(), [1, 2, 3, 4, 5]);
    expect(model.moreFailed, isFalse);
  });

  test('two loadMore calls at once read one page', () async {
    fill(9);
    await model.refresh();

    await Future.wait([model.loadMore(), model.loadMore()]);

    expect(ids(), [1, 2, 3, 4, 5, 6]);
  });

  test('nothing is selected at first; selecting sums the bytes', () async {
    fill(3);
    await model.refresh();
    expect(model.selectedCount, 0);

    model.toggle(1);
    model.toggle(3);

    expect(model.selectedIds, [1, 3]);
    expect(model.selectedBytes, 300 + 100);
    model.toggle(1);
    expect(model.isSelected(1), isFalse);
  });

  test('a read again covers what was loaded and keeps what survives', () async {
    fill(8);
    await model.refresh();
    await model.loadMore();
    await model.loadMore();
    model.toggle(1);
    model.toggle(7);
    media.categories[CategoryKind.video]!.removeWhere((i) => i.media.id == 7);

    await model.refresh();

    expect(media.pageCalls.last.limit, 8);
    expect(media.pageCalls.last.after, isNull);
    expect(ids(), [1, 2, 3, 4, 5, 6, 8]);
    expect(model.selectedIds, [1]);
    expect(model.totalCount, 7);
  });

  test('a read again that fails keeps the list', () async {
    fill(4);
    await model.refresh();
    media.pageError = StateError('bridge');

    await model.refresh();

    expect(model.status, CategoryStatus.ready);
    expect(ids(), [1, 2, 3]);
  });

  test('removeItems drops the items, the selection and their bytes', () async {
    fill(3);
    await model.refresh();
    model.toggle(1);
    model.toggle(2);

    model.removeItems([1, 99]);

    expect(ids(), [2, 3]);
    expect(model.selectedIds, [2]);
    expect(model.totalCount, 2);
    expect(model.totalBytes, 300);
  });

  test('removing every item leaves the category empty', () async {
    fill(2);
    await model.refresh();

    model.removeItems([1, 2]);

    expect(model.status, CategoryStatus.empty);
  });

  test('a page that lands after a read again is dropped', () async {
    fill(9);
    await model.refresh();
    final gate = Completer<void>();
    media.pageGate = gate.future;
    final paging = model.loadMore();
    media.pageGate = null;
    media.categories[CategoryKind.video]!.removeWhere((i) => i.media.id == 2);

    await model.refresh();
    gate.complete();
    await paging;

    expect(ids(), [1, 3, 4]);
  });

  test('removing every loaded item while more remain reads again', () async {
    fill(8);
    await model.refresh();
    model.toggle(1);
    media.categories[CategoryKind.video]!.removeWhere((i) => i.media.id <= 3);

    model.removeItems([1, 2, 3]);
    await pumpEventQueue();

    expect(model.status, CategoryStatus.ready);
    expect(ids(), [4, 5, 6]);
    expect(model.totalCount, 5);
  });

  test('a change of access reads again once loaded', () async {
    permissions.mediaState = MediaPermission.limited;
    await access.refresh();
    fill(2);
    await model.refresh();
    final calls = media.pageCalls.length;
    media.categories[CategoryKind.video]!.add(sampleCategoryItem(9, size: 50));

    permissions.mediaState = MediaPermission.granted;
    await access.refresh();
    await pumpEventQueue();

    expect(media.pageCalls.length, calls + 1);
    expect(ids(), [1, 2, 9]);
  });

  test('access taken away reads nothing until it comes back', () async {
    await access.refresh();
    fill(2);
    await model.refresh();
    final calls = media.pageCalls.length;

    permissions.mediaState = MediaPermission.denied;
    await access.refresh();
    await pumpEventQueue();
    expect(model.accessDenied, isTrue);
    expect(media.pageCalls.length, calls);

    permissions.mediaState = MediaPermission.granted;
    await access.refresh();
    await pumpEventQueue();
    expect(model.accessDenied, isFalse);
    expect(media.pageCalls.length, calls + 1);
  });
}
