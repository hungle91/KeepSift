import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:keepsift/data/entitlement_repository.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/logic/entitlement_view_model.dart';
import 'package:keepsift/ui/pro_screen.dart';
import 'package:keepsift/ui/theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_billing.dart';

late FakeBilling billing;
late FakePlayPurchases play;
late EntitlementViewModel model;
bool? popped;

final buy = find.text(r'Buy once · $4.99');
final loadingButton = find.text('Getting price…');
final restore = find.text('Restore purchase');
final priceError = find.text(
  'Couldn’t get the price. Check your network connection.',
);
final pending = find.text(
  'Purchase pending. Pro unlocks when Google Play confirms.',
);
final notFound = find.text('No purchase found on this account.');
final buyFailed = find.text('Couldn’t complete the purchase. Try again.');
final success = find.text('KeepSift Pro is on');

Future<void> send(WidgetTester tester, PurchaseDetails purchase) async {
  billing.send([purchase]);
  await tester.runAsync(pumpEventQueue);
  await tester.pumpAndSettle();
}

Future<void> openPro(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  tester.view.physicalSize = const Size(400, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ChangeNotifierProvider.value(
      value: model,
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        theme: appTheme(Brightness.light),
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async =>
                popped = await Navigator.of(context).push(ProScreen.page()),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

class _SlowBilling extends FakeBilling {
  _SlowBilling(this.gate);

  final Completer<bool> gate;

  @override
  Future<bool> isAvailable() => gate.future;
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    billing = FakeBilling();
    play = FakePlayPurchases();
    model = EntitlementViewModel(EntitlementRepository(billing, play, prefs));
    addTearDown(model.dispose);
    popped = null;
  });

  testWidgets('shows the shipped rows and the price', (tester) async {
    await openPro(tester);

    expect(find.text('KeepSift Pro'), findsOneWidget);
    expect(find.text('One purchase, no subscription.'), findsOneWidget);
    expect(find.text('Storage analysis, What-if, reasons'), findsOneWidget);
    expect(find.text('Duplicate and burst photos'), findsOneWidget);
    expect(find.text('Similar photos across your library'), findsOneWidget);
    expect(find.text('Compress photos to save space'), findsOneWidget);
    expect(find.bySemanticsLabel('Not included'), findsNWidgets(2));
    expect(find.text('Ads'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsNWidgets(6));
    expect(buy, findsOneWidget);
    expect(restore, findsOneWidget);
    expect(priceError, findsNothing);
  });

  testWidgets('the buy button waits for the price', (tester) async {
    final gate = Completer<bool>();
    billing = _SlowBilling(gate);
    model = EntitlementViewModel(
      EntitlementRepository(
        billing,
        play,
        await SharedPreferences.getInstance(),
      ),
    );
    addTearDown(model.dispose);
    await openPro(tester);

    expect(loadingButton, findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );

    gate.complete(true);
    await tester.pumpAndSettle();

    expect(buy, findsOneWidget);
  });

  testWidgets('no price hides the buy button and Try again loads it', (
    tester,
  ) async {
    billing.available = false;
    await openPro(tester);

    expect(priceError, findsOneWidget);
    expect(buy, findsNothing);
    expect(loadingButton, findsNothing);
    expect(restore, findsOneWidget);

    billing.available = true;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(priceError, findsNothing);
    expect(buy, findsOneWidget);
  });

  testWidgets('a pending purchase hides the buy button', (tester) async {
    await openPro(tester);
    await send(tester, playPurchase(state: PurchaseStateWrapper.pending));

    expect(pending, findsOneWidget);
    expect(buy, findsNothing);
    expect(restore, findsOneWidget);
  });

  testWidgets('restore finds nothing and says so until the next try', (
    tester,
  ) async {
    await openPro(tester);
    await tester.tap(restore);
    await tester.pumpAndSettle();

    expect(notFound, findsOneWidget);
    expect(buy, findsOneWidget);

    await tester.tap(buy);
    await tester.pump();

    expect(notFound, findsNothing);
    expect(billing.bought, ['pro_lifetime']);
  });

  testWidgets('restore finds the purchase and shows success', (tester) async {
    play.past = [playPurchase(acknowledged: true)];
    await openPro(tester);
    await tester.tap(restore);
    await tester.pumpAndSettle();

    expect(success, findsOneWidget);
    expect(find.text('Ads are off.'), findsOneWidget);
    expect(buy, findsNothing);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(popped, isTrue);
  });

  testWidgets('a purchase made on the screen shows success', (tester) async {
    await openPro(tester);
    await tester.tap(buy);
    await tester.pump();
    await send(tester, playPurchase());

    expect(success, findsOneWidget);
  });

  testWidgets('a failed purchase shows a banner and Try again buys', (
    tester,
  ) async {
    await openPro(tester);
    billing.launches = false;
    await tester.tap(buy);
    await tester.pumpAndSettle();

    expect(buyFailed, findsOneWidget);
    expect(buy, findsOneWidget);

    billing.launches = true;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(buyFailed, findsNothing);
    expect(billing.bought, hasLength(2));
  });

  testWidgets('closing leaves with false while free', (tester) async {
    await openPro(tester);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    expect(popped, isFalse);
    expect(find.byType(ProScreen), findsNothing);
  });

  testWidgets('already Pro opens on the success view', (tester) async {
    SharedPreferences.setMockInitialValues({'pro_owned': true});
    final prefs = await SharedPreferences.getInstance();
    model = EntitlementViewModel(EntitlementRepository(billing, play, prefs));
    addTearDown(model.dispose);
    await openPro(tester);

    expect(success, findsOneWidget);
  });

  testWidgets('Arabic lays out without overflow, close at the start', (
    tester,
  ) async {
    await openPro(tester, locale: const Locale('ar'));

    expect(tester.takeException(), isNull);
    expect(
      tester.getRect(find.byIcon(Icons.close)).left,
      greaterThan(200),
      reason: 'the close button sits at the right in RTL',
    );
  });

  testWidgets('200% text lays out without overflow with a banner', (
    tester,
  ) async {
    billing.available = false;
    await openPro(tester, textScale: 2);

    expect(tester.takeException(), isNull);
    expect(priceError, findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });
}
