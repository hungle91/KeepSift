import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:keepsift/main.dart';

import 'support/fake_permissions.dart';
import 'support/fake_storage.dart';
import 'support/fake_compress.dart';

void main() {
  testWidgets('unsupported locale falls back to English', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('sw')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(
      KeepSiftApp(
        compress: FakeCompressRepository(),
        storage: FakeStorage(),
        permissions: FakePermissions(),
      ),
    );
    await tester.pump();

    expect(find.text('Scan'), findsOneWidget);
  });

  testWidgets('Arabic is right-to-left', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('ar')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(
      KeepSiftApp(
        compress: FakeCompressRepository(),
        storage: FakeStorage(),
        permissions: FakePermissions(),
      ),
    );
    await tester.pump();

    final context = tester.element(find.byType(IndexedStack));
    expect(Directionality.of(context), TextDirection.rtl);
  });

  testWidgets('debug builds offer the pseudo-locale', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('en', 'XA')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(
      KeepSiftApp(
        compress: FakeCompressRepository(),
        storage: FakeStorage(),
        permissions: FakePermissions(),
      ),
    );
    await tester.pump();

    expect(find.text('[Šçåñ]'), findsOneWidget);
  });

  // What Android picks for its own resources (SYSTEM_DESIGN §16.1).
  for (final (tag, device, text) in const [
    ('zh-HK', Locale('zh', 'HK'), '掃描'),
    ('zh-MO', Locale('zh', 'MO'), '掃描'),
    ('zh-CN', Locale('zh', 'CN'), '扫描'),
    (
      'zh-Hant-HK',
      Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hant',
        countryCode: 'HK',
      ),
      '掃描',
    ),
    ('in-ID', Locale('in', 'ID'), 'Pindai'),
  ]) {
    testWidgets('$tag shows "$text"', (tester) async {
      tester.platformDispatcher.localesTestValue = [device];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await tester.pumpWidget(
        KeepSiftApp(
          compress: FakeCompressRepository(),
          storage: FakeStorage(),
          permissions: FakePermissions(),
        ),
      );
      await tester.pump();

      expect(find.text(text), findsOneWidget);
    });
  }

  testWidgets('a later Hong Kong entry does not override Simplified first', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const [
      Locale('zh', 'CN'),
      Locale('zh', 'HK'),
    ];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(
      KeepSiftApp(
        compress: FakeCompressRepository(),
        storage: FakeStorage(),
        permissions: FakePermissions(),
      ),
    );
    await tester.pump();

    expect(find.text('扫描'), findsOneWidget);
  });

  test('release builds keep exactly the 20 languages', () {
    final locales = appLocales(pseudo: false);

    expect(locales, hasLength(20));
    expect(locales, isNot(contains(pseudoLocale)));
  });
}
