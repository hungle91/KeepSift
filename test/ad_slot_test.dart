import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/entitlement_repository.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/logic/ads_service.dart';
import 'package:keepsift/logic/entitlement_view_model.dart';
import 'package:keepsift/logic/results_view_model.dart';
import 'package:keepsift/logic/scan_view_model.dart';
import 'package:keepsift/ui/ad_slot.dart';
import 'package:keepsift/ui/theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_billing.dart';
import 'support/fake_consent_client.dart';
import 'support/fake_media.dart';
import 'support/fake_scan.dart';

late FakeConsentClient consent;
late AdsService ads;
late ScanViewModel scan;
late ResultsViewModel results;
EntitlementViewModel? entitlement;

final label = find.text('Ad');
final banner = find.byKey(const Key('banner'));

Future<void> pumpSlot(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<AdsService?>.value(value: ads),
        ChangeNotifierProvider<EntitlementViewModel?>.value(value: entitlement),
        ChangeNotifierProvider.value(value: scan),
        ChangeNotifierProvider.value(value: results),
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: locale,
        theme: appTheme(Brightness.light),
        home: const Scaffold(body: Column(children: [AdSlot()])),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    consent = FakeConsentClient();
    ads = AdsService(consent);
    scan = ScanViewModel(FakeScanRepository());
    results = ResultsViewModel(scan, FakeMediaRepository());
    entitlement = null;
  });
  tearDown(() {
    results.dispose();
    scan.dispose();
  });

  testWidgets('no banner is asked for before ads are ready', (tester) async {
    await pumpSlot(tester);

    expect(consent.banners, isEmpty);
    expect(label, findsNothing);
  });

  testWidgets('keeps its height while loading, so loading moves nothing', (
    tester,
  ) async {
    await ads.start();
    await pumpSlot(tester);
    final loading = tester.getSize(find.byType(AdSlot));

    consent.banners.single.loaded();
    await tester.pump();

    expect(label, findsOneWidget);
    expect(banner, findsOneWidget);
    expect(tester.getSize(find.byType(AdSlot)), loading);
    expect(loading.height, greaterThanOrEqualTo(AdSlot.height));
  });

  testWidgets('a failed load collapses the slot', (tester) async {
    await ads.start();
    await pumpSlot(tester);

    consent.banners.single.failed();
    await tester.pump();

    expect(label, findsNothing);
    expect(tester.getSize(find.byType(AdSlot)).height, 0);
    expect(consent.banners.single.disposed, isFalse);
  });

  testWidgets('a failed load is not retried after a scan ends', (tester) async {
    await ads.start();
    await pumpSlot(tester);
    consent.banners.single.failed();
    await tester.pump();

    await scan.start();
    await tester.pump();
    scan.running = false;
    scan.notifyListeners();
    await tester.pump();

    expect(consent.banners, hasLength(1));
  });

  testWidgets('Pro loads no banner', (tester) async {
    SharedPreferences.setMockInitialValues({'pro_owned': true});
    final prefs = await SharedPreferences.getInstance();
    entitlement = EntitlementViewModel(
      EntitlementRepository(FakeBilling(), FakePlayPurchases(), prefs),
    );
    addTearDown(entitlement!.dispose);
    await ads.start();
    await pumpSlot(tester);

    expect(consent.banners, isEmpty);
    expect(label, findsNothing);
  });

  testWidgets('a running scan hides the banner and frees it', (tester) async {
    await ads.start();
    await pumpSlot(tester);
    consent.banners.single.loaded();
    await tester.pump();

    await scan.start();
    await tester.pump();

    expect(label, findsNothing);
    expect(consent.banners.single.disposed, isTrue);
  });

  testWidgets('an open cleanup dialog hides the banner and frees it', (
    tester,
  ) async {
    await ads.start();
    await pumpSlot(tester);
    consent.banners.single.loaded();
    await tester.pump();

    results.cleaning = true;
    await tester.pump();

    expect(label, findsNothing);
    expect(consent.banners.single.disposed, isTrue);

    results.cleaning = false;
    await tester.pump();

    expect(consent.banners, hasLength(2));
    expect(label, findsOneWidget);
  });

  testWidgets('leaving the screen frees the banner', (tester) async {
    await ads.start();
    await pumpSlot(tester);

    await tester.pumpWidget(const SizedBox());

    expect(consent.banners.single.disposed, isTrue);
  });

  testWidgets('Arabic (RTL) at 200% text still fits', (tester) async {
    await ads.start();
    await pumpSlot(tester, locale: const Locale('ar'), textScale: 2);
    consent.banners.single.loaded();
    await tester.pump();

    expect(find.text('إعلان'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
