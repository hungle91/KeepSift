import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/ui/compare_screen.dart';
import 'package:keepsift/ui/group_screen.dart';
import 'package:keepsift/ui/results_screen.dart';
import 'package:keepsift/ui/what_if_bar.dart';
import 'package:material_ui/material_ui.dart';

import 'results_screen_test.dart' show mediaFor, openResults;
import 'support/fake_media.dart';

Future<void> openGroup(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  double textScale = 1,
  FakeMediaRepository? media,
}) async {
  await openResults(tester, locale: locale, textScale: textScale, media: media);
  await tester.tap(find.text('+3'));
  await tester.pumpAndSettle();
  expect(find.byType(GroupScreen), findsOneWidget);
}

final boxes = find.byType(Checkbox);
final keepButtons = find.widgetWithText(TextButton, 'Keep this photo');

void main() {
  testWidgets('layout: title, reason, one keeper, boxes for the rest', (
    tester,
  ) async {
    await openGroup(tester);

    expect(find.text('100% identical · 5 photos'), findsOneWidget);
    expect(find.textContaining('Identical down to the byte.'), findsOneWidget);
    expect(find.text('Keep'), findsOneWidget);
    expect(boxes, findsNWidgets(4));
    expect(keepButtons, findsNWidgets(4));
    expect(tester.widgetList<Checkbox>(boxes).every((b) => b.value!), isTrue);
    expect(find.byType(WhatIfBar), findsOneWidget);
    expect(find.textContaining('Camera'), findsWidgets);
  });

  testWidgets('Keep this photo moves the keeper and unselects it', (
    tester,
  ) async {
    await openGroup(tester);
    expect(find.textContaining('5 photos selected'), findsOneWidget);

    await tester.tap(keepButtons.at(1));
    await tester.pumpAndSettle();

    expect(find.text('Keep'), findsOneWidget);
    expect(boxes, findsNWidgets(4));
    final values = [
      for (final b in tester.widgetList<Checkbox>(boxes)) b.value,
    ];
    expect(values.where((v) => v!).length, 3);
    expect(values.first, isFalse);
    expect(find.textContaining('4 photos selected'), findsOneWidget);
    expect(find.textContaining('The kept photo'), findsNothing);
  });

  testWidgets('a box toggles one photo; the shared selection reaches S04', (
    tester,
  ) async {
    await openGroup(tester);
    await tester.tap(boxes.first);
    await tester.pump();
    expect(find.textContaining('4 photos selected'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.textContaining('4 photos selected'), findsOneWidget);
  });

  testWidgets('a photo opens S06 on that photo', (tester) async {
    await openGroup(tester);
    await tester.tap(find.bySemanticsLabel('View photo 3'));
    await tester.pumpAndSettle();
    final compare = tester.widget<CompareScreen>(find.byType(CompareScreen));
    expect(compare.initial, 2);
    expect(compare.items, hasLength(5));
  });

  testWidgets('a thumbnail that cannot load draws an icon, text stays', (
    tester,
  ) async {
    await openGroup(tester);
    expect(find.byIcon(Icons.broken_image), findsNWidgets(5));
    expect(find.byType(Image), findsNothing);
    expect(find.textContaining('· Camera'), findsWidgets);
  });

  testWidgets('a group that is gone says so and goes back', (tester) async {
    await openResults(tester);
    Navigator.of(tester.element(find.byType(ResultsScreen)))
        .push(GroupScreen.page(99));
    await tester.pumpAndSettle();
    expect(find.text('This group is gone'), findsOneWidget);

    await tester.tap(find.text('Back to results'));
    await tester.pumpAndSettle();
    expect(find.byType(GroupScreen), findsNothing);
  });

  testWidgets('a read error offers Try again', (tester) async {
    final media = mediaFor(10)..itemsError = Exception('x');
    await openResults(tester, media: media);
    Navigator.of(tester.element(find.byType(ResultsScreen)))
        .push(GroupScreen.page(1));
    await tester.pumpAndSettle();
    expect(find.text('Can’t read this group'), findsOneWidget);
    expect(find.text('Nothing was deleted.'), findsOneWidget);

    media.itemsError = null;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('100% identical · 5 photos'), findsOneWidget);
  });

  testWidgets('Arabic at 200% text lays out without overflow', (tester) async {
    await openGroup(tester, locale: const Locale('ar'), textScale: 2);
    expect(tester.takeException(), isNull);
    await tester.drag(find.byType(ListView), const Offset(0, -2000));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
