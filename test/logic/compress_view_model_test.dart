import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/logic/compress_view_model.dart';
import 'package:keepsift/logic/media_permission_view_model.dart';

import '../support/fake_compress.dart';
import '../support/fake_media.dart';
import '../support/fake_permissions.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeCompressRepository repository;
  late FakePermissions permissions;
  late MediaPermissionViewModel access;
  late CompressViewModel model;

  setUp(() {
    repository = FakeCompressRepository()..photos = photoList(5);
    permissions = FakePermissions();
    access = MediaPermissionViewModel(permissions);
    model = CompressViewModel(
      repository,
      permissions,
      access,
      pageSize: 3,
      debounce: const Duration(milliseconds: 400),
    );
  });

  tearDown(() {
    model.dispose();
    access.dispose();
  });

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 450));

  test(
    'open reads the first page, the compressed photos and the location',
    () async {
      repository.done = [sampleItem(20), sampleItem(21)];
      await model.open(ask: true);

      expect(model.status, CompressStatus.ready);
      expect(model.candidates.map((i) => i.id), [1, 2, 3]);
      expect(model.hasMore, isTrue);
      expect(model.hasCompressed, isTrue);
      expect(permissions.locationRequests, 1);
      expect(model.locationMissing, isFalse);

      await model.loadMore();
      expect(model.candidates.map((i) => i.id), [1, 2, 3, 4, 5]);
      expect(model.hasMore, isFalse);
    },
  );

  test(
    'a refused location shows the banner and compressing still works',
    () async {
      permissions.afterLocationRequest = MediaPermission.denied;
      await model.open(ask: true);

      expect(model.locationMissing, isTrue);
      expect(model.status, CompressStatus.ready);
    },
  );

  test('the location is not asked for without ask', () async {
    await model.open();

    expect(permissions.locationRequests, 0);
    expect(model.locationMissing, isTrue);
  });

  test(
    'Allow opens settings, or asks for full photo access first when limited',
    () async {
      await model.open();
      await model.allowLocation();
      expect(permissions.settingsOpened, 1);

      permissions.mediaState = MediaPermission.limited;
      await access.refresh();
      await model.allowLocation();
      expect(permissions.mediaRequests, 1);
      expect(permissions.locationRequests, 1);
      expect(model.locationMissing, isFalse);
    },
  );

  test('a page with no photo is followed by the next one', () async {
    repository.emptyPages = 1;
    await model.open();

    expect(model.candidates, isNotEmpty);
  });

  test('a failed first read shows failed, and a later one recovers', () async {
    repository.candidatesError = StateError('bridge');
    await model.open();
    expect(model.status, CompressStatus.failed);

    repository.candidatesError = null;
    await model.refresh();
    expect(model.status, CompressStatus.ready);
  });

  test(
    'picking photos estimates once after a pause, for the picked ids',
    () async {
      await model.open();
      model
        ..toggle(1)
        ..toggle(2);
      expect(model.estimateState, EstimateState.loading);
      expect(repository.estimates, isEmpty);

      await settle();

      expect(repository.estimates.single.$1, [1, 2]);
      expect(repository.estimates.single.$2, CompressLevel.balanced);
      expect(model.estimateState, EstimateState.ready);
      expect(model.estimate!.bytesBefore, 4000000);
    },
  );

  test('changing the level estimates again; clearing the picks clears the estimate', () async {
    await model.open();
    model.toggle(1);
    await settle();

    model.setLevel(CompressLevel.max);
    await settle();
    expect(repository.estimates.last.$1, [1]);
    expect(repository.estimates.last.$2, CompressLevel.max);

    model.toggle(1);
    expect(model.estimateState, EstimateState.none);
    expect(model.estimate, isNull);
  });

  test('an answer to an earlier question is dropped', () async {
    final first = Completer<CompressEstimate>();
    repository.onEstimate = (ids, level) => ids.length == 1
        ? first.future
        : Future.value(CompressEstimate(bytesBefore: 9, bytesAfter: 4));
    await model.open();
    model.toggle(1);
    await settle();
    model.toggle(2);
    await settle();
    expect(model.estimate!.bytesBefore, 9);

    first.complete(CompressEstimate(bytesBefore: 1, bytesAfter: 1));
    await pumpEventQueue();

    expect(model.estimate!.bytesBefore, 9);
  });

  test('a failed estimate shows failed and retry asks again', () async {
    repository.onEstimate = (_, _) => Future.error(StateError('unreadable'));
    await model.open();
    model.toggle(1);
    await settle();
    expect(model.estimateState, EstimateState.failed);

    repository.onEstimate = null;
    model.retryEstimate();
    await settle();
    expect(model.estimateState, EstimateState.ready);
  });

  test('refresh drops picks that are no longer listed', () async {
    await model.open();
    model.toggle(1);
    await settle();

    repository.photos = photoList(5).skip(1).toList();
    await model.refresh();

    expect(model.selectedIds, isEmpty);
    expect(model.estimateState, EstimateState.none);
  });

  test(
    'start sends the picked ids and level, and names why it failed',
    () async {
      await model.open();
      model
        ..setLevel(CompressLevel.safe)
        ..toggle(2)
        ..toggle(1);

      expect(await model.start(), StartResult.started);
      expect(repository.started.single.$1, [1, 2]);
      expect(repository.started.single.$2, CompressLevel.safe);

      repository.startError = PlatformException(code: 'busy');
      expect(await model.start(), StartResult.busy);
      repository.startError = PlatformException(code: 'other');
      expect(await model.start(), StartResult.failed);
    },
  );

  test('a page that began before a refresh is dropped', () async {
    await model.open();
    final gate = Completer<void>();
    // The next page is slow; a refresh with the same photos finishes first.
    repository.pageGate = gate.future;
    final more = model.loadMore();
    await pumpEventQueue();
    repository.pageGate = null;
    await model.refresh();
    expect(model.candidates.map((i) => i.id), [1, 2, 3]);

    gate.complete();
    await more;

    expect(model.candidates.map((i) => i.id), [1, 2, 3]);
  });
}
