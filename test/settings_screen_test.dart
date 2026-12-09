import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/history_repository.dart';
import 'package:keepsift/data/settings_repository.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/data/entitlement_repository.dart';
import 'package:keepsift/logic/ads_service.dart';
import 'package:keepsift/logic/entitlement_view_model.dart';
import 'package:keepsift/logic/locale_view_model.dart';
import 'package:keepsift/logic/settings_view_model.dart';
import 'package:keepsift/ui/history_screen.dart';
import 'package:keepsift/ui/language_screen.dart';
import 'package:keepsift/ui/pro_screen.dart';
import 'package:keepsift/ui/settings_screen.dart';
import 'package:keepsift/ui/theme.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_billing.dart';
import 'support/fake_consent_client.dart';
import 'support/fake_history.dart';
import 'support/fake_locale.dart';
import 'support/lifecycle.dart';

late SharedPreferences prefs;
late SettingsViewModel model;
late FakeConsentClient consent;
late AdsService ads;
EntitlementViewModel? entitlement;
var online = true;
final opened = <Uri>[];

final switchFinder = find.byType(Switch);
final policy = find.text('Privacy policy');
final history = find.text('Cleanup history');
final language = find.text('Language');
final report = find.text('Report a translation error');
final banner = find.text('No network, so the privacy policy can’t open yet.');
final adChoices = find.text('Ad privacy choices');
final adBanner = find.text('No network, so ad privacy choices can’t open yet.');

Future<void> openSettings(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  double textScale = 1,
  String? appLocale,
}) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  tester.view.physicalSize = const Size(400, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        Provider<HistoryRepository>.value(
          value: FakeHistoryRepository()
            ..answers.add(CleanupHistory(entries: const [], freedBytes: 0)),
        ),
        ChangeNotifierProvider<SettingsViewModel?>.value(value: model),
        ChangeNotifierProvider<AdsService?>.value(value: ads),
        ChangeNotifierProvider<EntitlementViewModel?>.value(value: entitlement),
        ChangeNotifierProvider(
          create: (_) =>
              LocaleViewModel(FakeLocaleRepository(appLocale), appLocale),
        ),
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        theme: appTheme(Brightness.light),
        home: const SettingsScreen(),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    online = true;
    opened.clear();
    consent = FakeConsentClient();
    ads = AdsService(consent);
    entitlement = null;
    model = SettingsViewModel(
      SettingsRepository(prefs),
      isOnline: () async => online,
      openUrl: (uri) async => opened.add(uri),
      appVersion: () async => '1.0.0 (1)',
      showAdChoices: ads.openPrivacyOptions,
    );
  });

  testWidgets('shows the five shipped rows and nothing else', (tester) async {
    await openSettings(tester);

    expect(find.text('Settings'), findsOneWidget);
    expect(language, findsOneWidget);
    expect(find.text('System default'), findsOneWidget);
    expect(
      tester.getTopLeft(language).dy,
      lessThan(tester.getTopLeft(history).dy),
      reason: 'Language comes first',
    );
    expect(history, findsOneWidget);
    expect(find.text('Send anonymous data'), findsOneWidget);
    expect(policy, findsOneWidget);
    expect(report, findsOneWidget);
    expect(
      tester.getTopLeft(report).dy,
      greaterThan(tester.getTopLeft(policy).dy),
      reason: 'the translation report comes last',
    );
    expect(find.byType(ListTile), findsNWidgets(5));
    expect(adChoices, findsNothing, reason: 'UMP does not ask for it');
    expect(banner, findsNothing);
    expect(tester.widget<Switch>(switchFinder).value, isFalse);
  });

  testWidgets('the switch shows and saves the shared value', (tester) async {
    await model.setAnalytics(true);
    await openSettings(tester);
    expect(tester.widget<Switch>(switchFinder).value, isTrue);

    await tester.tap(switchFinder);
    await tester.pump();

    expect(tester.widget<Switch>(switchFinder).value, isFalse);
    expect(prefs.getBool('analytics_enabled'), isFalse);
  });

  testWidgets('Language shows the picked name and opens S18', (tester) async {
    await openSettings(tester, appLocale: 'de');
    expect(find.text('Deutsch'), findsOneWidget);
    expect(find.text('System default'), findsNothing);

    await tester.tap(language);
    await tester.pumpAndSettle();

    expect(find.byType(LanguageScreen), findsOneWidget);
  });

  testWidgets('Cleanup history opens S11', (tester) async {
    await openSettings(tester);
    await tester.tap(history);
    await tester.pumpAndSettle();

    expect(find.byType(HistoryScreen), findsOneWidget);
  });

  testWidgets('the policy opens when online', (tester) async {
    await openSettings(tester);
    await tester.tap(policy);
    await tester.pump();

    expect(opened, [Uri.parse('https://keepsift.xocami.com/privacy/?lang=en')]);
    expect(banner, findsNothing);
  });

  testWidgets('the translation report opens an email, online or not', (
    tester,
  ) async {
    online = false;
    await openSettings(tester, locale: const Locale('vi'));
    await tester.tap(find.text('Báo lỗi bản dịch'));
    await tester.pump();

    final uri = opened.single;
    expect(uri.scheme, 'mailto');
    expect(
      Uri.splitQueryString(uri.query)['body'],
      contains('Ngôn ngữ app: vi'),
    );
    expect(banner, findsNothing);
  });

  testWidgets('offline shows the banner, and Try again opens it later', (
    tester,
  ) async {
    online = false;
    await openSettings(tester);
    await tester.tap(policy);
    await tester.pump();

    expect(opened, isEmpty);
    expect(banner, findsOneWidget);

    online = true;
    await tester.tap(find.text('Try again'));
    await tester.pump();

    expect(opened, hasLength(1));
    expect(banner, findsNothing);
  });

  testWidgets('Ad privacy choices shows when UMP asks, before the policy', (
    tester,
  ) async {
    consent.optionsRequired = true;
    await ads.start();
    await openSettings(tester);

    expect(adChoices, findsOneWidget);
    expect(
      tester.getTopLeft(adChoices).dy,
      lessThan(tester.getTopLeft(policy).dy),
    );

    await tester.tap(adChoices);
    await tester.pump();

    expect(consent.calls.last, 'options');
  });

  testWidgets('Pro hides Ad privacy choices', (tester) async {
    await prefs.setBool('pro_owned', true);
    entitlement = EntitlementViewModel(
      EntitlementRepository(FakeBilling(), FakePlayPurchases(), prefs),
    );
    addTearDown(entitlement!.dispose);
    consent.optionsRequired = true;
    await ads.start();
    await openSettings(tester);

    expect(entitlement!.isPro, isTrue);
    expect(adChoices, findsNothing);
  });

  testWidgets('Ad privacy choices offline shows its banner and retries', (
    tester,
  ) async {
    consent.optionsRequired = true;
    await ads.start();
    online = false;
    await openSettings(tester);
    await tester.tap(adChoices);
    await tester.pump();

    expect(adBanner, findsOneWidget);
    expect(consent.calls, isNot(contains('options')));

    online = true;
    await tester.tap(find.text('Try again'));
    await tester.pump();

    expect(adBanner, findsNothing);
    expect(consent.calls.last, 'options');
  });

  testWidgets('the banner goes when the app resumes with a network', (
    tester,
  ) async {
    online = false;
    await openSettings(tester);
    await tester.tap(policy);
    await tester.pump();
    expect(banner, findsOneWidget);

    online = true;
    leaveAndResume(tester);
    await tester.pump();

    expect(banner, findsNothing);
    expect(opened, isEmpty);
  });

  testWidgets('Arabic lays out without overflow, switch at the end', (
    tester,
  ) async {
    await openSettings(tester, locale: const Locale('ar'));

    expect(tester.takeException(), isNull);
    expect(tester.getRect(switchFinder).left, lessThan(200));
    expect(
      tester.getRect(find.byIcon(Icons.chevron_right).first).left,
      lessThan(200),
      reason: 'chevron sits at the end',
    );
  });

  testWidgets('200% text and the banner lay out without overflow', (
    tester,
  ) async {
    online = false;
    await openSettings(tester, textScale: 2);
    await tester.tap(policy);
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(banner, findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  group('Pro rows', () {
    late FakeBilling billing;
    late FakePlayPurchases play;

    Future<void> openWithPro(
      WidgetTester tester, {
      Locale locale = const Locale('en'),
      double textScale = 1,
    }) async {
      billing = FakeBilling();
      play = FakePlayPurchases();
      entitlement = EntitlementViewModel(
        EntitlementRepository(billing, play, prefs),
      );
      addTearDown(entitlement!.dispose);
      await openSettings(tester, locale: locale, textScale: textScale);
    }

    final proRow = find.text('KeepSift Pro');
    final restore = find.text('Restore purchase');

    testWidgets('free shows both rows first, and the first opens S16', (
      tester,
    ) async {
      await openWithPro(tester);

      expect(find.text('No ads, one-time purchase'), findsOneWidget);
      expect(
        tester.getTopLeft(restore).dy,
        lessThan(tester.getTopLeft(language).dy),
      );
      await tester.tap(proRow);
      await tester.pumpAndSettle();

      expect(find.byType(ProScreen), findsOneWidget);
    });

    final sensitivity = find.text('Similar photo sensitivity');

    testWidgets('free sees the row locked, and it opens S16', (tester) async {
      await openWithPro(tester);

      expect(sensitivity, findsOneWidget);
      expect(find.byType(Slider), findsNothing);
      expect(
        tester.getTopLeft(sensitivity).dy,
        inExclusiveRange(
          tester.getTopLeft(language).dy,
          tester.getTopLeft(history).dy,
        ),
        reason: 'between Language and Cleanup history',
      );
      await tester.tap(sensitivity);
      await tester.pumpAndSettle();

      expect(find.byType(ProScreen), findsOneWidget);
    });

    testWidgets('Pro gets a slider at the saved value, T 4 to 6', (
      tester,
    ) async {
      await prefs.setBool('pro_owned', true);
      await prefs.setInt('similar_threshold', 5);
      model = SettingsViewModel(SettingsRepository(prefs));
      await openWithPro(tester);

      final slider = tester.widget<Slider>(find.byType(Slider));
      expect(
        [slider.min, slider.max, slider.divisions, slider.value],
        [4, 6, 2, 5],
      );
      expect(find.text('Stricter means fewer mistakes.'), findsOneWidget);
    });

    testWidgets('moving the slider saves the value for the next scan', (
      tester,
    ) async {
      await prefs.setBool('pro_owned', true);
      await openWithPro(tester);

      await tester.drag(find.byType(Slider), const Offset(-1000, 0));
      await tester.pump();

      expect(model.similarThreshold, 4);
      expect(prefs.getInt('similar_threshold'), 4);
    });

    for (final (name, locale) in [('Arabic', 'ar'), ('English', 'en')]) {
      testWidgets('$name at 200% text shows the row without overflow', (
        tester,
      ) async {
        await prefs.setBool('pro_owned', true);
        await openWithPro(tester, locale: Locale(locale), textScale: 2);

        expect(find.byType(Slider), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('a pending purchase says so and keeps Restore', (tester) async {
      await openWithPro(tester);
      billing.send([playPurchase(state: PurchaseStateWrapper.pending)]);
      await tester.runAsync(pumpEventQueue);
      await tester.pump();

      expect(find.text('Waiting for Google Play to confirm'), findsOneWidget);
      expect(restore, findsOneWidget);
    });

    testWidgets('Pro shows an inert row and no Restore', (tester) async {
      await prefs.setBool('pro_owned', true);
      await openWithPro(tester);

      expect(find.text('Unlocked. No ads.'), findsOneWidget);
      expect(restore, findsNothing);
      await tester.tap(proRow);
      await tester.pumpAndSettle();
      expect(find.byType(ProScreen), findsNothing);
    });

    testWidgets('Restore with nothing to find says so', (tester) async {
      await openWithPro(tester);
      await tester.tap(restore);
      await tester.runAsync(pumpEventQueue);
      await tester.pump();

      expect(find.text('No purchase found on this account.'), findsOneWidget);
    });

    testWidgets('Restore that finds the purchase unlocks the row', (
      tester,
    ) async {
      await openWithPro(tester);
      play.past = [playPurchase(acknowledged: true)];
      await tester.tap(restore);
      await tester.runAsync(pumpEventQueue);
      await tester.pump();

      expect(find.text('Pro restored'), findsOneWidget);
      expect(find.text('Unlocked. No ads.'), findsOneWidget);
      expect(restore, findsNothing);
    });
  });
}
