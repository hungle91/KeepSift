import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:keepsift/data/entitlement_repository.dart';
import 'package:keepsift/logic/entitlement_view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_analytics.dart';
import '../support/fake_billing.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeBilling billing;
  late FakePlayPurchases play;
  late SharedPreferences prefs;
  late EntitlementViewModel model;

  EntitlementViewModel create() =>
      EntitlementViewModel(EntitlementRepository(billing, play, prefs));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    billing = FakeBilling();
    play = FakePlayPurchases();
    model = create();
  });

  tearDown(() => model.dispose());

  test('Pro kept from the last launch shows before Play answers', () async {
    play.past = [playPurchase()];
    await model.refresh();
    model.dispose();

    model = create();

    expect(model.isPro, isTrue);
  });

  test('a purchase logs success once, a repeat update does not', () async {
    final (client, analytics) = fakeAnalytics();
    model.dispose();
    model = EntitlementViewModel(
      EntitlementRepository(billing, play, prefs),
      analytics,
    );

    billing.send([playPurchase()]);
    await pumpEventQueue();
    billing.send([playPurchase()]);
    await pumpEventQueue();

    expect(client.names, ['purchase_success']);
    expect(client.params('purchase_success'), isEmpty);
  });

  test('a finished purchase unlocks at once', () async {
    var notified = 0;
    model.addListener(() => notified++);

    await model.buy();
    billing.send([playPurchase()]);
    await pumpEventQueue();

    expect(model.isPro, isTrue);
    expect(notified, greaterThan(0));
  });

  test('a pending purchase unlocks only once it completes', () async {
    await model.buy();
    billing.send([playPurchase(state: PurchaseStateWrapper.pending)]);
    await pumpEventQueue();

    expect(model.status, ProStatus.pending);
    expect(model.isPro, isFalse);

    billing.send([playPurchase()]);
    await pumpEventQueue();

    expect(model.isPro, isTrue);
  });

  test('a pending purchase found on launch shows as pending', () async {
    play.past = [playPurchase(state: PurchaseStateWrapper.pending)];

    await model.refresh();

    expect(model.status, ProStatus.pending);
  });

  test('a cancel leaves things as they were, with no error', () async {
    await model.buy();
    billing.send([playResult(PurchaseStatus.canceled)]);
    await pumpEventQueue();

    expect(model.status, ProStatus.free);
    expect(model.buyFailed, isFalse);
  });

  test('buying what Play already holds unlocks', () async {
    play.past = [playPurchase(acknowledged: true)];

    await model.buy();
    billing.send([playResult(PurchaseStatus.error)]);
    await pumpEventQueue();

    expect(model.isPro, isTrue);
    expect(model.buyFailed, isFalse);
  });

  test('a failed purchase reports an error', () async {
    await model.buy();
    billing.send([playResult(PurchaseStatus.error)]);
    await pumpEventQueue();

    expect(model.isPro, isFalse);
    expect(model.buyFailed, isTrue);
  });

  test('a Play sheet that does not open reports an error', () async {
    billing.launches = false;

    await model.buy();

    expect(model.buyFailed, isTrue);
  });

  test('buying again clears the last error', () async {
    billing.launches = false;
    await model.buy();
    billing.launches = true;

    await model.buy();

    expect(model.buyFailed, isFalse);
  });

  group('restorePurchase', () {
    test('finds the purchase and unlocks', () async {
      play.past = [playPurchase(acknowledged: true)];

      expect(await model.restorePurchase(), RestoreResult.restored);
      expect(model.isPro, isTrue);
    });

    test('reports nothing found', () async {
      expect(await model.restorePurchase(), RestoreResult.notFound);
      expect(model.isPro, isFalse);
    });

    test('reports a failure when Play cannot answer', () async {
      play.error = IAPError(source: 'google_play', code: 'x', message: '');

      expect(await model.restorePurchase(), RestoreResult.failed);
    });
  });

  group('price', () {
    test('is shown once Play gives it', () async {
      await model.loadPrice();

      expect(model.priceState, PriceState.ready);
      expect(model.price, r'$4.99');
    });

    test('is unavailable without Play billing', () async {
      billing.available = false;

      await model.loadPrice();

      expect(model.priceState, PriceState.unavailable);
    });

    test('fails when Play does not know the product', () async {
      billing.products = ProductDetailsResponse(
        productDetails: const [],
        notFoundIDs: const ['pro_lifetime'],
      );

      await model.loadPrice();

      expect(model.priceState, PriceState.failed);
    });
  });

  test('Play is asked again when the app comes back', () async {
    play.past = [playPurchase(acknowledged: true)];
    final binding = TestWidgetsFlutterBinding.instance;

    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await pumpEventQueue();

    expect(model.isPro, isTrue);
  });
}
