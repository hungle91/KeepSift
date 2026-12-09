import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_analytics.dart';

import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/logic/scan_view_model.dart';

import '../support/fake_scan.dart';

ScanProgress progress(ScanStage stage, int done, int total) => ScanProgress(
  mode: ScanMode.standard,
  stage: stage,
  done: done,
  total: total,
);

void main() {
  late FakeScanRepository repository;
  late ScanViewModel model;

  setUp(() {
    repository = FakeScanRepository();
    model = ScanViewModel(repository);
  });

  tearDown(() => model.dispose());

  group('sensitivity', () {
    test('a scan gets the calibrated T unless a value is given', () async {
      await model.start();
      model.dispose();
      model = ScanViewModel(repository, null, () => 4);
      await model.start(ScanMode.fullLibrary);
      repository.emit(sampleResult());
      await pumpEventQueue();
      model.dispose();
      model = ScanViewModel(repository, null, () => null);
      await model.start();

      expect(repository.thresholds, [6, 4, 6]);
    });
  });

  group('analytics', () {
    test('a scan started here logs start, completion and groups', () async {
      final (client, analytics) = fakeAnalytics();
      model.dispose();
      model = ScanViewModel(repository, analytics);

      await model.start();
      repository.emit(sampleResult());
      await pumpEventQueue();

      expect(client.names, ['scan_started', 'scan_completed', 'groups_found']);
      expect(client.params('scan_completed')['duration_bucket'], '<10s');
      expect(client.params('groups_found'), {'n_bucket': '1-9'});
    });

    test('a scan that began elsewhere logs no completion', () async {
      final (client, analytics) = fakeAnalytics();
      model.dispose();
      model = ScanViewModel(repository, analytics);

      repository.emit(sampleResult());
      await pumpEventQueue();

      expect(client.names, ['groups_found']);
    });
  });

  group('full-library scan', () {
    test('start passes the mode to native and to analytics', () async {
      final (client, analytics) = fakeAnalytics();
      model.dispose();
      model = ScanViewModel(repository, analytics);

      await model.start(ScanMode.fullLibrary);

      expect(repository.modes, [ScanMode.fullLibrary]);
      expect(model.mode, ScanMode.fullLibrary);
      expect(client.params('scan_started'), {'mode': 'fullLibrary'});
    });

    test('a scan started elsewhere takes its mode from the progress', () async {
      repository.emit(
        ScanProgress(
          mode: ScanMode.fullLibrary,
          stage: ScanStage.compare,
          done: 1,
          total: 2,
        ),
      );
      await pumpEventQueue();

      expect(model.mode, ScanMode.fullLibrary);
    });

    test('the groups S02 and S04 list leave out similar ones', () async {
      repository.stored = sampleResult(withSimilar: true);
      await model.load();

      expect(model.duplicateGroups.map((g) => g.type), [GroupType.exact]);
      expect(model.duplicateBytes, 3000000);
    });

    test('a finished scan reports every group it found to analytics', () async {
      final (client, analytics) = fakeAnalytics();
      model.dispose();
      model = ScanViewModel(repository, analytics);

      repository.emit(sampleResult(withSimilar: true));
      await pumpEventQueue();

      expect(client.params('groups_found'), {'n_bucket': '1-9'});
    });
  });

  group('stored result', () {
    test('an empty store means no scan has finished yet', () async {
      await model.load();

      expect(model.resultLoaded, isTrue);
      expect(model.result, isNull);
    });

    test('the stored result is shown', () async {
      final stored = sampleResult();
      repository.stored = stored;

      await model.load();

      expect(model.result, same(stored));
    });

    test('a failed read leaves the result unknown', () async {
      repository.stored = PlatformException(code: 'channel-error');

      await model.load();

      expect(model.resultLoaded, isFalse);
      expect(model.result, isNull);
      expect(model.loadFailed, isTrue);
    });

    test('a finished scan clears a failed read', () async {
      repository.stored = PlatformException(code: 'channel-error');
      await model.load();

      repository.emit(sampleResult());
      await pumpEventQueue();

      expect(model.loadFailed, isFalse);
      expect(model.resultLoaded, isTrue);
    });

    test(
      'a scan that ends first is not replaced by the older stored one',
      () async {
        final stored = Completer<ScanResult?>();
        repository.stored = stored.future;
        final loading = model.load();
        final fresh = sampleResult(skipped: 4);

        repository.emit(fresh);
        await pumpEventQueue();
        stored.complete(sampleResult());
        await loading;

        expect(model.result, same(fresh));
      },
    );
  });

  group('running scan', () {
    test(
      'is running and preparing until the first progress, then follows it',
      () async {
        await model.start();

        expect(repository.starts, 1);
        expect(model.running, isTrue);
        expect(model.progress, isNull);

        final indexing = progress(ScanStage.indexing, 10, 200);
        repository.emit(indexing);
        await pumpEventQueue();

        expect(model.progress, same(indexing));
      },
    );

    test('a second start while running does nothing', () async {
      await model.start();
      await model.start();

      expect(repository.starts, 1);
    });

    test(
      'progress from a scan started elsewhere shows it as running',
      () async {
        repository.emit(progress(ScanStage.burst, 1, 2));
        await pumpEventQueue();

        expect(model.running, isTrue);
      },
    );

    test('a start that fails ends as failed', () async {
      repository.startError = PlatformException(code: 'channel-error');

      await model.start();

      expect(model.running, isFalse);
      expect(model.failure, ScanFailure.failed);
    });
  });

  group('end of a scan', () {
    test('a result replaces the last one and ends the run', () async {
      repository.stored = sampleResult();
      await model.load();
      await model.start();
      repository.emit(progress(ScanStage.burst, 1, 2));
      final fresh = sampleResult(skipped: 2);

      repository.emit(fresh);
      await pumpEventQueue();

      expect(model.result, same(fresh));
      expect(model.running, isFalse);
      expect(model.progress, isNull);
    });

    test(
      'a cancel runs until the scan says it ended, and keeps the last result',
      () async {
        final stored = sampleResult();
        repository.stored = stored;
        await model.load();
        await model.start();

        await model.cancel();

        expect(repository.cancels, 1);
        expect(model.running, isTrue);

        repository.emit(ScanCancelled());
        await pumpEventQueue();

        expect(model.running, isFalse);
        expect(model.result, same(stored));
        expect(model.failure, isNull);
      },
    );

    test('a failure says why, and the next start clears it', () async {
      await model.start();
      repository.emit(ScanFailed(reason: ScanFailure.noAccess));
      await pumpEventQueue();

      expect(model.running, isFalse);
      expect(model.failure, ScanFailure.noAccess);

      await model.start();

      expect(model.failure, isNull);
    });

    test('listeners hear every change', () async {
      var notified = 0;
      model.addListener(() => notified++);

      await model.start();
      repository.emit(progress(ScanStage.indexing, 0, 0));
      repository.emit(sampleResult());
      await pumpEventQueue();

      expect(notified, 3);
    });
  });

  group('refresh', () {
    test('reads the stored result again', () async {
      repository.stored = sampleResult();
      await model.load();
      final shrunk = sampleResult(skipped: 3);
      repository.stored = shrunk;

      await model.refresh();

      expect(model.result, same(shrunk));
    });

    test('keeps the result a scan gave', () async {
      repository.stored = sampleResult();
      await model.load();
      final scans = model.resultScans;

      await model.refresh();
      expect(model.resultScans, scans);

      repository.emit(sampleResult());
      await pumpEventQueue();
      expect(model.resultScans, scans + 1);
    });

    test('a failed read keeps the last result', () async {
      final stored = sampleResult();
      repository.stored = stored;
      await model.load();
      repository.stored = PlatformException(code: 'channel-error');

      await model.refresh();

      expect(model.result, same(stored));
      expect(model.loadFailed, isFalse);
    });
  });
}
