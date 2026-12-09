import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/logic/results_view_model.dart';
import 'package:keepsift/logic/scan_view_model.dart';

import '../support/fake_media.dart';
import '../support/fake_scan.dart';

DupGroup dup(
  int id,
  GroupType type,
  List<int> members, {
  int? keep,
  int reclaimable = 0,
}) => DupGroup(
  groupId: id,
  type: type,
  memberIds: members,
  keepId: keep ?? members.first,
  reasonCode: 'earliest',
  reasonParams: {'count': '${members.length}', 'size': '1000000'},
  bytesReclaimable: reclaimable,
);

/// Exact [1,2,3] keeping 2, burst [4,5], exact [6,7], similar [8,9].
ScanResult result({int skipped = 4}) => ScanResult(
  groups: [
    dup(1, GroupType.exact, [1, 2, 3], keep: 2, reclaimable: 2000000),
    dup(2, GroupType.burst, [4, 5], reclaimable: 1000000),
    dup(3, GroupType.exact, [6, 7], reclaimable: 1000000),
    dup(4, GroupType.similar, [8, 9], reclaimable: 1000000),
  ],
  bytesReclaimable: 5000000,
  scannedCount: 50,
  skippedCount: skipped,
);

void main() {
  late FakeScanRepository scanRepository;
  late ScanViewModel scan;
  late FakeMediaRepository media;
  late ResultsViewModel model;

  Future<void> settle() => pumpEventQueue();

  setUp(() {
    scanRepository = FakeScanRepository(stored: result());
    scan = ScanViewModel(scanRepository);
    media = FakeMediaRepository();
    for (var id = 1; id <= 9; id++) {
      media.known[id] = sampleItem(id, size: id * 100);
    }
    model = ResultsViewModel(scan, media);
  });

  tearDown(() {
    model.dispose();
    scan.dispose();
  });

  group('loading', () {
    test('is loading until the stored result is known', () async {
      expect(model.status, ResultsStatus.loading);

      await scan.load();
      await settle();

      expect(model.status, ResultsStatus.ready);
    });

    test('is loading while the item details are read', () async {
      final gate = Completer<void>();
      media.itemsGate = gate.future;

      await scan.load();
      await settle();
      expect(model.status, ResultsStatus.loading);

      gate.complete();
      await settle();
      expect(model.status, ResultsStatus.ready);
    });

    test(
      'a result with no group ends the loading of one still reading',
      () async {
        final gate = Completer<void>();
        media.itemsGate = gate.future;
        await scan.load();
        await settle();
        expect(model.status, ResultsStatus.loading);

        scanRepository.emit(
          ScanResult(
            groups: [],
            bytesReclaimable: 0,
            scannedCount: 1,
            skippedCount: 0,
          ),
        );
        await settle();
        expect(model.status, ResultsStatus.empty);

        gate.complete();
        await settle();
        expect(model.status, ResultsStatus.empty);
      },
    );

    test('progress of a new scan does not notify', () async {
      await scan.load();
      await settle();
      var calls = 0;
      model.addListener(() => calls++);

      scanRepository.emit(
        ScanProgress(
          mode: ScanMode.standard,
          stage: ScanStage.indexing,
          done: 1,
          total: 2,
        ),
      );
      await settle();

      expect(calls, 0);
    });

    test('reads the details of every member once', () async {
      await scan.load();
      await settle();

      expect(media.itemCalls, 1);
    });
  });

  group('groups', () {
    setUp(() async {
      await scan.load();
      await settle();
    });

    test('keep the order native sent and leave out similar groups', () {
      expect(model.groups.map((g) => g.id), [1, 2, 3]);
    });

    test('put the kept photo first', () {
      expect(model.groups.first.items.map((i) => i.id), [2, 1, 3]);
      expect(model.groups.first.keeper.id, 2);
    });

    test('totals count the groups shown', () {
      expect(model.bytesReclaimable, 4000000);
      expect(model.skippedCount, 4);
      expect(model.scannedCount, 50);
    });

    test('a group whose photo left the index is dropped', () async {
      media.known.remove(5);
      scanRepository.emit(result());
      await settle();

      expect(model.groups.map((g) => g.id), [1, 3]);
      expect(model.bytesReclaimable, 3000000);
    });
  });

  group('similar groups', () {
    setUp(() async {
      await scan.load();
      await settle();
    });

    test('are kept apart from the groups S04 lists', () {
      expect(model.similarGroups.map((g) => g.id), [4]);
      expect(model.groupById(4), isNotNull);
      expect(model.similarBytes, 1000000);
      expect(model.similarStatus, ResultsStatus.ready);
    });

    test('are not selected from the start, unlike identical ones', () {
      expect(model.isSelected(9), isFalse);
      expect(model.isSelected(8), isFalse);
      expect(model.isSelected(3), isTrue);
    });

    test('are selected like any group once the user asks', () {
      model.toggleGroup(model.similarGroups.single);

      expect(model.selectedIdsIn(ResultsScope.similar), [9]);
      expect(model.groupChecked(model.similarGroups.single), isTrue);
    });

    test('keep their selection apart from the groups S04 lists', () {
      model.toggleGroup(model.similarGroups.single);

      expect(model.selectedCountIn(ResultsScope.similar), 1);
      expect(model.selectedIdsIn(ResultsScope.similar), [9]);
      expect(model.selectedBytesIn(ResultsScope.similar), 900);
      // The exact groups start selected: [1, 3] and [7], none of them similar.
      expect(model.selectedIdsIn(ResultsScope.listed).toSet(), {1, 3, 7});
      expect(model.selectedCount, 3);
    });

    test('are not counted in what S04 would clean up', () {
      model.toggleGroup(model.similarGroups.single);

      expect(model.selectedIds, isNot(contains(9)));
    });

    test('lose the photos a cleanup removed', () {
      model.removeItems([9]);

      expect(model.similarGroups, isEmpty);
      expect(model.similarStatus, ResultsStatus.empty);
    });

    test('are empty when the scan found none', () async {
      scanRepository.emit(
        ScanResult(
          groups: [
            dup(1, GroupType.exact, [1, 2], reclaimable: 100),
          ],
          bytesReclaimable: 100,
          scannedCount: 5,
          skippedCount: 0,
        ),
      );
      await settle();

      expect(model.similarStatus, ResultsStatus.empty);
      expect(model.status, ResultsStatus.ready);
    });
  });

  group('empty', () {
    test('no groups', () async {
      scanRepository.stored = ScanResult(
        groups: [],
        bytesReclaimable: 0,
        scannedCount: 3856,
        skippedCount: 4,
      );
      await scan.load();
      await settle();

      expect(model.status, ResultsStatus.empty);
    });

    test('only similar groups', () async {
      scanRepository.stored = ScanResult(
        groups: [
          dup(1, GroupType.similar, [8, 9]),
        ],
        bytesReclaimable: 1,
        scannedCount: 10,
        skippedCount: 0,
      );
      await scan.load();
      await settle();

      expect(model.status, ResultsStatus.empty);
    });
  });

  group('failure', () {
    test('a failed read of the stored result', () async {
      scanRepository.stored = PlatformException(code: 'channel-error');
      await scan.load();
      await settle();

      expect(model.status, ResultsStatus.failed);
    });

    test('a failed read of the details', () async {
      media.itemsError = PlatformException(code: 'channel-error');
      await scan.load();
      await settle();

      expect(model.status, ResultsStatus.failed);
    });

    test('a finished scan recovers from a failed read', () async {
      scanRepository.stored = PlatformException(code: 'channel-error');
      await scan.load();
      await settle();

      scanRepository.emit(result());
      await settle();

      expect(model.status, ResultsStatus.ready);
    });
  });

  group('selection', () {
    setUp(() async {
      await scan.load();
      await settle();
    });

    test('exact groups are selected but the kept photo', () {
      expect(model.isSelected(1), isTrue);
      expect(model.isSelected(2), isFalse);
      expect(model.isSelected(3), isTrue);
      expect(model.isSelected(6), isFalse);
      expect(model.isSelected(7), isTrue);
    });

    test('burst groups are not selected', () {
      expect(model.isSelected(4), isFalse);
      expect(model.isSelected(5), isFalse);
    });

    test('count and bytes follow the selected photos', () {
      expect(model.selectedCount, 3);
      expect(model.selectedBytes, 100 + 300 + 700);
    });

    test('a group is checked when all but the kept photo are selected', () {
      final groups = model.groups;
      expect(model.groupChecked(groups[0]), isTrue);
      expect(model.groupChecked(groups[1]), isFalse);
    });

    test('toggling a checked group clears it', () {
      model.toggleGroup(model.groups[0]);

      expect(model.groupChecked(model.groups[0]), isFalse);
      expect(model.isSelected(1), isFalse);
      expect(model.isSelected(3), isFalse);
      expect(model.selectedCount, 1);
    });

    test('toggling an unchecked group selects all but the kept photo', () {
      model.toggleGroup(model.groups[1]);

      expect(model.isSelected(4), isFalse);
      expect(model.isSelected(5), isTrue);
      expect(model.groupChecked(model.groups[1]), isTrue);
    });

    test('toggling notifies', () {
      var calls = 0;
      model.addListener(() => calls++);

      model.toggleGroup(model.groups[0]);

      expect(calls, 1);
    });

    test('a group with a photo cleared is not checked', () {
      model.toggleGroup(model.groups[0]);
      model.toggleGroup(model.groups[0]);
      expect(model.groupChecked(model.groups[0]), isTrue);
    });

    test('after a new kept photo, the group box can select the old one', () {
      final exact = model.groupById(1)!;

      model.setKeeper(exact, 1);
      expect(model.groupChecked(exact), isFalse);

      model.toggleGroup(exact);
      expect(model.selectedIds, containsAll([2, 3]));
      expect(model.isSelected(1), isFalse);
      expect(model.groupChecked(exact), isTrue);
    });

    test('a new result selects afresh', () async {
      model.toggleGroup(model.groups[0]);
      model.toggleGroup(model.groups[1]);

      scanRepository.emit(result(skipped: 0));
      await settle();

      expect(model.isSelected(1), isTrue);
      expect(model.isSelected(5), isFalse);
      expect(model.skippedCount, 0);
    });

    group('with groups that share a photo', () {
      // Native puts no photo in two groups (scanGroups); these break that on purpose.
      // 3 is kept in group 2 but removable in group 1; 6 is kept in group 3 but
      // removable in group 4; 1 is removable in groups 1 and 5.
      setUp(() async {
        scanRepository.emit(
          ScanResult(
            groups: [
              dup(1, GroupType.exact, [1, 2, 3], keep: 2),
              dup(2, GroupType.exact, [3, 4], keep: 3),
              dup(3, GroupType.exact, [6, 8], keep: 6),
              dup(4, GroupType.burst, [6, 7], keep: 7),
              dup(5, GroupType.exact, [1, 5], keep: 5),
            ],
            bytesReclaimable: 1,
            scannedCount: 8,
            skippedCount: 0,
          ),
        );
        await settle();
      });

      test('a photo kept in one group is not preselected by another', () {
        expect(model.isSelected(3), isFalse);
        expect(model.groupChecked(model.groups[0]), isTrue);
      });

      test('a photo kept in one group is not selected by toggling another', () {
        model.toggleGroup(model.groups[3]);

        expect(model.isSelected(6), isFalse);
        expect(model.isSelected(7), isFalse);
        expect(model.groupChecked(model.groups[3]), isFalse);
      });

      test('a photo in two groups counts once', () {
        expect(model.selectedCount, 3);
        expect(model.selectedBytes, 100 + 400 + 800);
      });
    });
  });

  group('filter', () {
    setUp(() async {
      await scan.load();
      await settle();
    });

    test('all shows every group', () {
      expect(model.filter, ResultFilter.all);
      expect(model.visibleGroups.map((g) => g.id), [1, 2, 3]);
    });

    test('exact and burst show their own groups', () {
      model.setFilter(ResultFilter.exact);
      expect(model.visibleGroups.map((g) => g.id), [1, 3]);

      model.setFilter(ResultFilter.burst);
      expect(model.visibleGroups.map((g) => g.id), [2]);
    });

    test('changing it keeps the selection, hidden photos included', () {
      model.setFilter(ResultFilter.burst);

      expect(model.visibleGroups.map((g) => g.id), [2]);
      expect(model.selectedCount, 3);
      expect(model.selectedBytes, 1100);
    });

    test('a filter with no group shows none', () async {
      scanRepository.emit(
        ScanResult(
          groups: [
            dup(1, GroupType.exact, [1, 2]),
          ],
          bytesReclaimable: 1,
          scannedCount: 2,
          skippedCount: 0,
        ),
      );
      await settle();
      model.setFilter(ResultFilter.burst);

      expect(model.status, ResultsStatus.ready);
      expect(model.visibleGroups, isEmpty);
    });
  });

  group('after a cleanup', () {
    // Burst [4,5] grows a third photo here, so one can leave and the group stay.
    ScanResult withBurstOfThree() => ScanResult(
      groups: [
        dup(1, GroupType.exact, [1, 2, 3], keep: 2, reclaimable: 400),
        dup(2, GroupType.burst, [4, 5, 10], reclaimable: 1500),
        dup(3, GroupType.exact, [6, 7], reclaimable: 700),
      ],
      bytesReclaimable: 2600,
      scannedCount: 50,
      skippedCount: 0,
    );

    setUp(() async {
      media.known[10] = sampleItem(10, size: 1000);
      scanRepository.stored = withBurstOfThree();
      await scan.load();
      await settle();
    });

    test('the moved photos leave their groups and the selection', () {
      model.toggle(5);

      model.removeItems([1, 5]);

      final burst = model.groupById(2)!;
      expect(burst.items.map((i) => i.id), [4, 10]);
      expect(burst.bytesReclaimable, 1000);
      expect(burst.reasonParams['count'], '2');
      expect(model.isSelected(1), isFalse);
      expect(model.isSelected(3), isTrue);
      expect(model.selectedCount, 2);
    });

    test('a group left with one photo goes', () {
      model.removeItems([7]);

      expect(model.groupById(3), isNull);
      expect(model.groups.map((g) => g.id), [1, 2]);
      expect(model.bytesReclaimable, 400 + 1500);
    });

    test('a group whose kept photo went elsewhere leaves the selection', () {
      expect(model.isSelected(7), isTrue);

      model.removeItems([6]);

      expect(model.groupById(3), isNull);
      expect(model.isSelected(7), isFalse);
      expect(model.selectedIds, unorderedEquals([1, 3]));
      expect(model.selectedBytes, 100 + 300);
    });

    test('a kept photo the user picked stays kept', () {
      model.setKeeper(model.groupById(2)!, 5);
      model.toggle(4);

      model.removeItems([4]);

      final burst = model.groupById(2)!;
      expect(burst.keeper.id, 5);
      expect(burst.items.map((i) => i.id), [5, 10]);
      expect(burst.keeperChanged, isTrue);
    });

    test('the stored result is read again without starting afresh', () async {
      model.toggleGroup(model.groupById(1)!);
      scanRepository.stored = ScanResult(
        groups: [
          dup(2, GroupType.burst, [4, 5, 10], reclaimable: 1500),
        ],
        bytesReclaimable: 1500,
        scannedCount: 50,
        skippedCount: 0,
      );

      model.removeItems([7]);
      await settle();

      expect(scan.result!.groups, hasLength(1));
      expect(model.isSelected(1), isFalse);
      expect(model.groups.map((g) => g.id), [1, 2]);
      expect(media.itemCalls, 1);
    });

    test('an undo puts back the groups, kept photos and selection', () {
      model.setKeeper(model.groupById(2)!, 5);
      model.toggle(4);
      model.toggle(10);
      final before = model.snapshot();
      model.removeItems([4, 10, 7]);

      // 7 stayed in the trash.
      model.restore(before, gone: [7]);

      final burst = model.groupById(2)!;
      expect(burst.keeper.id, 5);
      expect(burst.items.map((i) => i.id), [5, 4, 10]);
      expect(burst.keeperChanged, isTrue);
      expect(burst.bytesReclaimable, 400 + 1000);
      expect(model.groupById(3), isNull);
      expect(model.groups.map((g) => g.id), [1, 2]);
      expect(model.selectedIds..sort(), [1, 3, 4, 10]);
    });

    test(
      'a restore from the trash tab reads the stored result and starts afresh',
      () async {
        model.removeItems([7]);
        model.setKeeper(model.groupById(2)!, 5);
        model.toggle(4);
        await settle();
        // Native put the group of 7 back.
        scanRepository.stored = withBurstOfThree();

        await model.reload();

        expect(model.groups.map((g) => g.id), [1, 2, 3]);
        expect(model.groupById(2)!.keeper.id, 4);
        expect(model.selectedIds..sort(), [1, 3, 7]);
        expect(scan.result!.groups, hasLength(3));
      },
    );

    test('a restore whose re-read fails keeps what the user set', () async {
      model.setKeeper(model.groupById(2)!, 5);
      scanRepository.stored = Exception('bridge');

      await model.reload();

      expect(model.groupById(2)!.keeper.id, 5);
    });

    test('an undo after a newer scan result keeps that result', () async {
      final before = model.snapshot();
      model.removeItems([7]);
      scanRepository.emit(result());
      await settle();

      model.restore(before, gone: []);

      expect(model.groups.map((g) => g.id), [1, 2, 3]);
      expect(model.groupById(1)!.items.map((i) => i.id), [2, 1, 3]);
    });
  });
}
