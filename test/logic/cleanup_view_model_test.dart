import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/logic/cleanup_view_model.dart';

import '../support/fake_cleanup.dart';

void main() {
  late FakeCleanupRepository repository;
  late List<List<int>> removed;
  late CleanupViewModel model;

  setUp(() {
    repository = FakeCleanupRepository();
    removed = [];
    model = CleanupViewModel(repository, onRemoved: removed.add);
  });

  tearDown(() => model.dispose());

  test('a dismissed first dialog moves and drops nothing', () async {
    repository.answers.add(null);

    expect(await model.start([1, 2]), CleanupStart.cancelled);

    expect(model.doneIds, isEmpty);
    expect(removed, isEmpty);
    expect(model.busy, isFalse);
  });

  test(
    'an agreed dialog keeps what moved and drops all but the failed',
    () async {
      // 3 vanished before the dialog: in neither list.
      repository.answers.add(
        CleanupOutcome(doneIds: [1], failedIds: [2], doneBytes: 700),
      );

      expect(await model.start([1, 2, 3]), CleanupStart.confirmed);

      expect(model.doneIds, [1]);
      expect(model.failedIds, [2]);
      expect(model.doneBytes, 700);
      expect(removed, [
        [1, 3],
      ]);
      expect(model.running, isFalse);
      expect(model.busy, isFalse);
    },
  );

  test('an error before any agreed dialog fails the start', () async {
    repository.answers.add(Exception('SecurityException'));

    expect(await model.start([1, 2]), CleanupStart.failed);

    expect(removed, isEmpty);
    expect(model.busy, isFalse);
  });

  test(
    'nothing left to move drops the vanished ids and opens no S09',
    () async {
      repository.answers.addAll([
        CleanupOutcome(doneIds: [], failedIds: [], doneBytes: 0),
        CleanupOutcome(doneIds: [], failedIds: [], doneBytes: 0),
      ]);
      final ids = List.generate(2001, (i) => i + 1);

      expect(await model.start(ids), CleanupStart.nothing);

      expect(repository.calls, hasLength(2));
      expect(removed.expand((r) => r), ids);
      expect(model.busy, isFalse);
    },
  );

  test('batches with nothing left do not count as the first answer', () async {
    final ids = List.generate(2001, (i) => i + 1);
    repository.answers.addAll([
      CleanupOutcome(doneIds: [], failedIds: [], doneBytes: 0),
      null,
    ]);

    expect(await model.start(ids), CleanupStart.cancelled);
  });

  group('more than one batch', () {
    final ids = List.generate(4500, (i) => i + 1);

    test('asks 2000 ids at a time and runs on after the first', () async {
      final second = Completer<CleanupOutcome?>();
      repository.answers.addAll([moved(ids.sublist(0, 2000)), second.future]);

      expect(await model.start(ids), CleanupStart.confirmed);
      expect(model.running, isTrue);
      expect(model.busy, isTrue);

      second.complete(moved(ids.sublist(2000, 4000)));
      await pumpEventQueue();

      expect(repository.calls.map((c) => c.length), [2000, 2000, 500]);
      expect(model.doneIds, ids);
      expect(model.doneBytes, 450000);
      expect(removed.expand((r) => r), ids);
      expect(model.running, isFalse);
      expect(model.busy, isFalse);
    });

    test(
      'a later dismissed dialog leaves its batch and the rest unmoved',
      () async {
        repository.answers.addAll([moved(ids.sublist(0, 2000)), null]);

        await model.start(ids);
        await pumpEventQueue();

        expect(repository.calls, hasLength(2));
        expect(model.doneIds, ids.sublist(0, 2000));
        expect(model.failedIds, ids.sublist(2000));
        expect(removed.expand((r) => r), ids.sublist(0, 2000));
      },
    );

    test('a later error fails its batch only', () async {
      repository.answers.addAll([
        moved(ids.sublist(0, 2000)),
        Exception('MediaStore'),
      ]);

      await model.start(ids);
      await pumpEventQueue();

      expect(repository.calls, hasLength(3));
      expect(model.failedIds, ids.sublist(2000, 4000));
      expect(model.doneIds, [...ids.sublist(0, 2000), ...ids.sublist(4000)]);
    });
  });

  group('retry', () {
    setUp(() async {
      repository.answers.add(
        CleanupOutcome(doneIds: [1], failedIds: [2, 3], doneBytes: 100),
      );
      await model.start([1, 2, 3]);
      removed.clear();
    });

    test('moves the failed ids and adds them to what moved', () async {
      repository.answers.add(
        CleanupOutcome(doneIds: [2, 3], failedIds: [], doneBytes: 500),
      );

      await model.retry();

      expect(repository.calls.last, [2, 3]);
      expect(model.doneIds, [1, 2, 3]);
      expect(model.failedIds, isEmpty);
      expect(model.doneBytes, 600);
      expect(removed, [
        [2, 3],
      ]);
      expect(model.busy, isFalse);
    });

    test('a dismissed dialog changes nothing', () async {
      repository.answers.add(null);

      await model.retry();

      expect(model.doneIds, [1]);
      expect(model.failedIds, [2, 3]);
      expect(removed, isEmpty);
    });

    test('an id that fails again stays failed', () async {
      repository.answers.add(
        CleanupOutcome(doneIds: [3], failedIds: [2], doneBytes: 300),
      );

      await model.retry();

      expect(model.doneIds, [1, 3]);
      expect(model.failedIds, [2]);
    });
  });
}
