import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/logic/media_permission_view_model.dart';
import 'package:keepsift/logic/trash_view_model.dart';

import '../support/fake_cleanup.dart';
import '../support/fake_permissions.dart';

const _day = Duration.millisecondsPerDay;
final _now = DateTime.utc(2026, 12, 7, 12);

TrashItem trashed(int id, {int size = 100, int? days, bool video = false}) =>
    TrashItem(
      id: id,
      isVideo: video,
      sizeBytes: size,
      expiresAtMillis: days == null
          ? null
          : _now.millisecondsSinceEpoch + days * _day,
      name: 'IMG_$id.jpg',
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeCleanupRepository repository;
  late FakePermissions permissions;
  late MediaPermissionViewModel access;
  late TrashViewModel model;

  setUp(() {
    repository = FakeCleanupRepository();
    permissions = FakePermissions();
    access = MediaPermissionViewModel(permissions);
    model = TrashViewModel(repository, access);
  });

  tearDown(() {
    model.dispose();
    access.dispose();
  });

  test('is loading until the first read', () async {
    final read = Completer<List<TrashItem>>();
    repository.trashContents = read.future;

    final refreshing = model.refresh();
    expect(model.status, TrashStatus.loading);
    read.complete([trashed(1)]);
    await refreshing;

    expect(model.status, TrashStatus.ready);
  });

  test(
    'lists the latest moved first and adds up what the trash holds',
    () async {
      repository.trashContents = [
        trashed(1, size: 100, days: 3),
        trashed(2, size: 200),
        trashed(3, size: 300, days: 27),
        trashed(4, size: 400, days: 3),
      ];

      await model.refresh();

      // Latest moved expires last; no expiry goes to the end.
      expect(model.items.map((i) => i.id), [3, 1, 4, 2]);
      expect(model.heldBytes, 1000);
    },
  );

  test('an empty trash is empty', () async {
    await model.refresh();

    expect(model.status, TrashStatus.empty);
    expect(model.heldBytes, 0);
  });

  test('a failed first read fails, and a retry reads again', () async {
    repository.trashContents = Exception('query');

    await model.refresh();
    expect(model.status, TrashStatus.failed);

    repository.trashContents = [trashed(1)];
    await model.refresh();
    expect(model.status, TrashStatus.ready);
  });

  test('a failed later read keeps the list', () async {
    repository.trashContents = [trashed(1)];
    await model.refresh();

    repository.trashContents = Exception('query');
    await model.refresh();

    expect(model.status, TrashStatus.ready);
    expect(model.items.map((i) => i.id), [1]);
  });

  test('a read already running is not started twice', () async {
    final read = Completer<List<TrashItem>>();
    repository.trashContents = read.future;

    final first = model.refresh();
    final second = model.refresh();
    read.complete([]);
    await Future.wait([first, second]);

    expect(repository.trashReads, 1);
  });

  test(
    'reads again when photo access changes, once the trash was read',
    () async {
      await access.refresh();
      await pumpEventQueue();
      expect(repository.trashReads, 0);

      await model.refresh();
      permissions.mediaState = MediaPermission.denied;
      await access.refresh();
      await pumpEventQueue();

      expect(repository.trashReads, 2);
    },
  );

  group('days left', () {
    test('round up', () {
      final expires = _now.millisecondsSinceEpoch + 2 * _day + 1;
      expect(daysLeft(expires, _now), 3);
    });

    test('are at least one, even past the expiry', () {
      expect(daysLeft(_now.millisecondsSinceEpoch + 1000, _now), 1);
      expect(daysLeft(_now.millisecondsSinceEpoch - _day, _now), 1);
    });
  });
}
