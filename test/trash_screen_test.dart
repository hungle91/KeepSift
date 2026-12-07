import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/logic/format_size.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/history_screen.dart';
import 'package:keepsift/ui/skeleton.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_cleanup.dart';
import 'support/fake_media.dart';
import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';

const _day = Duration.millisecondsPerDay;

/// Expires an hour short of [days] + 1 days from now, so it reads as [days] + 1 left.
TrashItem trashed(
  int id, {
  int size = 1000000,
  int? days,
  bool video = false,
  String? name,
}) => TrashItem(
  id: id,
  isVideo: video,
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
      storage: FakeStorage(),
      scan: FakeScanRepository(),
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
          trashed(3, size: 640000000, days: 20, video: true),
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
    expect(cleanup.trashReads, 1);

    cleanup.trashContents = [trashed(1, name: 'IMG_1.jpg')];
    await tester.tap(inBar('Home'));
    await tester.pumpAndSettle();
    await tester.tap(inBar('Trash'));
    await tester.pumpAndSettle();

    expect(cleanup.trashReads, 2);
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
          trashed(2, days: 20, video: true),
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
}
