import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/logic/cleanup_view_model.dart';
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

  group('selection', () {
    setUp(() async {
      repository.trashContents = [
        trashed(1, size: 100, days: 3),
        trashed(2, size: 200, days: 2),
        trashed(3, size: 300, days: 1),
      ];
      await model.refresh();
    });

    test('count and bytes follow the items picked', () {
      model.toggle(1);
      model.toggle(3);
      model.toggle(1);
      model.toggle(2);

      expect(model.isSelected(1), isFalse);
      expect(model.selectedCount, 2);
      expect(model.selectedBytes, 500);
    });

    test('select all picks every item, and clears once all are picked', () {
      model.toggle(2);
      expect(model.allSelected, isFalse);

      model.toggleAll();
      expect(model.allSelected, isTrue);
      expect(model.selectedCount, 3);

      model.toggleAll();
      expect(model.selectedCount, 0);
    });

    test('an item that left the trash leaves the selection', () async {
      model.toggleAll();
      repository.trashContents = [trashed(2, size: 200, days: 2)];

      await model.refresh();

      expect(model.selectedCount, 1);
      expect(model.selectedBytes, 200);
    });

    test('an item that arrives after select all is not selected', () async {
      model.toggleAll();
      repository.trashContents = [
        trashed(1, size: 100, days: 3),
        trashed(2, size: 200, days: 2),
        trashed(3, size: 300, days: 1),
        trashed(4, size: 400, days: 30),
      ];

      await model.refresh();

      expect(model.isSelected(4), isFalse);
      expect(model.allSelected, isFalse);
    });
  });

  group('restore and delete', () {
    setUp(() async {
      repository.trashContents = [
        trashed(1, size: 100, days: 3),
        trashed(2, size: 200, days: 2),
        trashed(3, size: 300, days: 1),
      ];
      await model.refresh();
    });

    test('restores the selection, then reads the trash again', () async {
      model.toggle(3);
      model.toggle(1);

      final outcome = await model.restoreSelected();

      // As listed, not as picked.
      expect(repository.restoreCalls, [
        [1, 3],
      ]);
      expect(outcome.doneIds, [1, 3]);
      expect(outcome.doneBytes, 200);
      expect(outcome.failed, 0);
      expect(model.items.map((i) => i.id), [2]);
      expect(model.heldBytes, 200);
      expect(model.selectedCount, 0);
    });

    test('deletes the selection for good', () async {
      model.toggle(2);
      repository.answers.add(
        CleanupOutcome(doneIds: [2], failedIds: [], doneBytes: 200),
      );

      final outcome = await model.deleteSelected();

      expect(repository.actions, [CleanupAction.deletePermanently]);
      expect(repository.calls, [
        [2],
      ]);
      expect(outcome.doneIds, [2]);
      expect(outcome.doneBytes, 200);
    });

    test('a dismissed dialog keeps the selection', () async {
      model.toggleAll();
      repository.restoreAnswers.add(null);

      final outcome = await model.restoreSelected();

      expect(outcome.doneIds, isEmpty);
      expect(outcome.failed, 0);
      expect(model.selectedCount, 3);
    });

    test('items the system left in the trash stay selected', () async {
      model.toggleAll();
      repository.restoreAnswers.add(
        CleanupOutcome(doneIds: [1], failedIds: [2, 3], doneBytes: 100),
      );

      final outcome = await model.restoreSelected();

      expect(outcome.doneIds, [1]);
      expect(outcome.failed, 2);
      expect(model.isSelected(2), isTrue);
      expect(model.isSelected(3), isTrue);
    });

    test('a failed batch counts as failed and stays selected', () async {
      model.toggle(1);
      model.toggle(2);
      repository.answers.add(Exception('bridge'));

      final outcome = await model.deleteSelected();

      expect(outcome.doneIds, isEmpty);
      expect(outcome.failed, 2);
      expect(model.selectedCount, 2);
    });

    test('what another app took out of the trash is not asked for', () async {
      model.toggleAll();
      // 2 was restored in a gallery app since the last read.
      repository.trashContents = [
        trashed(1, size: 100, days: 3),
        trashed(3, size: 300, days: 1),
      ];

      await model.deleteSelected();

      expect(repository.calls, [
        [1, 3],
      ]);
    });

    test('opens no dialog when the trash cannot be read first', () async {
      model.toggleAll();
      repository.trashContents = Exception('query');

      final outcome = await model.deleteSelected();

      expect(repository.calls, isEmpty);
      expect(outcome.doneIds, isEmpty);
      expect(outcome.failed, 3);
      expect(model.selectedCount, 3);
      expect(model.busy, isFalse);
    });

    test('nothing can be picked while a dialog is open', () async {
      model.toggle(1);
      final dialog = Completer<CleanupOutcome?>();
      repository.restoreAnswers.add(dialog.future);

      final restoring = model.restoreSelected();
      expect(model.busy, isTrue);
      await pumpEventQueue();
      model.toggle(2);
      model.toggleAll();
      expect(model.selectedCount, 1);

      dialog.complete(null);
      await restoring;
      expect(model.busy, isFalse);
    });

    test(
      'a read that started before the dialog closed is not the last',
      () async {
        model.toggle(1);
        final dialog = Completer<CleanupOutcome?>();
        repository.restoreAnswers.add(dialog.future);
        final restoring = model.restoreSelected();
        await pumpEventQueue();
        final stale = Completer<List<TrashItem>>();
        repository.trashContents = stale.future;
        final resumed = model.refresh();

        dialog.complete(moved([1]));
        await pumpEventQueue();
        repository.trashContents = [trashed(2, size: 200, days: 2)];
        stale.complete([
          trashed(1, size: 100, days: 3),
          trashed(2, size: 200, days: 2),
        ]);
        await Future.wait([restoring, resumed]);

        expect(model.items.map((i) => i.id), [2]);
      },
    );
  });

  group('more than one dialog', () {
    const size = CleanupViewModel.batchSize;

    setUp(() async {
      repository.trashContents = [
        for (var id = 1; id <= size + 5; id++) trashed(id, size: 1),
      ];
      await model.refresh();
      model.toggleAll();
    });

    test('one dialog per 2000 items', () async {
      final outcome = await model.restoreSelected();

      expect(repository.restoreCalls.map((c) => c.length), [size, 5]);
      expect(outcome.doneIds.length, size + 5);
    });

    test('a later dialog dismissed stops there, with no failure', () async {
      repository.restoreAnswers.addAll([
        moved([1, 2, 3]),
        null,
      ]);

      final outcome = await model.restoreSelected();

      expect(repository.restoreCalls.length, 2);
      expect(outcome.doneIds, [1, 2, 3]);
      expect(outcome.failed, 0);
    });

    test('a batch that throws stops the dialogs after it', () async {
      repository.answers.add(Exception('bridge'));

      final outcome = await model.deleteSelected();

      expect(repository.calls.length, 1);
      expect(outcome.failed, size);
    });
  });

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
