import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/logic/cleanup_view_model.dart';
import 'package:keepsift/logic/format_size.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/category_row.dart';
import 'package:keepsift/ui/category_screen.dart';
import 'package:keepsift/ui/compare_screen.dart';
import 'package:keepsift/ui/limited_access_banner.dart';
import 'package:keepsift/ui/skeleton.dart';
import 'package:keepsift/ui/what_if_bar.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_cleanup.dart';
import 'support/fake_media.dart';
import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/lifecycle.dart';

final en = lookupAppLocalizations(const Locale('en'));

/// Largest first: id 1 is the biggest, [n] ids in all.
List<CategoryItem> items(int n, {int top = 3000000000}) => [
  for (var i = 1; i <= n; i++)
    sampleCategoryItem(i, size: top - i * 1000, name: 'File_$i.mp4'),
];

Future<void> openCategory(
  WidgetTester tester, {
  required CategoryKind kind,
  FakeMediaRepository? media,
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
  final l10n = lookupAppLocalizations(locale);
  await tester.pumpWidget(
    KeepSiftApp(
      storage: FakeStorage(),
      scan: FakeScanRepository(),
      media: media ?? FakeMediaRepository(),
      permissions: permissions ?? FakePermissions(),
      cleanup: cleanup ?? FakeCleanupRepository(),
    ),
  );
  await tester.pump();
  final label = kind == CategoryKind.video
      ? l10n.categoryVideos
      : l10n.categoryImages;
  final row = find.descendant(
    of: find.byType(CategoryRow),
    matching: find.text(label),
  );
  await tester.ensureVisible(row);
  await tester.pump();
  await tester.tap(row);
  await tester.pump();
}

FakeMediaRepository videos(List<CategoryItem> list) =>
    FakeMediaRepository()..categories[CategoryKind.video] = list;

Finder file(String name) => find.text('\u{2066}$name\u{2069}');

Finder checkboxOf(String name) => find.byWidgetPredicate(
  (w) => w is Checkbox && w.semanticLabel == 'Select $name',
);

void main() {
  testWidgets('grey blocks while the first read is slow', (tester) async {
    final gate = Completer<void>();
    final media = videos(items(2))..pageGate = gate.future;
    await openCategory(tester, kind: CategoryKind.video, media: media);

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.byType(Skeleton), findsOneWidget);
    expect(find.text('Videos'), findsOneWidget);

    gate.complete();
    await tester.pumpAndSettle();
    expect(find.byType(Skeleton), findsNothing);
    expect(file('File_1.mp4'), findsOneWidget);
  });

  testWidgets('title with the total, largest first, nothing selected', (
    tester,
  ) async {
    final list = [
      sampleCategoryItem(7, size: 540000000, name: 'Screen.mp4'),
      sampleCategoryItem(5, size: 2400000000, name: 'VID_0812.mp4'),
      sampleCategoryItem(6, size: 1900000000, name: 'VID_0630.mp4'),
    ];
    await openCategory(tester, kind: CategoryKind.video, media: videos(list));
    await tester.pumpAndSettle();

    expect(find.text('Videos · ${formatSize(en, 4840000000)}'), findsOneWidget);
    expect(find.text('Sorted by size, largest first.'), findsOneWidget);
    final tops = [
      for (final n in ['VID_0812.mp4', 'VID_0630.mp4', 'Screen.mp4'])
        tester.getTopLeft(file(n)).dy,
    ];
    expect(tops, orderedEquals([...tops]..sort()));
    final date = DateFormat.yMd('en')
        .format(DateTime.fromMillisecondsSinceEpoch(list[1].media.dateMillis));
    expect(find.text('${formatSize(en, 1900000000)} · $date'), findsOneWidget);
    expect(find.byType(WhatIfBar), findsNothing);
    final boxes = tester.widgetList<Checkbox>(find.byType(Checkbox));
    expect(boxes.where((b) => b.value == true), isEmpty);
  });

  testWidgets('picking shows the bar with the count and the bytes', (
    tester,
  ) async {
    await openCategory(
      tester,
      kind: CategoryKind.video,
      media: videos(items(3, top: 1000000)),
    );
    await tester.pumpAndSettle();

    await tester.tap(checkboxOf('File_1.mp4'));
    await tester.tap(checkboxOf('File_2.mp4'));
    await tester.pumpAndSettle();

    final bar = tester.widget<WhatIfBar>(find.byType(WhatIfBar));
    expect(bar.count, 2);
    expect(bar.bytes, (1000000 - 1000) + (1000000 - 2000));
    expect(find.byType(CompareScreen), findsNothing);

    await tester.tap(checkboxOf('File_1.mp4'));
    await tester.tap(checkboxOf('File_2.mp4'));
    await tester.pumpAndSettle();
    expect(find.byType(WhatIfBar), findsNothing);
  });

  testWidgets('a video row opens the system player', (tester) async {
    final media = videos(items(2));
    await openCategory(tester, kind: CategoryKind.video, media: media);
    await tester.pumpAndSettle();

    await tester.tap(file('File_2.mp4'));
    await tester.pumpAndSettle();

    expect(media.opened, [(id: 2, video: true)]);
    expect(find.text(en.categoryOpenFailed), findsNothing);
  });

  testWidgets('no player for the video says so', (tester) async {
    final media = videos(items(1))..canOpen = false;
    await openCategory(tester, kind: CategoryKind.video, media: media);
    await tester.pumpAndSettle();

    await tester.tap(file('File_1.mp4'));
    await tester.pumpAndSettle();

    expect(find.text(en.categoryOpenFailed), findsOneWidget);
  });

  testWidgets('a photo row opens S06 with that photo', (tester) async {
    final media = FakeMediaRepository()
      ..categories[CategoryKind.image] = [
        sampleCategoryItem(4, size: 6200000, name: 'IMG_2041.jpg'),
      ];
    await openCategory(tester, kind: CategoryKind.image, media: media);
    await tester.pumpAndSettle();
    expect(find.text('Photos · ${formatSize(en, 6200000)}'), findsOneWidget);

    await tester.tap(file('IMG_2041.jpg'));
    await tester.pumpAndSettle();

    final screen = tester.widget<CompareScreen>(find.byType(CompareScreen));
    expect([for (final i in screen.items) i.id], [4]);
    expect(media.opened, isEmpty);
  });

  testWidgets('empty photos and empty videos', (tester) async {
    await openCategory(tester, kind: CategoryKind.video);
    await tester.pumpAndSettle();
    expect(find.text(en.categoryEmptyVideosTitle), findsOneWidget);
    expect(find.text(en.categoryEmptyVideosBody), findsOneWidget);
    expect(find.text('Videos'), findsOneWidget);
    expect(find.byType(WhatIfBar), findsNothing);
  });

  testWidgets('empty photos', (tester) async {
    await openCategory(tester, kind: CategoryKind.image);
    await tester.pumpAndSettle();
    expect(find.text(en.categoryEmptyPhotosTitle), findsOneWidget);
  });

  testWidgets('a failed first read shows the error and retries', (
    tester,
  ) async {
    final media = videos(items(2))..pageError = StateError('bridge');
    await openCategory(tester, kind: CategoryKind.video, media: media);
    await tester.pumpAndSettle();
    expect(find.text(en.categoryErrorTitle), findsOneWidget);

    media.pageError = null;
    await tester.tap(find.text(en.retryButton));
    await tester.pumpAndSettle();

    expect(find.text(en.categoryErrorTitle), findsNothing);
    expect(file('File_1.mp4'), findsOneWidget);
  });

  testWidgets('limited access shows the banner above the list', (tester) async {
    final permissions = FakePermissions()..mediaState = MediaPermission.limited;
    await openCategory(
      tester,
      kind: CategoryKind.video,
      media: videos(items(2)),
      permissions: permissions,
    );
    await tester.pumpAndSettle();

    expect(find.byType(LimitedAccessBanner), findsOneWidget);
    expect(find.text(en.limitedAccessBanner), findsOneWidget);
    expect(file('File_1.mp4'), findsOneWidget);
  });

  testWidgets('access taken away shows the allow-access state', (tester) async {
    final permissions = FakePermissions();
    await openCategory(
      tester,
      kind: CategoryKind.video,
      media: videos(items(2)),
      permissions: permissions,
    );
    await tester.pumpAndSettle();
    expect(file('File_1.mp4'), findsOneWidget);

    permissions.mediaState = MediaPermission.denied;
    leaveAndResume(tester);
    await tester.pumpAndSettle();

    expect(find.text(en.trashNoAccessTitle), findsOneWidget);
    expect(find.text(en.categoryNoAccessBody), findsOneWidget);
    expect(file('File_1.mp4'), findsNothing);

    await tester.tap(find.text(en.homeNoAccessButton));
    await tester.pumpAndSettle();
    expect(permissions.mediaRequests, 1);
  });

  testWidgets('scrolling to the end loads the next page', (tester) async {
    final media = videos(items(150));
    await openCategory(tester, kind: CategoryKind.video, media: media);
    await tester.pumpAndSettle();
    expect(media.pageCalls, hasLength(1));
    expect(file('File_150.mp4'), findsNothing);

    await tester.fling(find.byType(ListView), const Offset(0, -20000), 8000);
    await tester.pumpAndSettle();
    await tester.fling(find.byType(ListView), const Offset(0, -20000), 8000);
    await tester.pumpAndSettle();

    expect(media.pageCalls, hasLength(2));
    expect(media.pageCalls.last.after?.media.id, 100);
    expect(file('File_150.mp4'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('a page that fails says so and retries', (tester) async {
    final media = videos(items(150))
      ..pageError = StateError('bridge')
      ..pageErrorAfterFirst = true;
    await openCategory(tester, kind: CategoryKind.video, media: media);
    await tester.pumpAndSettle();
    await tester.fling(find.byType(ListView), const Offset(0, -20000), 8000);
    await tester.pumpAndSettle();

    expect(find.text(en.categoryMoreFailed), findsOneWidget);
    expect(file('File_100.mp4'), findsOneWidget);

    media.pageError = null;
    await tester.tap(find.text(en.retryButton));
    await tester.pumpAndSettle();
    await tester.fling(find.byType(ListView), const Offset(0, -20000), 8000);
    await tester.pumpAndSettle();

    expect(find.text(en.categoryMoreFailed), findsNothing);
    expect(file('File_150.mp4'), findsOneWidget);
  });

  testWidgets('moving the selection to the trash opens S09', (tester) async {
    final cleanup = FakeCleanupRepository();
    await openCategory(
      tester,
      kind: CategoryKind.video,
      media: videos(items(3)),
      cleanup: cleanup,
    );
    await tester.pumpAndSettle();
    await tester.tap(checkboxOf('File_1.mp4'));
    await tester.tap(checkboxOf('File_3.mp4'));
    await tester.pumpAndSettle();

    await tester.tap(find.text(en.whatIfTrashButton));
    await tester.pumpAndSettle();

    expect(cleanup.calls, [
      [1, 3],
    ]);
    expect(cleanup.actions, [CleanupAction.trash]);
    expect(find.byType(CategoryScreen), findsNothing);
    expect(find.text('Done'), findsOneWidget);
  });

  testWidgets('Undo on S09 reads the category again', (tester) async {
    final cleanup = FakeCleanupRepository();
    final media = videos(items(3));
    await openCategory(
      tester,
      kind: CategoryKind.video,
      media: media,
      cleanup: cleanup,
    );
    await tester.pumpAndSettle();
    await tester.tap(checkboxOf('File_1.mp4'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(en.whatIfTrashButton));
    await tester.pumpAndSettle();
    final reads = media.pageCalls.length;

    await tester.tap(find.widgetWithText(OutlinedButton, 'Undo'));
    await tester.pumpAndSettle();

    expect(cleanup.restoreCalls, [
      [1],
    ]);
    expect(media.pageCalls.length, reads + 1);
  });

  testWidgets('a dismissed dialog keeps the list and the selection', (
    tester,
  ) async {
    final cleanup = FakeCleanupRepository()..answers.add(null);
    await openCategory(
      tester,
      kind: CategoryKind.video,
      media: videos(items(2)),
      cleanup: cleanup,
    );
    await tester.pumpAndSettle();
    await tester.tap(checkboxOf('File_1.mp4'));
    await tester.pumpAndSettle();

    await tester.tap(find.text(en.whatIfTrashButton));
    await tester.pumpAndSettle();

    expect(find.byType(CategoryScreen), findsOneWidget);
    expect(tester.widget<WhatIfBar>(find.byType(WhatIfBar)).count, 1);
  });

  for (final scale in [1.0, 2.0]) {
    testWidgets('Arabic, text at $scale, lays out without overflow', (
      tester,
    ) async {
      final list = [
        sampleCategoryItem(
          1,
          size: 2400000000,
          name: 'A very long file name for a video taken on holiday.mp4',
        ),
        sampleCategoryItem(2, size: 1000, name: 'b.mp4'),
      ];
      await openCategory(
        tester,
        kind: CategoryKind.video,
        media: videos(list),
        locale: const Locale('ar'),
        textScale: scale,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byType(Checkbox).first);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(WhatIfBar), findsOneWidget);
      final box = tester.getRect(find.byType(Checkbox).first);
      expect(
        box.left,
        lessThan(200),
        reason: 'the box sits at the end, left in RTL',
      );
    });
  }
}
