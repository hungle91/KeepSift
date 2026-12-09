import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/entitlement_repository.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/dup_group_card.dart';
import 'package:keepsift/ui/results_screen.dart';
import 'package:keepsift/ui/similar_screen.dart';
import 'package:keepsift/ui/suggestion_card.dart';
import 'package:keepsift/ui/what_if_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_billing.dart';
import 'support/fake_cleanup.dart';
import 'support/fake_media.dart';
import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/fake_compress.dart';

late FakeScanRepository scan;
late FakeCleanupRepository cleanup;

final similarButton = find.widgetWithText(
  OutlinedButton,
  'Find similar photos in your library',
);
final similarButtonPro = find.widgetWithText(
  OutlinedButton,
  'Find similar photos in your library · Pro',
);

ScanResult fullResult({bool withSimilar = true}) => ScanResult(
  groups: [
    DupGroup(
      groupId: 1,
      type: GroupType.exact,
      memberIds: [1, 2],
      keepId: 1,
      reasonCode: 'earliest',
      reasonParams: {'count': '2', 'size': '1000000'},
      bytesReclaimable: 1000000,
    ),
    if (withSimilar) similarGroup(id: 2, members: [3, 4, 5]),
  ],
  bytesReclaimable: 3000000,
  scannedCount: 3856,
  skippedCount: 0,
);

ScanProgress progress(ScanMode mode, ScanStage stage) =>
    ScanProgress(mode: mode, stage: stage, done: 1, total: 4);

Future<void> openResults(
  WidgetTester tester, {
  bool pro = false,
  Size size = const Size(400, 2400),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({'pro_owned': pro});
  final prefs = await SharedPreferences.getInstance();
  scan = FakeScanRepository(stored: fullResult());
  cleanup = FakeCleanupRepository();
  final media = FakeMediaRepository();
  for (var id = 1; id <= 5; id++) {
    media.known[id] = sampleItem(id, size: 1000000);
  }
  await tester.pumpWidget(
    KeepSiftApp(
      compress: FakeCompressRepository(),
      storage: FakeStorage(),
      scan: scan,
      media: media,
      permissions: FakePermissions(),
      cleanup: cleanup,
      entitlement: EntitlementRepository(
        FakeBilling(),
        FakePlayPurchases()..past = [if (pro) playPurchase(acknowledged: true)],
        prefs,
      ),
    ),
  );
  await tester.pump();
  await tester.scrollUntilVisible(find.byType(SuggestionCard), 300);
  await tester.drag(find.byType(CustomScrollView), const Offset(0, -300));
  await tester.pump();
  await tester.tap(find.byType(SuggestionCard));
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump(const Duration(milliseconds: 500));
}

Future<void> pumpSome(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump(const Duration(milliseconds: 500));
}

/// The similar photos list as a Pro user reaches it: S04, the scan, its result.
Future<void> openSimilar(
  WidgetTester tester, {
  Size size = const Size(400, 2400),
}) async {
  await openResults(tester, pro: true, size: size);
  await tester.tap(similarButton);
  await pumpSome(tester);
  scan.emit(progress(ScanMode.fullLibrary, ScanStage.compare));
  scan.emit(fullResult());
  await pumpSome(tester);
}

void main() {
  testWidgets('S04 lists the identical group only, not the similar one', (
    tester,
  ) async {
    await openResults(tester);

    expect(find.byType(ResultsScreen), findsOneWidget);
    expect(find.byType(DupGroupCard), findsOneWidget);
    expect(find.text('can be freed from 1 group'), findsOneWidget);
  });

  testWidgets('Free: the button says Pro and opens the Pro screen', (
    tester,
  ) async {
    await openResults(tester);

    expect(similarButtonPro, findsOneWidget);
    await tester.tap(similarButtonPro);
    await pumpSome(tester);

    expect(find.text('Similar photos across your library'), findsOneWidget);
    expect(scan.starts, 0);
  });

  testWidgets('Pro: the button starts the full-library scan on S03', (
    tester,
  ) async {
    await openResults(tester, pro: true);

    expect(similarButton, findsOneWidget);
    await tester.tap(similarButton);
    await pumpSome(tester);
    scan.emit(progress(ScanMode.fullLibrary, ScanStage.analyze));
    await pumpSome(tester);

    expect(scan.modes, [ScanMode.fullLibrary]);
    expect(find.text('Scanning'), findsOneWidget);
    for (final stage in [
      'Indexing your library',
      'Comparing content',
      'Confirming identical photos',
      'Analyzing each photo',
      'Comparing the whole library',
    ]) {
      expect(find.text(stage), findsOneWidget, reason: stage);
    }
    expect(find.text('Finding burst shots'), findsNothing);
  });

  testWidgets('the standard scan lists its own four stages', (tester) async {
    await openResults(tester, pro: true);
    await tester.pageBack();
    await pumpSome(tester);
    await tester.tap(find.text('Scan'));
    await pumpSome(tester);
    scan.emit(progress(ScanMode.standard, ScanStage.burst));
    await pumpSome(tester);

    expect(find.text('Finding burst shots'), findsOneWidget);
    expect(find.text('Analyzing each photo'), findsNothing);
    expect(find.text('Comparing the whole library'), findsNothing);
  });

  testWidgets('the result opens the similar list, nothing selected', (
    tester,
  ) async {
    await openResults(tester, pro: true);
    await tester.tap(similarButton);
    await pumpSome(tester);
    scan.emit(progress(ScanMode.fullLibrary, ScanStage.compare));
    await pumpSome(tester);

    scan.emit(fullResult());
    await pumpSome(tester);

    expect(find.byType(SimilarScreen), findsOneWidget);
    expect(find.text('Similar photos'), findsOneWidget);
    expect(find.byType(DupGroupCard), findsOneWidget);
    expect(find.textContaining('Similar · frees'), findsOneWidget);
    expect(
      find.text('can be freed from 1 group. Nothing is selected yet.'),
      findsOneWidget,
    );
    expect(find.byType(WhatIfBar), findsNothing);
    expect(
      tester.widget<Checkbox>(find.byType(Checkbox)).value,
      isFalse,
      reason: 'similar groups are not selected from the start',
    );
  });

  testWidgets('selecting a similar group shows the cleanup bar', (
    tester,
  ) async {
    await openResults(tester, pro: true);
    await tester.tap(similarButton);
    await pumpSome(tester);
    scan.emit(progress(ScanMode.fullLibrary, ScanStage.compare));
    scan.emit(fullResult());
    await pumpSome(tester);

    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(find.byType(WhatIfBar), findsOneWidget);
    expect(find.textContaining('2 items selected'), findsOneWidget);
  });

  testWidgets('no similar photo: its own empty state, back to S04', (
    tester,
  ) async {
    await openResults(tester, pro: true);
    await tester.tap(similarButton);
    await pumpSome(tester);
    scan.emit(progress(ScanMode.fullLibrary, ScanStage.compare));
    await pumpSome(tester);

    scan.emit(fullResult(withSimilar: false));
    await pumpSome(tester);

    expect(find.byType(SimilarScreen), findsOneWidget);
    expect(find.text('No similar photos found'), findsOneWidget);
    expect(find.text('Looked at 3856 photos'), findsOneWidget);

    await tester.tap(find.text('Back to results'));
    await pumpSome(tester);

    expect(find.byType(ResultsScreen), findsOneWidget);
  });

  testWidgets('a group opens S05 titled for similar photos', (tester) async {
    await openSimilar(tester);

    await tester.tap(find.textContaining('Similar · frees'));
    await pumpSome(tester);

    expect(find.text('Similar · 3 photos'), findsOneWidget);
  });

  testWidgets(
    'the similar list cleans up only its own selection, never the hidden S04 one',
    (tester) async {
      await openSimilar(tester);
      await tester.tap(find.byType(Checkbox));
      await tester.pump();

      await tester.tap(
        find.widgetWithText(
          FilledButton,
          'Move to trash · undo within 30 days',
        ),
      );
      await pumpSome(tester);

      // Photo 2 is selected on S04 from the start; it stays out of this cleanup.
      expect(cleanup.calls, [
        [4, 5],
      ]);
    },
  );

  testWidgets('Undo after a cleanup returns to the similar list', (
    tester,
  ) async {
    await openSimilar(tester);
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    await tester.tap(
      find.widgetWithText(FilledButton, 'Move to trash · undo within 30 days'),
    );
    await pumpSome(tester);

    await tester.tap(find.text('Undo'));
    await pumpSome(tester);

    expect(find.byType(SimilarScreen), findsOneWidget);
    expect(find.byType(DupGroupCard), findsOneWidget);
  });

  for (final scale in [1.0, 2.0]) {
    testWidgets(
      'S03 and the similar list lay out in Arabic at ${scale}x text',
      (tester) async {
        await openResults(tester, pro: true, size: const Size(360, 760));
        await tester.tap(similarButton);
        await pumpSome(tester);
        scan.emit(progress(ScanMode.fullLibrary, ScanStage.analyze));
        await pumpSome(tester);
        tester.platformDispatcher.localesTestValue = [const Locale('ar')];
        addTearDown(tester.platformDispatcher.clearLocalesTestValue);
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        scan.emit(fullResult());
        await tester.pumpAndSettle();

        expect(find.byType(SimilarScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
