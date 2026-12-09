import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/logic/app_languages.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/language_screen.dart';
import 'package:keepsift/logic/locale_view_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'support/fake_cleanup.dart';
import 'support/fake_history.dart';
import 'support/fake_locale.dart';
import 'support/fake_media.dart';
import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/fake_compress.dart';

late FakeLocaleRepository locales;

Future<void> openLanguage(
  WidgetTester tester, {
  String? stored,
  double textScale = 1,
}) async {
  locales = FakeLocaleRepository(stored);
  tester.platformDispatcher.localesTestValue = [const Locale('en')];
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
      scan: FakeScanRepository(),
      media: FakeMediaRepository(),
      permissions: FakePermissions(),
      cleanup: FakeCleanupRepository(),
      history: FakeHistoryRepository(),
      locales: locales,
      appLocale: stored,
    ),
  );
  await tester.pump();
  Navigator.of(tester.element(find.byType(Scaffold).first))
      .push(LanguageScreen.page());
  await tester.pumpAndSettle();
}

/// The name on the picked row; null when "System default" is picked.
String? picked(WidgetTester tester) {
  final value = tester.widget<RadioGroup<int>>(find.byType(RadioGroup<int>));
  final index = value.groupValue!;
  return index < 0 ? null : appLanguages[index].name;
}

TextDirection direction(WidgetTester tester) =>
    Directionality.of(tester.element(find.byType(LanguageScreen)));

Finder title(String text) =>
    find.descendant(of: find.byType(AppBar), matching: find.text(text));

void main() {
  testWidgets('System default first, then the 20 names; system picked', (
    tester,
  ) async {
    await openLanguage(tester);

    expect(title('Language'), findsOneWidget);
    expect(picked(tester), isNull);
    double top(String text) => tester.getTopLeft(find.text(text)).dy;
    expect(top('System default'), lessThan(top('Tiếng Việt')));
    expect(top('Tiếng Việt'), lessThan(top('English')));
    await tester.scrollUntilVisible(find.text('Nederlands'), 200);
    expect(top('Polski'), lessThan(top('Nederlands')));
  });

  testWidgets('a regional tag kept by Android picks the row it shows', (
    tester,
  ) async {
    await openLanguage(tester, stored: 'fr-CA');

    expect(picked(tester), 'Français');
    expect(title('Langue'), findsOneWidget);
  });

  testWidgets('Arabic applies at once, right to left, and the screen stays', (
    tester,
  ) async {
    await openLanguage(tester);
    await tester.scrollUntilVisible(find.text('العربية'), 100);
    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();

    expect(locales.writes, ['ar']);
    expect(picked(tester), 'العربية');
    expect(direction(tester), TextDirection.rtl);
    expect(title('اللغة'), findsOneWidget);

    await tester.fling(find.byType(ListView), const Offset(0, 3000), 3000);
    await tester.pumpAndSettle();
    await tester.tap(find.text('لغة النظام'));
    await tester.pumpAndSettle();

    expect(locales.writes, ['ar', null]);
    expect(picked(tester), isNull);
    expect(direction(tester), TextDirection.ltr);
    expect(title('Language'), findsOneWidget);
  });

  testWidgets('a failed write puts the last pick back', (tester) async {
    await openLanguage(tester, stored: 'de');
    locales.writeError = Exception('no');
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(locales.writes, ['en']);
    expect(picked(tester), 'Deutsch');
    expect(title('Sprache'), findsOneWidget);
  });

  testWidgets('a pick made in the system Settings shows when locales change', (
    tester,
  ) async {
    await openLanguage(tester);
    locales.stored = 'ja';
    tester.platformDispatcher.localesTestValue = [const Locale('ja')];
    await tester.pumpAndSettle();

    expect(picked(tester), '日本語');
    expect(title('言語'), findsOneWidget);
  });

  testWidgets('200% text in Arabic lays out without overflow', (tester) async {
    await openLanguage(tester, stored: 'ar', textScale: 2);

    expect(tester.takeException(), isNull);
    expect(direction(tester), TextDirection.rtl);
    expect(
      tester.getRect(find.byType(Radio<int>).first).left,
      greaterThan(200),
      reason: 'the radio sits at the start, on the right',
    );
  });

  testWidgets('a read started before a pick does not undo it', (tester) async {
    await openLanguage(tester);
    final model = Provider.of<LocaleViewModel>(
      tester.element(find.byType(LanguageScreen)),
      listen: false,
    );
    locales.slowRead = Completer();
    final read = model.reload();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    locales.slowRead!.complete(null);
    await read;
    await tester.pumpAndSettle();

    expect(locales.writes, ['en']);
    expect(picked(tester), 'English');
  });

  testWidgets('each name carries its language for screen readers', (
    tester,
  ) async {
    await openLanguage(tester);
    final span = tester.widget<Text>(find.text('日本語')).textSpan! as TextSpan;
    expect(span.locale, const Locale('ja'));
  });
}
