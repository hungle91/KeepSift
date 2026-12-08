import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:keepsift/data/entitlement_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_billing.dart';

void main() {
  late FakeBilling billing;
  late FakePlayPurchases play;
  late SharedPreferences prefs;

  EntitlementRepository repository() =>
      EntitlementRepository(billing, play, prefs);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    billing = FakeBilling();
    play = FakePlayPurchases();
  });

  test('Pro that Play holds is remembered for the next launch', () async {
    expect(repository().cachedPro, isFalse);
    play.past = [playPurchase()];

    expect(await repository().owned(), ProStatus.pro);
    expect(repository().cachedPro, isTrue);
  });

  test('a refunded purchase takes Pro away', () async {
    play.past = [playPurchase()];
    await repository().owned();
    play.past = [];

    expect(await repository().owned(), ProStatus.free);
    expect(repository().cachedPro, isFalse);
  });

  test('when Play cannot answer, Pro stays as it was', () async {
    play.past = [playPurchase()];
    await repository().owned();
    play.error = IAPError(source: 'google_play', code: 'x', message: '');

    expect(await repository().owned(), isNull);
    expect(repository().cachedPro, isTrue);
  });

  test('a pending purchase does not unlock and is not acknowledged', () async {
    play.past = [playPurchase(state: PurchaseStateWrapper.pending)];

    expect(await repository().owned(), ProStatus.pending);
    expect(repository().cachedPro, isFalse);
    expect(billing.acknowledged, isEmpty);
  });

  test('an unacknowledged purchase is acknowledged on every read', () async {
    play.past = [playPurchase()];
    billing.acknowledgeFails = true;

    expect(await repository().owned(), ProStatus.pro);

    billing.acknowledgeFails = false;
    await repository().owned();
    expect(billing.acknowledged, hasLength(1));
  });

  test('an acknowledged purchase is not acknowledged again', () async {
    play.past = [playPurchase(acknowledged: true)];

    await repository().owned();

    expect(billing.acknowledged, isEmpty);
  });

  test("another product's purchase does not unlock", () async {
    play.past = [playPurchase(product: 'other')];

    expect(await repository().owned(), ProStatus.free);
  });

  test('the price is the one Play formats', () async {
    billing.price = '119.000 ₫';

    expect(await repository().price(), '119.000 ₫');
  });

  test('no price without Play billing', () {
    billing.available = false;

    expect(repository().price(), throwsA(isA<BillingUnavailable>()));
  });

  test('no price when Play does not know the product', () {
    billing.products = ProductDetailsResponse(
      productDetails: const [],
      notFoundIDs: const ['pro_lifetime'],
    );

    expect(repository().price(), throwsA(isA<StateError>()));
  });

  test('buying opens the Play sheet for pro_lifetime', () async {
    final repo = repository();
    await repo.price();

    expect(await repo.buy(), isTrue);
    expect(billing.bought, ['pro_lifetime']);
  });

  test('buying before the price was read reads it first', () async {
    expect(await repository().buy(), isTrue);
    expect(billing.bought, ['pro_lifetime']);
  });

  group('updates', () {
    Future<List<PurchaseUpdate>> updatesFor(
      List<PurchaseDetails> purchases,
    ) async {
      final updates = <PurchaseUpdate>[];
      final subscription = repository().updates.listen(updates.add);
      billing.send(purchases);
      await pumpEventQueue();
      await subscription.cancel();
      return updates;
    }

    test('a finished purchase unlocks, is kept and acknowledged', () async {
      expect(await updatesFor([playPurchase()]), [PurchaseUpdate.purchased]);
      expect(repository().cachedPro, isTrue);
      expect(billing.acknowledged, hasLength(1));
    });

    test('a pending purchase neither unlocks nor is acknowledged', () async {
      final updates = await updatesFor([
        playPurchase(state: PurchaseStateWrapper.pending),
      ]);

      expect(updates, [PurchaseUpdate.pending]);
      expect(repository().cachedPro, isFalse);
      expect(billing.acknowledged, isEmpty);
    });

    test('a cancel and an error carry no product', () async {
      expect(await updatesFor([playResult(PurchaseStatus.canceled)]), [
        PurchaseUpdate.canceled,
      ]);
      expect(await updatesFor([playResult(PurchaseStatus.error)]), [
        PurchaseUpdate.failed,
      ]);
    });

    test("another product's purchase is ignored", () async {
      expect(await updatesFor([playPurchase(product: 'other')]), isEmpty);
    });

    test('a success with no product does not unlock', () async {
      expect(await updatesFor([playResult(PurchaseStatus.purchased)]), isEmpty);
      expect(repository().cachedPro, isFalse);
    });

    test(
      'a read that began before a pending purchase does not undo it',
      () async {
        final repo = repository();
        final subscription = repo.updates.listen((_) {});
        play.during = () async {
          billing.send([playPurchase(state: PurchaseStateWrapper.pending)]);
          await pumpEventQueue();
        };

        expect(await repo.owned(), isNull);
        await subscription.cancel();
      },
    );

    test('a read that began before a purchase does not undo it', () async {
      final repo = repository();
      final subscription = repo.updates.listen((_) {});
      play.during = () async {
        billing.send([playPurchase()]);
        await pumpEventQueue();
      };

      expect(await repo.owned(), isNull);
      expect(repo.cachedPro, isTrue);
      await subscription.cancel();
    });
  });
}
