import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/logic/cleanup_view_model.dart';
import 'package:keepsift/ui/cleanup_screen.dart';
import 'package:keepsift/ui/dup_group_card.dart';
import 'package:keepsift/ui/result_summary.dart';
import 'package:keepsift/ui/results_screen.dart';
import 'package:keepsift/ui/scan_screen.dart';
import 'package:keepsift/ui/suggestion_card.dart';
import 'package:keepsift/ui/what_if_bar.dart';
import 'package:material_ui/material_ui.dart';

import 'results_screen_test.dart' show mediaFor, openResults;
import 'support/fake_cleanup.dart';
import 'support/fake_consent_client.dart';
import 'support/fake_storage.dart';

final trashButton = find.widgetWithText(
  FilledButton,
  'Move to trash · undo within 30 days',
);

/// The selection on S04 at open: the exact groups but their kept photos.
const preselected = [2, 3, 4, 5, 10];

Future<void> trash(WidgetTester tester) async {
  await tester.tap(trashButton);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump(const Duration(milliseconds: 500));
}

void main() {
  group('interstitial after Done', () {
    late FakeConsentClient consent;
    late FakeCleanupRepository cleanup;

    Future<void> openS09(WidgetTester tester) async {
      consent = FakeConsentClient();
      cleanup = FakeCleanupRepository();
      await openResults(tester, cleanup: cleanup, consent: consent);
      await trash(tester);
      await tester.pump();
    }

    testWidgets('a loaded ad shows first, then Home', (tester) async {
      await openS09(tester);
      consent.interstitials.single.load();
      await tester.pump();

      await tester.tap(find.text('Done'));
      await tester.pump();

      expect(consent.interstitials.single.shown, isTrue);
      expect(find.byType(CleanupScreen), findsOneWidget);

      consent.interstitials.single.dismissed.complete();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(CleanupScreen), findsNothing);
      expect(find.byType(SuggestionCard), findsWidgets);
    });

    testWidgets('no ad yet: Done goes Home at once', (tester) async {
      await openS09(tester);

      await tester.tap(find.text('Done'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(consent.interstitials.single.shown, isFalse);
      expect(find.byType(CleanupScreen), findsNothing);
    });

    testWidgets('Back shows no ad', (tester) async {
      await openS09(tester);
      consent.interstitials.single.load();
      await tester.pump();

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(consent.interstitials.single.shown, isFalse);
      expect(find.byType(CleanupScreen), findsNothing);
    });
  });

  testWidgets('a dismissed dialog stays on S04 with the selection', (
    tester,
  ) async {
    final cleanup = FakeCleanupRepository()..answers.add(null);
    await openResults(tester, cleanup: cleanup);

    await trash(tester);

    expect(cleanup.calls.single.toSet(), preselected.toSet());
    expect(find.byType(ResultsScreen), findsOneWidget);
    expect(find.byType(CleanupScreen), findsNothing);
    expect(find.textContaining('5 items selected'), findsOneWidget);
  });

  testWidgets('an error before any dialog says nothing moved', (tester) async {
    final cleanup = FakeCleanupRepository()
      ..answers.add(Exception('SecurityException'));
    await openResults(tester, cleanup: cleanup);

    await trash(tester);

    expect(
      find.text('Nothing was moved to the trash. Try again.'),
      findsOneWidget,
    );
    expect(find.byType(ResultsScreen), findsOneWidget);
  });

  testWidgets('the actions are off while the dialog is open', (tester) async {
    final dialog = Completer<CleanupOutcome?>();
    final cleanup = FakeCleanupRepository()..answers.add(dialog.future);
    await openResults(tester, cleanup: cleanup);

    await tester.tap(trashButton);
    await tester.pump();

    expect(tester.widget<FilledButton>(trashButton).onPressed, isNull);

    dialog.complete(null);
    await tester.pump();
    expect(tester.widget<FilledButton>(trashButton).onPressed, isNotNull);
  });

  group('agreed', () {
    Future<void> agree(WidgetTester tester) async {
      await openResults(tester, cleanup: FakeCleanupRepository());
      await trash(tester);
    }

    testWidgets('S09 says the items wait in the trash', (tester) async {
      await agree(tester);

      expect(find.byType(CleanupScreen), findsOneWidget);
      expect(find.text('Moved 5 items to the trash'), findsOneWidget);
      expect(
        find.text(
          'No space is freed until you empty the trash, or after 30 days at most.',
        ),
        findsOneWidget,
      );
      expect(find.text('Freed now'), findsOneWidget);
      expect(find.text('Held in the trash'), findsOneWidget);
      expect(find.textContaining('500'), findsOneWidget);
      final undo = find.widgetWithText(OutlinedButton, 'Undo');
      expect(tester.widget<OutlinedButton>(undo).onPressed, isNotNull);
      expect(
        find.widgetWithText(TextButton, 'Empty the trash'),
        findsOneWidget,
      );
    });

    testWidgets('back goes to Home, not to the results', (tester) async {
      await agree(tester);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(find.byType(CleanupScreen), findsNothing);
      expect(find.byType(ResultsScreen), findsNothing);
      expect(find.byType(NavigationBar), findsOneWidget);
    });

    testWidgets('Done goes to Home and the results lose the moved photos', (
      tester,
    ) async {
      await agree(tester);

      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();
      expect(find.byType(ResultsScreen), findsNothing);

      await tester.tap(find.byType(SuggestionCard));
      await tester.pumpAndSettle();

      // Both exact groups are down to their kept photo; only the burst is left.
      expect(find.byType(DupGroupCard), findsOneWidget);
      expect(find.textContaining('items selected'), findsNothing);
    });

    testWidgets('Empty the trash opens the Trash tab', (tester) async {
      await agree(tester);

      await tester.tap(find.text('Empty the trash'));
      await tester.pumpAndSettle();

      expect(find.byType(CleanupScreen), findsNothing);
      expect(
        tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
        1,
      );
    });
  });

  testWidgets('partial failure offers a retry that adds up', (tester) async {
    final cleanup = FakeCleanupRepository()
      ..answers.add(
        CleanupOutcome(doneIds: [2, 3], failedIds: [4, 5, 10], doneBytes: 200),
      );
    await openResults(tester, cleanup: cleanup);
    await trash(tester);

    expect(find.text('Moved 2 items, 3 left'), findsOneWidget);
    expect(
      find.text('3 items could not be moved and are still where they were.'),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.warning), findsOneWidget);
    final undo = find.widgetWithText(TextButton, 'Undo');
    expect(tester.widget<TextButton>(undo).onPressed, isNotNull);

    await tester.tap(find.text('Retry 3 items'));
    await tester.pump();

    expect(cleanup.calls.last, [4, 5, 10]);
    expect(find.text('Moved 5 items to the trash'), findsOneWidget);
    expect(find.textContaining('500'), findsOneWidget);
  });

  testWidgets('loading while later batches run', (tester) async {
    // One exact group of 2002: 2001 selected, so two dialogs.
    final ids = List.generate(2002, (i) => i + 1);
    final second = Completer<CleanupOutcome?>();
    final cleanup = FakeCleanupRepository()
      ..answers.addAll([moved(ids.sublist(1, 2001)), second.future]);
    await openResults(
      tester,
      stored: ScanResult(
        groups: [
          DupGroup(
            groupId: 1,
            type: GroupType.exact,
            memberIds: ids,
            keepId: 1,
            reasonCode: 'earliest',
            reasonParams: {'count': '2002'},
            bytesReclaimable: 2001000000,
          ),
        ],
        bytesReclaimable: 2001000000,
        scannedCount: 2002,
        skippedCount: 0,
      ),
      media: mediaFor(2002),
      cleanup: cleanup,
    );

    await trash(tester);

    expect(find.text('Moving to the trash'), findsOneWidget);
    expect(find.byType(ScanBar), findsOneWidget);
    expect(find.text('Done'), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(find.text('Moving to the trash'), findsOneWidget);

    second.complete(moved([2002]));
    await tester.pump();

    expect(find.text('Moved 2001 items to the trash'), findsOneWidget);
  });

  group('delete permanently', () {
    final deleteButton = find.ancestor(
      of: find.textContaining('Delete for good'),
      matching: find.byType(TextButton),
    );

    Future<void> delete(WidgetTester tester) async {
      await tester.tap(deleteButton);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
    }

    testWidgets('S09 says what was freed and the free space read again', (
      tester,
    ) async {
      final cleanup = FakeCleanupRepository();
      await openResults(tester, cleanup: cleanup);

      await delete(tester);

      expect(cleanup.actions, [CleanupAction.deletePermanently]);
      expect(find.text('Deleted 5 items permanently'), findsOneWidget);
      expect(
        find.textContaining(RegExp(r'^9.4.GB free of 128.GB\.$')),
        findsOneWidget,
      );
      final sizes = tester
          .widgetList<Text>(
            find.descendant(
              of: find.byType(ResultSummary),
              matching: find.byType(Text),
            ),
          )
          .map((t) => t.data)
          .toList();
      expect(sizes, [
        matches(RegExp(r'^500.B$')),
        'Freed now',
        matches(RegExp(r'^0.B$')),
        'Held in the trash',
      ]);
      expect(find.text('Undo'), findsNothing);
      expect(find.text('Empty the trash'), findsNothing);
      expect(find.widgetWithText(FilledButton, 'Done'), findsOneWidget);
    });

    testWidgets('a failed free space read leaves the line out', (tester) async {
      // Home reads first; the read after the delete fails.
      final storage = FakeStorage.sequence([
        sampleSummary(),
        Exception('stats'),
      ]);
      await openResults(
        tester,
        cleanup: FakeCleanupRepository(),
        storage: storage,
      );

      await delete(tester);

      expect(storage.calls, 2);
      expect(find.text('Deleted 5 items permanently'), findsOneWidget);
      expect(find.textContaining('free of'), findsNothing);
      expect(find.widgetWithText(FilledButton, 'Done'), findsOneWidget);
    });

    testWidgets('the actions are off while the dialog is open', (tester) async {
      final dialog = Completer<CleanupOutcome?>();
      final cleanup = FakeCleanupRepository()..answers.add(dialog.future);
      await openResults(tester, cleanup: cleanup);

      await tester.tap(deleteButton);
      await tester.pump();

      expect(tester.widget<TextButton>(deleteButton).onPressed, isNull);
      expect(tester.widget<FilledButton>(trashButton).onPressed, isNull);

      dialog.complete(null);
      await tester.pump();
      expect(find.byType(ResultsScreen), findsOneWidget);
      expect(tester.widget<TextButton>(deleteButton).onPressed, isNotNull);
    });

    testWidgets('an error does not claim nothing was deleted', (tester) async {
      final cleanup = FakeCleanupRepository()
        ..answers.add(Exception('SecurityException'));
      await openResults(tester, cleanup: cleanup);

      await delete(tester);

      expect(
        find.text(
          'Something went wrong while deleting. Scan again to update the list.',
        ),
        findsOneWidget,
      );
      expect(find.byType(ResultsScreen), findsOneWidget);
    });

    testWidgets('partial failure offers a retry and no undo', (tester) async {
      final cleanup = FakeCleanupRepository()
        ..answers.add(
          CleanupOutcome(
            doneIds: [2, 3],
            failedIds: [4, 5, 10],
            doneBytes: 200,
          ),
        );
      await openResults(tester, cleanup: cleanup);
      await delete(tester);

      expect(find.text('Deleted 2 items, 3 left'), findsOneWidget);
      expect(
        find.text(
          '3 items could not be deleted and are still where they were.',
        ),
        findsOneWidget,
      );
      expect(find.textContaining('free of'), findsNothing);
      expect(find.byIcon(Icons.warning), findsOneWidget);
      expect(find.text('Undo'), findsNothing);

      await tester.tap(find.text('Retry 3 items'));
      await tester.pump();

      expect(cleanup.actions.last, CleanupAction.deletePermanently);
      expect(cleanup.calls.last, [4, 5, 10]);
      expect(find.text('Deleted 5 items permanently'), findsOneWidget);
    });

    testWidgets('loading says deleting', (tester) async {
      final ids = List.generate(2002, (i) => i + 1);
      final second = Completer<CleanupOutcome?>();
      final cleanup = FakeCleanupRepository()
        ..answers.addAll([moved(ids.sublist(1, 2001)), second.future]);
      await openResults(
        tester,
        stored: ScanResult(
          groups: [
            DupGroup(
              groupId: 1,
              type: GroupType.exact,
              memberIds: ids,
              keepId: 1,
              reasonCode: 'earliest',
              reasonParams: {'count': '2002'},
              bytesReclaimable: 2001000000,
            ),
          ],
          bytesReclaimable: 2001000000,
          scannedCount: 2002,
          skippedCount: 0,
        ),
        media: mediaFor(2002),
        cleanup: cleanup,
      );

      await delete(tester);

      expect(find.text('Deleting'), findsOneWidget);

      second.complete(moved([2002]));
      await tester.pump();

      expect(find.text('Deleted 2001 items permanently'), findsOneWidget);
    });

    testWidgets('Arabic at 200% text: right to left, no exception', (
      tester,
    ) async {
      await openResults(
        tester,
        cleanup: FakeCleanupRepository(),
        locale: const Locale('ar'),
        textScale: 2,
        size: const Size(360, 640),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(WhatIfBar),
          matching: find.byType(FilledButton),
        ),
      );
      await tester.pumpAndSettle();
      final deleteAr = find.descendant(
        of: find.byType(TextButton),
        matching: find.textContaining('حذف نهائي'),
      );
      await tester.ensureVisible(deleteAr);
      await tester.pumpAndSettle();
      await tester.tap(deleteAr);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      expect(tester.takeException(), isNull);
      expect(find.byType(CleanupScreen), findsOneWidget);
      expect(find.textContaining('نهائيًا'), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.byType(ResultSummary))),
        TextDirection.rtl,
      );
    });
  });

  testWidgets('Arabic at 200% text: right to left, sizes stacked', (
    tester,
  ) async {
    await openResults(
      tester,
      cleanup: FakeCleanupRepository(),
      locale: const Locale('ar'),
      textScale: 2,
      size: const Size(360, 640),
    );
    await tester.pumpAndSettle();
    // The compact bar: its one button opens the sheet with both actions.
    await tester.tap(
      find.descendant(
        of: find.byType(WhatIfBar),
        matching: find.byType(FilledButton),
      ),
    );
    await tester.pumpAndSettle();
    final trashAr = find.descendant(
      of: find.byType(FilledButton),
      matching: find.textContaining('المهملات'),
    );
    await tester.ensureVisible(trashAr);
    await tester.pumpAndSettle();
    await tester.tap(trashAr);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    expect(tester.takeException(), isNull);
    expect(find.byType(CleanupScreen), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(ResultSummary))),
      TextDirection.rtl,
    );
    expect(
      find.descendant(
        of: find.byType(ResultSummary),
        matching: find.byType(Row),
      ),
      findsNothing,
    );
  });

  group('undo', () {
    Future<FakeCleanupRepository> trashed(
      WidgetTester tester, {
      List<Object?> restore = const [],
      Locale locale = const Locale('en'),
    }) async {
      final cleanup = FakeCleanupRepository()..restoreAnswers.addAll(restore);
      if (locale.languageCode == 'en') {
        await openResults(tester, cleanup: cleanup);
        await trash(tester);
        return cleanup;
      }
      await openResults(
        tester,
        cleanup: cleanup,
        locale: locale,
        textScale: 2,
        size: const Size(360, 640),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(WhatIfBar),
          matching: find.byType(FilledButton),
        ),
      );
      await tester.pumpAndSettle();
      final trashAr = find.descendant(
        of: find.byType(FilledButton),
        matching: find.textContaining('المهملات'),
      );
      await tester.ensureVisible(trashAr);
      await tester.pumpAndSettle();
      await tester.tap(trashAr);
      await tester.pumpAndSettle();
      return cleanup;
    }

    Future<void> undo(WidgetTester tester) async {
      final button = find.descendant(
        of: find.byType(CleanupScreen),
        matching: find.byType(OutlinedButton),
      );
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
    }

    testWidgets('brings the photos back to S04, still selected', (
      tester,
    ) async {
      final cleanup = await trashed(tester);

      await undo(tester);

      expect(cleanup.restoreCalls.single.toSet(), preselected.toSet());
      expect(find.byType(CleanupScreen), findsNothing);
      expect(find.byType(ResultsScreen), findsOneWidget);
      expect(find.textContaining('5 items selected'), findsOneWidget);
      expect(find.text('Restored 5 items'), findsOneWidget);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(NavigationBar), findsOneWidget);
    });

    testWidgets('a dismissed dialog stays on S09', (tester) async {
      await trashed(tester, restore: [null]);

      await undo(tester);

      expect(find.byType(CleanupScreen), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
      final button = find.widgetWithText(OutlinedButton, 'Undo');
      expect(tester.widget<OutlinedButton>(button).onPressed, isNotNull);
    });

    testWidgets('an error stays on S09 and says the items wait in the trash', (
      tester,
    ) async {
      await trashed(tester, restore: [Exception('SecurityException')]);

      await undo(tester);

      expect(find.byType(CleanupScreen), findsOneWidget);
      expect(
        find.text("Couldn't restore. The items are still in the trash."),
        findsOneWidget,
      );
    });

    testWidgets('says how many stay in the trash, which stay out of S04', (
      tester,
    ) async {
      await trashed(
        tester,
        restore: [
          CleanupOutcome(doneIds: [2, 3, 4], failedIds: [5, 10], doneBytes: 0),
        ],
      );

      await undo(tester);

      expect(find.byType(ResultsScreen), findsOneWidget);
      expect(
        find.text('Restored 3 items, 2 still in the trash'),
        findsOneWidget,
      );
      expect(find.textContaining('3 items selected'), findsOneWidget);
    });

    testWidgets('loading while later batches run, and back waits', (
      tester,
    ) async {
      final ids = List.generate(2002, (i) => i + 1);
      final second = Completer<CleanupOutcome?>();
      final cleanup = FakeCleanupRepository()
        ..restoreAnswers.addAll([moved(ids.sublist(1, 2001)), second.future]);
      await openResults(
        tester,
        stored: ScanResult(
          groups: [
            DupGroup(
              groupId: 1,
              type: GroupType.exact,
              memberIds: ids,
              keepId: 1,
              reasonCode: 'earliest',
              reasonParams: {'count': '2002'},
              bytesReclaimable: 2001000000,
            ),
          ],
          bytesReclaimable: 2001000000,
          scannedCount: 2002,
          skippedCount: 0,
        ),
        media: mediaFor(2002),
        cleanup: cleanup,
      );
      await trash(tester);
      await tester.pump();

      await undo(tester);

      expect(find.text('Restoring'), findsOneWidget);
      expect(find.byType(ScanBar), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.text('Restoring'), findsOneWidget);

      second.complete(moved([2002]));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(ResultsScreen), findsOneWidget);
      expect(find.text('Restored 2001 items'), findsOneWidget);
    });

    testWidgets('Arabic at 200% text: no exception', (tester) async {
      await trashed(
        tester,
        locale: const Locale('ar'),
        restore: [
          CleanupOutcome(doneIds: [2, 3, 4], failedIds: [5, 10], doneBytes: 0),
        ],
      );

      await undo(tester);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(ResultsScreen), findsOneWidget);
      expect(find.textContaining('في المهملات'), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.byType(SnackBar))),
        TextDirection.rtl,
      );
    });
  });
}
