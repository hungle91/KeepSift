import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spacesense/main.dart';

void main() {
  testWidgets('unsupported locale falls back to English', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('sw')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(const SpaceSenseApp());

    expect(find.text('Scan'), findsOneWidget);
  });

  testWidgets('Arabic is right-to-left', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('ar')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(const SpaceSenseApp());

    final context = tester.element(find.byType(Scaffold));
    expect(Directionality.of(context), TextDirection.rtl);
  });

  testWidgets('debug builds offer the pseudo-locale', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('en', 'XA')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(const SpaceSenseApp());

    expect(find.text('[Šçåñ]'), findsOneWidget);
  });

  test('release builds keep exactly the 20 languages', () {
    final locales = appLocales(pseudo: false);

    expect(locales, hasLength(20));
    expect(locales, isNot(contains(pseudoLocale)));
  });
}
