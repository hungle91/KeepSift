import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/logic/cleanup_view_model.dart';
import 'package:keepsift/logic/format_size.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/history_screen.dart';
import 'package:keepsift/ui/skeleton.dart';
import 'package:keepsift/ui/what_if_bar.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_cleanup.dart';
import 'support/fake_media.dart';
import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/fake_compress.dart';

const _day = Duration.millisecondsPerDay;

/// Expires an hour short of [days] + 1 days from now, so it reads as [days] + 1 left.
TrashItem trashed(
  int id, {
  int size = 1000000,
  int? days,
  CategoryKind kind = CategoryKind.image,
  String? name,
}) => TrashItem(
  id: id,
  kind: kind,
  sizeBytes: size,
  expiresAtMillis: days == null
      ? null
      : DateTime.now().millisecondsSinceEpoch + (days + 1) * _day - 3600000,
  name: name,
);

final en = lookupAppLocalizations(const Locale('en'));

Finder inBar(String label) =>
    find.descendant(of: find.byType(NavigationBar), matching: find.text(label));

Future<void> openTrash(
  WidgetTester tester, {
  FakeCleanupRepository? cleanup,
  FakePermissions? permissions,
  FakeScanRepository? scan,
  Locale locale = const Locale('en'),
  double textScale = 1,
  Size size = const Size(400, 900),
}) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    KeepSiftApp(
      compress: FakeCompressRepository(),
      storage: FakeStorage(),
      scan: scan ?? FakeScanRepository(),
      media: FakeMediaRepository(),
      permissions: permissions ?? FakePermissions(),
      cleanup: cleanup ?? FakeCleanupRepository(),
    ),
  );
  await tester.pump();
  await tester.tap(find.byIcon(Icons.delete));
  await tester.pump();
}

void main() {
  testWidgets('grey blocks while the first read is slow', (tester) async {
    final read = Completer<List<TrashItem>>();
    await openTrash(
      tester,
      cleanup: FakeCleanupRepository()..trashContents = read.future,
    );

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.byType(Skeleton), findsOneWidget);

    read.complete([trashed(1, name: 'IMG_1.jpg')]);
    await tester.pumpAndSettle();
    expect(find.byType(Skeleton), findsNothing);
    expect(find.text('IMG_1.jpg'), findsOneWidget);
  });

  testWidgets('the total held, then the latest moved first, with days left', (
    tester,
  ) async {
    await openTrash(
      tester,
      cleanup: FakeCleanupRepository()
        ..trashContents = [
          trashed(1, size: 1300000, days: 2, name: 'Screenshot_88.png'),
          trashed(2, size: 6200000, days: 26, name: 'IMG_2041.jpg'),
          trashed(3, size: 640000000, days: 20, kind: CategoryKind.video),
        ],
    );
    await tester.pumpAndSettle();

    expect(find.text(formatSize(en, 647500000)), findsOneWidget);
    expect(find.textContaining('still taking up space'), findsOneWidget);
    final names = ['IMG_2041.jpg', 'Video', 'Screenshot_88.png'];
    final tops = [for (final n in names) tester.getTopLeft(find.text(n)).dy];
    expect(tops, orderedEquals([...tops]..sort()));
    expect(
      find.text('${formatSize(en, 6200000)} · 27 days left'),
      findsOneWidget,
    );
    expect(
      find.text('${formatSize(en, 1300000)} · 3 days left'),
      findsOneWidget,
    );
  });

  testWidgets(
    'an empty trash says items can be restored, and links to history',
    (tester) async {
      await openTrash(tester);
      await tester.pumpAndSettle();

      expect(find.text('The trash is empty'), findsOneWidget);
      expect(
        find.text('Items you move here can be restored for 30 days.'),
        findsOneWidget,
      );

      await tester.tap(find.widgetWithText(TextButton, 'Cleanup history'));
      await tester.pumpAndSettle();
      expect(find.byType(HistoryScreen), findsOneWidget);
    },
  );

  testWidgets('the history link sits under the total', (tester) async {
    await openTrash(
      tester,
      cleanup: FakeCleanupRepository()..trashContents = [trashed(1)],
    );
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(TextButton, 'Cleanup history'));
    await tester.pumpAndSettle();
    expect(find.byType(HistoryScreen), findsOneWidget);
  });

  testWidgets('a failed read offers Try again, which reads again', (
    tester,
  ) async {
    final cleanup = FakeCleanupRepository()..trashContents = Exception('query');
    await openTrash(tester, cleanup: cleanup);
    await tester.pumpAndSettle();

    expect(find.text(en.trashErrorTitle), findsOneWidget);
    expect(find.text('Nothing has changed.'), findsOneWidget);

    cleanup.trashContents = [trashed(1, name: 'IMG_1.jpg')];
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('IMG_1.jpg'), findsOneWidget);
  });

  testWidgets('reads again each time the tab opens', (tester) async {
    final cleanup = FakeCleanupRepository();
    await openTrash(tester, cleanup: cleanup);
    await tester.pumpAndSettle();
    // Home, built in the same shell, reads the trash on its own.
    final opened = cleanup.trashReads;

    cleanup.trashContents = [trashed(1, name: 'IMG_1.jpg')];
    await tester.tap(inBar('Home'));
    await tester.pumpAndSettle();
    await tester.tap(inBar('Trash'));
    await tester.pumpAndSettle();

    expect(cleanup.trashReads, opened + 1);
    expect(find.text('IMG_1.jpg'), findsOneWidget);
  });

  testWidgets('without photo access: asks for it, with no list or total', (
    tester,
  ) async {
    final permissions = FakePermissions()..mediaState = MediaPermission.denied;
    await openTrash(
      tester,
      permissions: permissions,
      cleanup: FakeCleanupRepository()..trashContents = [trashed(1)],
    );
    await tester.pumpAndSettle();

    expect(find.text('Photo and video access is off'), findsOneWidget);
    expect(find.textContaining('still taking up space'), findsNothing);
    await tester.tap(find.text('Allow access'));
    await tester.pumpAndSettle();
    expect(permissions.mediaRequests, 1);
    expect(find.textContaining('still taking up space'), findsOneWidget);
  });

  testWidgets('limited access shows the banner, also when empty', (
    tester,
  ) async {
    await openTrash(
      tester,
      permissions: FakePermissions()..mediaState = MediaPermission.limited,
    );
    await tester.pumpAndSettle();

    expect(find.text(en.limitedAccessBanner), findsOneWidget);
    expect(find.text('The trash is empty'), findsOneWidget);
  });

  group('selecting', () {
    const picked = 646200000;

    // Listed as IMG_2041.jpg (2), VID_0302.mp4 (3), Screenshot_88.png (1).
    final screenshot = trashed(
      1,
      size: 1300000,
      days: 2,
      name: 'Screenshot_88.png',
    );
    final video = trashed(
      3,
      size: 640000000,
      days: 20,
      kind: CategoryKind.video,
      name: 'VID_0302.mp4',
    );
    FakeCleanupRepository three() => FakeCleanupRepository()
      ..trashContents = [
        screenshot,
        trashed(2, size: 6200000, days: 26, name: 'IMG_2041.jpg'),
        video,
      ];

    int checked(WidgetTester tester) => tester
        .widgetList<Checkbox>(find.byType(Checkbox))
        .where((box) => box.value!)
        .length;

    final restore = find.widgetWithText(FilledButton, 'Restore');
    final delete = find.widgetWithText(
      TextButton,
      'Delete for good · free ${formatSize(en, picked)} now',
    );

    /// Opens the tab and picks the photo and the video.
    Future<void> pickTwo(
      WidgetTester tester,
      FakeCleanupRepository cleanup, {
      FakeScanRepository? scan,
    }) async {
      await openTrash(tester, cleanup: cleanup, scan: scan);
      await tester.pumpAndSettle();
      await tester.tap(find.text('IMG_2041.jpg'));
      await tester.tap(find.text('VID_0302.mp4'));
      await tester.pump();
    }

    testWidgets('no bar until a row is tapped; then the count, the size and '
        'both actions', (tester) async {
      await openTrash(tester, cleanup: three());
      await tester.pumpAndSettle();
      expect(find.byType(WhatIfBar), findsNothing);

      await tester.tap(find.text('IMG_2041.jpg'));
      await tester.tap(find.text('VID_0302.mp4'));
      await tester.pump();

      expect(
        find.text('2 items selected · ${formatSize(en, picked)}'),
        findsOneWidget,
      );
      expect(restore, findsOneWidget);
      expect(delete, findsOneWidget);
      expect(checked(tester), 2);

      await tester.tap(find.text('IMG_2041.jpg'));
      await tester.pump();
      expect(find.textContaining('1 item selected'), findsOneWidget);
    });

    testWidgets('Select all picks every item, and clears once all are picked', (
      tester,
    ) async {
      await openTrash(tester, cleanup: three());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Select all'));
      await tester.pump();
      // The three rows and Select all itself.
      expect(checked(tester), 4);
      expect(find.textContaining('3 items selected'), findsOneWidget);

      await tester.tap(find.text('Select all'));
      await tester.pump();
      expect(checked(tester), 0);
      expect(find.byType(WhatIfBar), findsNothing);
    });

    testWidgets('Restore says how many came back and updates the total', (
      tester,
    ) async {
      final cleanup = three();
      await pickTwo(tester, cleanup);

      await tester.tap(restore);
      await tester.pumpAndSettle();

      expect(cleanup.restoreCalls, [
        [2, 3],
      ]);
      expect(find.text('Restored 2 items'), findsOneWidget);
      expect(find.text(formatSize(en, 1300000)), findsOneWidget);
      expect(find.text('IMG_2041.jpg'), findsNothing);
      expect(find.byType(WhatIfBar), findsNothing);
      expect(find.text('Select all'), findsOneWidget);
    });

    testWidgets('a dismissed dialog keeps the selection and says nothing', (
      tester,
    ) async {
      final cleanup = three()..restoreAnswers.add(null);
      await pickTwo(tester, cleanup);

      await tester.tap(restore);
      await tester.pumpAndSettle();

      expect(find.byType(SnackBar), findsNothing);
      expect(find.textContaining('2 items selected'), findsOneWidget);
      expect(checked(tester), 2);
    });

    testWidgets('Delete for good says how much it freed', (tester) async {
      final cleanup = three()
        ..answers.add(
          CleanupOutcome(doneIds: [2, 3], failedIds: [], doneBytes: picked),
        );
      await pickTwo(tester, cleanup);

      await tester.tap(delete);
      await tester.pumpAndSettle();

      expect(cleanup.actions, [CleanupAction.deletePermanently]);
      expect(cleanup.calls, [
        [2, 3],
      ]);
      expect(
        find.text(
          'Deleted 2 items permanently · freed ${formatSize(en, picked)}',
        ),
        findsOneWidget,
      );
      expect(find.byType(WhatIfBar), findsNothing);
    });

    testWidgets('items the system left stay selected, and the message counts '
        'them', (tester) async {
      final cleanup = three()
        ..restoreAnswers.add(
          CleanupOutcome(doneIds: [2], failedIds: [3], doneBytes: 6200000),
        );
      await pickTwo(tester, cleanup);

      await tester.tap(restore);
      await tester.pumpAndSettle();

      expect(
        find.text('Restored 1 item, 1 still in the trash'),
        findsOneWidget,
      );
      expect(find.textContaining('1 item selected'), findsOneWidget);
    });

    testWidgets('a delete that leaves some says how many are left', (
      tester,
    ) async {
      final cleanup = three()
        ..answers.add(
          CleanupOutcome(doneIds: [2], failedIds: [3], doneBytes: 6200000),
        );
      await pickTwo(tester, cleanup);

      await tester.tap(delete);
      await tester.pumpAndSettle();

      expect(find.text('Deleted 1 item, 1 left'), findsOneWidget);
    });

    testWidgets('a failed delete does not claim that nothing was deleted', (
      tester,
    ) async {
      final cleanup = three()..answers.add(Exception('bridge'));
      await pickTwo(tester, cleanup);

      await tester.tap(delete);
      await tester.pumpAndSettle();

      expect(
        find.text("Couldn't delete. The list has been read again."),
        findsOneWidget,
      );
      expect(find.textContaining('2 items selected'), findsOneWidget);
    });

    testWidgets('a failed restore says the items are still in the trash', (
      tester,
    ) async {
      final cleanup = three()..restoreAnswers.add(Exception('bridge'));
      await pickTwo(tester, cleanup);

      await tester.tap(restore);
      await tester.pumpAndSettle();

      expect(
        find.text("Couldn't restore. The items are still in the trash."),
        findsOneWidget,
      );
    });

    testWidgets('rows and actions are locked while the dialog is open', (
      tester,
    ) async {
      final dialog = Completer<CleanupOutcome?>();
      final cleanup = three()..restoreAnswers.add(dialog.future);
      await pickTwo(tester, cleanup);

      await tester.tap(restore);
      await tester.pump();
      await tester.tap(find.text('Screenshot_88.png'));
      await tester.tap(find.text('Select all'));
      await tester.tap(delete);
      await tester.pump();

      expect(find.textContaining('2 items selected'), findsOneWidget);
      expect(cleanup.calls, isEmpty);

      dialog.complete(null);
      await tester.pumpAndSettle();
    });

    for (final (name, tap) in [('restore', restore), ('delete', delete)]) {
      testWidgets('after a $name Home reads the scan result again', (
        tester,
      ) async {
        final scan = FakeScanRepository();
        final cleanup = three();
        await pickTwo(tester, cleanup, scan: scan);
        scan.stored = sampleResult();

        await tester.tap(tap);
        await tester.pumpAndSettle();
        await tester.tap(inBar('Home'));
        await tester.pumpAndSettle();

        expect(find.text('Not scanned yet'), findsNothing);
      });
    }

    testWidgets('very large text: the bar shrinks to a button and a sheet, '
        'which closes when an action starts', (tester) async {
      final cleanup = three()..restoreAnswers.add(null);
      await openTrash(
        tester,
        cleanup: cleanup,
        textScale: 2,
        size: const Size(360, 640),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('IMG_2041.jpg'), 200);
      await tester.pump();
      await tester.tap(find.text('IMG_2041.jpg'));
      await tester.pumpAndSettle();

      final open = find.widgetWithText(FilledButton, 'Delete or restore');
      expect(open, findsOneWidget);
      expect(restore, findsNothing);

      await tester.tap(open);
      await tester.pumpAndSettle();
      expect(find.text('Close'), findsOneWidget);

      await tester.tap(restore);
      await tester.pumpAndSettle();
      expect(cleanup.restoreCalls, [
        [2],
      ]);
      expect(find.text('Close'), findsNothing);
      expect(open, findsOneWidget);
    });

    testWidgets('Arabic at 200% text with a selection: no exception', (
      tester,
    ) async {
      await openTrash(
        tester,
        locale: const Locale('ar'),
        textScale: 2,
        size: const Size(360, 640),
        cleanup: three(),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('IMG_2041.jpg'), 200);
      await tester.pump();
      await tester.tap(find.text('IMG_2041.jpg'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(WhatIfBar), findsOneWidget);
    });
  });

  testWidgets('Arabic at 200% text: right to left, no exception', (
    tester,
  ) async {
    await openTrash(
      tester,
      locale: const Locale('ar'),
      textScale: 2,
      size: const Size(360, 640),
      permissions: FakePermissions()..mediaState = MediaPermission.limited,
      cleanup: FakeCleanupRepository()
        ..trashContents = [
          trashed(1, days: 5, name: 'IMG_2041.jpg'),
          trashed(2, days: 20, kind: CategoryKind.video),
        ],
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('IMG_2041.jpg'), 200);

    expect(tester.takeException(), isNull);
    expect(
      Directionality.of(tester.element(find.text('IMG_2041.jpg'))),
      TextDirection.rtl,
    );
  });

  testWidgets('audio in the trash shows the audio icon and its name', (
    tester,
  ) async {
    await openTrash(
      tester,
      cleanup: FakeCleanupRepository()
        ..trashContents = [
          trashed(4, days: 10, kind: CategoryKind.audio, name: 'Memo.m4a'),
          trashed(5, days: 9, kind: CategoryKind.audio),
        ],
    );
    await tester.pumpAndSettle();

    expect(find.text('Memo.m4a'), findsOneWidget);
    expect(find.text(en.categoryItemAudio), findsOneWidget);
    expect(find.byIcon(Icons.audiotrack), findsNWidgets(2));
  });
}
