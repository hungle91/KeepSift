import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/settings_repository.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/onboarding_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_consent_client.dart';
import 'support/fake_permissions.dart';
import 'support/fake_storage.dart';
import 'support/fake_compress.dart';

final later = find.widgetWithText(TextButton, 'Later');
final allow = find.widgetWithText(
  FilledButton,
  'Allow access to photos and videos',
);
final analytics = find.byType(Switch);
final home = find.widgetWithText(FilledButton, 'Scan');

late SharedPreferences prefs;
late SettingsRepository settings;
late FakeConsentClient consent;

Future<void> openOnboarding(
  WidgetTester tester,
  FakePermissions permissions, {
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
    KeepSiftApp(
      compress: FakeCompressRepository(),
      storage: FakeStorage(),
      permissions: permissions,
      settings: settings,
      consent: consent,
    ),
  );
  await tester.pump();
}

Future<void> tapAndLeave(WidgetTester tester, Finder button) async {
  await tester.tap(button);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    settings = SettingsRepository(prefs);
    consent = FakeConsentClient();
  });

  testWidgets('first launch shows S01 with the switch off', (tester) async {
    await openOnboarding(tester, FakePermissions());

    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text('See why your phone is full'), findsOneWidget);
    expect(find.text('Photos never leave your phone'), findsOneWidget);
    expect(find.text('Privacy policy'), findsOneWidget);
    expect(later, findsOneWidget);
    expect(allow, findsOneWidget);
    expect(tester.widget<Switch>(analytics).value, isFalse);
    expect(home, findsNothing);
    expect(consent.calls, isEmpty, reason: 'no UMP on S01');
  });

  testWidgets('the switch is saved as soon as it changes', (tester) async {
    await openOnboarding(tester, FakePermissions());
    await tester.ensureVisible(analytics);
    await tester.tap(analytics);
    await tester.pump();

    expect(tester.widget<Switch>(analytics).value, isTrue);
    expect(prefs.getBool('analytics_enabled'), isTrue);
    expect(prefs.getBool('onboarding_seen'), isNull);
  });

  testWidgets('Later goes to S02 without asking for access', (tester) async {
    final permissions = FakePermissions();
    await openOnboarding(tester, permissions);
    await tapAndLeave(tester, later);

    expect(permissions.mediaRequests, 0);
    expect(settings.onboardingSeen, isTrue);
    expect(find.byType(OnboardingScreen), findsNothing);
    expect(home, findsOneWidget);
    expect(consent.calls, ['update', 'form', 'init']);
  });

  testWidgets('Allow asks once, then goes to S02 even when refused', (
    tester,
  ) async {
    final permissions = FakePermissions()
      ..afterMediaRequest = MediaPermission.denied;
    await openOnboarding(tester, permissions);
    await tester.tap(allow);
    expect(consent.calls, isEmpty, reason: 'no UMP over the permission dialog');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(permissions.mediaRequests, 1);
    expect(consent.calls, ['update', 'form', 'init']);
    expect(settings.onboardingSeen, isTrue);
    expect(find.text('No access to photos'), findsOneWidget);
  });

  testWidgets('a seen onboarding is not shown again', (tester) async {
    await settings.markOnboardingSeen();
    await openOnboarding(tester, FakePermissions());

    expect(find.byType(OnboardingScreen), findsNothing);
    expect(home, findsOneWidget);
    expect(consent.calls, ['update', 'form', 'init']);
  });

  testWidgets('Arabic lays out without overflow', (tester) async {
    await openOnboarding(tester, FakePermissions(), locale: const Locale('ar'));

    expect(tester.takeException(), isNull);
    expect(find.text('اعرف سبب امتلاء هاتفك'), findsOneWidget);
    final switchRect = tester.getRect(analytics);
    expect(switchRect.left, lessThan(200), reason: 'switch sits at the end');
  });

  testWidgets('200% text scrolls and keeps both buttons on screen', (
    tester,
  ) async {
    await openOnboarding(tester, FakePermissions(), textScale: 2);

    expect(tester.takeException(), isNull);
    final screen = tester.view.physicalSize;
    for (final button in [later, allow]) {
      expect(tester.getRect(button).bottom, lessThanOrEqualTo(screen.height));
    }
    await tester.scrollUntilVisible(
      find.text('Privacy policy'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Privacy policy'), findsOneWidget);
  });
}
