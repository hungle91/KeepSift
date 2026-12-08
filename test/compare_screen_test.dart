import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/media_repository.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/ui/compare_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'support/fake_media.dart';

final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==',
);

Future<FakeMediaRepository> open(
  WidgetTester tester,
  List<int> ids, {
  int initial = 0,
  Set<int>? loadable,
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  final media = FakeMediaRepository();
  for (final id in loadable ?? ids.toSet()) {
    media.photos[id] = _png;
  }
  tester.view.physicalSize = const Size(400, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    Provider<MediaRepository>.value(
      value: media,
      child: MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: CompareScreen(
          items: [for (final id in ids) sampleItem(id)],
          initial: initial,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return media;
}

void main() {
  testWidgets('group: kept photo on top, title counts, next and previous', (
    tester,
  ) async {
    await open(tester, [1, 2, 3]);
    expect(find.text('Compare · 2 / 3'), findsOneWidget);
    expect(find.text('Keep'), findsOneWidget);
    expect(find.textContaining('4000 × 3000 · '), findsNWidgets(2));
    expect(
      tester
          .widget<TextButton>(find.widgetWithText(TextButton, 'Previous photo'))
          .onPressed,
      isNull,
    );

    await tester.tap(find.text('Next photo'));
    await tester.pumpAndSettle();
    expect(find.text('Compare · 3 / 3'), findsOneWidget);
    expect(
      tester
          .widget<TextButton>(find.widgetWithText(TextButton, 'Next photo'))
          .onPressed,
      isNull,
    );

    await tester.tap(find.text('Previous photo'));
    await tester.pumpAndSettle();
    expect(find.text('Compare · 2 / 3'), findsOneWidget);
  });

  testWidgets('swiping sideways changes the photo below', (tester) async {
    await open(tester, [1, 2, 3]);
    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1500);
    await tester.pumpAndSettle();
    expect(find.text('Compare · 3 / 3'), findsOneWidget);
  });

  testWidgets('opens on the tapped photo', (tester) async {
    await open(tester, [1, 2, 3], initial: 2);
    expect(find.text('Compare · 3 / 3'), findsOneWidget);
  });

  testWidgets('one photo: no keep badge, no buttons, date not time', (
    tester,
  ) async {
    await open(tester, [5]);
    expect(find.text('Photo'), findsOneWidget);
    expect(find.text('Keep'), findsNothing);
    expect(find.byType(TextButton), findsNothing);
    expect(find.textContaining(':'), findsNothing);
  });

  testWidgets('loading shows a grey block with a label', (tester) async {
    final media = FakeMediaRepository()..photos[1] = _png;
    media.photoGate = Future<void>.delayed(const Duration(seconds: 5));
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      Provider<MediaRepository>.value(
        value: media,
        child: MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: CompareScreen(items: [sampleItem(1)]),
        ),
      ),
    );
    await tester.pump();
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 6));
  });

  testWidgets('photo that cannot be read shows the error and Back', (
    tester,
  ) async {
    await open(tester, [5], loadable: {});
    expect(find.text('Can’t open the photo'), findsOneWidget);
    expect(
      find.text('The file may have been deleted or damaged.'),
      findsOneWidget,
    );
    expect(find.widgetWithText(OutlinedButton, 'Back'), findsOneWidget);
  });

  testWidgets('kept photo unreadable: the error stays in its frame', (
    tester,
  ) async {
    await open(tester, [1, 2, 3], loadable: {2, 3});
    expect(find.text('Can’t open the photo'), findsOneWidget);
    expect(find.byType(PageView), findsOneWidget);
    expect(find.text('Next photo'), findsOneWidget);
  });

  testWidgets('Arabic at 200% text lays out without overflow', (tester) async {
    await open(tester, [1, 2, 3], locale: const Locale('ar'), textScale: 2);
    expect(tester.takeException(), isNull);
    expect(find.text('الصورة التالية'), findsOneWidget);
  });
}
