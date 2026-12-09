import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/logic/compress_run_view_model.dart';

import '../support/fake_analytics.dart';
import '../support/fake_compress.dart';

void main() {
  late FakeCompressRepository repository;
  late FakeAnalyticsClient client;
  late CompressRunViewModel model;

  setUp(() {
    repository = FakeCompressRepository();
    final (c, analytics) = fakeAnalytics();
    client = c;
    model = CompressRunViewModel(repository, analytics);
  });

  tearDown(() => model.dispose());

  Future<void> emit(CompressEvent event) async {
    repository.emit(event);
    await pumpEventQueue();
  }

  test('a run follows its progress and keeps its end', () async {
    expect(await model.start([1, 2], CompressLevel.max), StartResult.started);
    expect(repository.started.single.$1, [1, 2]);
    expect(repository.started.single.$2, CompressLevel.max);
    expect(model.running, isTrue);
    expect(model.progress, isNull);

    await emit(CompressProgress(done: 1, total: 2));
    expect(model.progress?.done, 1);

    final end = finished([samplePair(1), samplePair(2)]);
    await emit(end);

    expect(model.running, isFalse);
    expect(model.progress, isNull);
    expect(model.result, end);
    expect(model.originalBytes, 8000000);
    expect(model.copyBytes, 3000000);
  });

  test(
    'an end with copies sends compress_completed for a run started here',
    () async {
      await model.start([1, 2, 3], CompressLevel.balanced);
      await emit(
        finished([samplePair(1), samplePair(2)], stop: CompressStop.noSpace),
      );

      expect(client.names, ['compress_completed']);
      expect(client.params('compress_completed'), {
        'level': 'balanced',
        'count_bucket': '1-9',
        'saved_ratio_bucket': '60-70%',
      });
    },
  );

  test(
    'an end without copies, or of a run started elsewhere, sends nothing',
    () async {
      await model.start([1], CompressLevel.safe);
      await emit(finished([], noGain: 1));
      await emit(finished([samplePair(1)]));

      expect(client.names, isEmpty);
      expect(model.result?.pairs, hasLength(1));
    },
  );

  test('a cancel with no copy leaves no result', () async {
    await model.start([1, 2], CompressLevel.safe);
    await model.cancel();
    expect(model.cancelling, isTrue);
    expect(repository.cancels, 1);

    await emit(finished([], stop: CompressStop.cancelled));

    expect(model.cancelling, isFalse);
    expect(model.running, isFalse);
    expect(model.result, isNull);
  });

  test('a cancel after some copies keeps them as the result', () async {
    await model.start([1, 2], CompressLevel.safe);
    await model.cancel();
    await emit(finished([samplePair(1)], stop: CompressStop.cancelled));

    expect(model.result?.stop, CompressStop.cancelled);
  });

  test('a start that fails says why and runs nothing', () async {
    repository.startError = PlatformException(code: 'busy');
    expect(await model.start([1], CompressLevel.safe), StartResult.busy);
    expect(model.running, isFalse);

    repository.startError = PlatformException(code: 'other');
    expect(await model.start([1], CompressLevel.safe), StartResult.failed);
    expect(model.running, isFalse);
  });

  test('a start that fails keeps the result of the last run', () async {
    await model.start([1], CompressLevel.safe);
    await emit(finished([], stop: CompressStop.failed));
    repository.startError = PlatformException(code: 'busy');

    await model.retry();

    expect(model.result?.stop, CompressStop.failed);
  });

  test('a new run drops the result of the last one', () async {
    await model.start([1], CompressLevel.safe);
    await emit(finished([samplePair(1)]));

    await model.start([2], CompressLevel.safe);

    expect(model.result, isNull);
  });

  test('dismiss drops the result', () async {
    await model.start([1], CompressLevel.safe);
    await emit(finished([samplePair(1)]));

    model.dismiss();

    expect(model.result, isNull);
  });

  test('retry runs the same photos at the same level again', () async {
    await model.start([3, 4], CompressLevel.max);
    await emit(finished([], stop: CompressStop.failed));

    expect(await model.retry(), StartResult.started);

    expect(repository.started.map((s) => s.$1), [
      [3, 4],
      [3, 4],
    ]);
    expect(repository.started.map((s) => s.$2), [
      CompressLevel.max,
      CompressLevel.max,
    ]);
  });

  test('a broken channel ends a running run as failed', () async {
    await model.start([1], CompressLevel.safe);
    repository.emitError();
    await pumpEventQueue();

    expect(model.running, isFalse);
    expect(model.result?.stop, CompressStop.failed);
    expect(model.result?.pairs, isEmpty);
  });

  test('a tap on N04 marks the run as running', () async {
    expect(await model.takeOpenRequest(), isFalse);
    repository.openRequest = true;

    expect(await model.takeOpenRequest(), isTrue);
    expect(model.running, isTrue);
  });

  test('the originals to trash are those native still finds paired', () async {
    repository.onOriginals = (pairs) async => [pairs.last.originalId];
    await model.start([1, 2], CompressLevel.safe);
    await emit(finished([samplePair(1), samplePair(2)]));

    expect(await model.originalsToTrash(), [2]);
  });
}
