import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/settings_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/compare_screen.dart';
import 'package:keepsift/ui/dup_group_card.dart';
import 'package:keepsift/ui/group_screen.dart';
import 'package:keepsift/ui/media_thumb.dart';
import 'package:keepsift/ui/results_screen.dart';
import 'package:keepsift/ui/skeleton.dart';
import 'package:keepsift/ui/suggestion_card.dart';
import 'package:keepsift/ui/what_if_bar.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_cleanup.dart';
import 'support/fake_consent_client.dart';
import 'support/fake_media.dart';
import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/fake_compress.dart';

DupGroup dup(
  int id,
  GroupType type,
  List<int> members,
  int reclaimable, {
  String code = 'earliest',
  Map<String, String>? params,
}) => DupGroup(
  groupId: id,
  type: type,
  memberIds: members,
  keepId: members.first,
  reasonCode: code,
  reasonParams: params ?? {'count': '${members.length}', 'size': '3000000'},
  bytesReclaimable: reclaimable,
);

/// 210 MB exact group of five, 96 MB burst of three, 84 MB exact pair.
ScanResult threeGroups({int skipped = 4}) => ScanResult(
  groups: [
    dup(1, GroupType.exact, [1, 2, 3, 4, 5], 210000000),
    dup(
      2,
      GroupType.burst,
      [6, 7, 8],
      96000000,
      code: 'sharpest',
      params: {'count': '3', 'seconds': '2', 'size': '3000000'},
    ),
    dup(3, GroupType.exact, [9, 10], 84000000),
  ],
  bytesReclaimable: 390000000,
  scannedCount: 3856,
  skippedCount: skipped,
);

FakeMediaRepository mediaFor(int count) {
  final media = FakeMediaRepository();
  for (var id = 1; id <= count; id++) {
    media.known[id] = sampleItem(id, size: 1000000);
  }
  return media;
}

Future<void> openResults(
  WidgetTester tester, {
  Object? stored,
  FakeMediaRepository? media,
  FakePermissions? permissions,
  FakeCleanupRepository? cleanup,
  FakeStorage? storage,
  FakeConsentClient? consent,
  Locale locale = const Locale('en'),
  double textScale = 1,
  Size size = const Size(400, 2400),
}) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SettingsRepository? settings;
  if (consent != null) {
    SharedPreferences.setMockInitialValues({'onboarding_seen': true});
    settings = SettingsRepository(await SharedPreferences.getInstance());
  }
  await tester.pumpWidget(
    KeepSiftApp(
      compress: FakeCompressRepository(),
      settings: settings,
      consent: consent,
      storage: storage ?? FakeStorage(),
      scan: FakeScanRepository(stored: stored ?? threeGroups()),
      media: media ?? mediaFor(10),
      permissions: permissions ?? FakePermissions(),
      cleanup: cleanup ?? FakeCleanupRepository(),
    ),
  );
  await tester.pump();
  await tester.scrollUntilVisible(find.byType(SuggestionCard), 300);
  // Bring it clear of the Scan button, as the Tools card below it makes the list longer.
  await tester.ensureVisible(find.byType(SuggestionCard).first);
  await tester.drag(find.byType(CustomScrollView), const Offset(0, -100));
  await tester.pump();
  await tester.tap(find.byType(SuggestionCard).first);
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump(const Duration(milliseconds: 500));
}

final card = find.byType(DupGroupCard);
Finder chip(String label) => find.widgetWithText(FilterChip, label);

void main() {
  testWidgets('the ad slot sits after the second group, once ads are on', (
    tester,
  ) async {
    final consent = FakeConsentClient();
    await openResults(tester, consent: consent);
    await tester.pump();
    consent.banners.single.loaded();
    await tester.pump();

    final label = find.text('Ad');
    expect(label, findsOneWidget);
    final y = tester.getTopLeft(label).dy;
    expect(y, greaterThan(tester.getBottomLeft(card.at(1)).dy));
    expect(y, lessThan(tester.getTopLeft(card.at(2)).dy));
  });

  testWidgets('one group: no ad slot', (tester) async {
    final consent = FakeConsentClient();
    await openResults(
      tester,
      consent: consent,
      stored: ScanResult(
        groups: [
          dup(1, GroupType.exact, [1, 2], 84000000),
        ],
        bytesReclaimable: 84000000,
        scannedCount: 10,
        skippedCount: 0,
      ),
    );
    await tester.pump();

    expect(find.text('Ad'), findsNothing);
    expect(consent.banners, isEmpty);
  });

  testWidgets(
    'success: figure, summary, chips, cards by size, exact selected',
    (tester) async {
      await openResults(tester);

      expect(find.text('Scan results'), findsOneWidget);
      expect(find.textContaining(RegExp(r'^390.MB$')), findsOneWidget);
      expect(
        find.text('can be freed from 3 groups · 4 unreadable items skipped'),
        findsOneWidget,
      );
      expect(chip('All'), findsOneWidget);
      expect(chip('100% identical'), findsOneWidget);
      expect(chip('Burst'), findsOneWidget);
      expect(card, findsNWidgets(3));
      expect(tester.widget<FilterChip>(chip('All')).selected, isTrue);
      final titles = [
        for (final t in tester.widgetList<Text>(
          find.descendant(of: card, matching: find.byType(Text)),
        ))
          if (t.data?.contains('frees') ?? false) t.data,
      ];
      expect(titles, hasLength(3));
      expect(titles[0], contains('100% identical'));
      expect(titles[1], contains('Burst'));
      expect(titles[2], contains('100% identical'));
    },
  );

  testWidgets('reason lines come from the reason code', (tester) async {
    await openResults(tester);

    expect(
      find.text(
        'Identical down to the byte. The kept photo is the oldest copy.',
      ),
      findsNWidgets(2),
    );
    expect(
      find.textContaining('3 photos taken within 2 seconds.'),
      findsOneWidget,
    );
  });

  testWidgets('a group shows three tiles, or two and +N past three', (
    tester,
  ) async {
    await openResults(tester);

    final first = find.descendant(
      of: card.at(0),
      matching: find.byType(MediaThumb),
    );
    expect(first, findsNWidgets(2));
    expect(
      find.descendant(of: card.at(0), matching: find.text('+3')),
      findsOne,
    );
    expect(
      find.descendant(of: card.at(1), matching: find.byType(MediaThumb)),
      findsNWidgets(3),
    );
    expect(
      find.descendant(of: card.at(2), matching: find.byType(MoreThumb)),
      findsNothing,
    );
  });

  testWidgets('exact groups start selected but the kept photo; bar shows it', (
    tester,
  ) async {
    await openResults(tester);

    final boxes = tester
        .widgetList<Checkbox>(find.byType(Checkbox))
        .map((c) => c.value)
        .toList();
    expect(boxes, [true, false, true]);
    expect(find.byType(WhatIfBar), findsOneWidget);
    // 4 + 1 photos of 1 MB.
    expect(find.text('5 items selected · 5 MB'), findsNothing);
    expect(find.textContaining('5 items selected'), findsOneWidget);
    expect(
      find.descendant(
        of: card.at(0),
        matching: find.bySemanticsLabel('Photo 1, kept, not selected'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: card.at(0),
        matching: find.bySemanticsLabel('Photo 2, selected'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('the bar sits at the bottom edge of the screen', (tester) async {
    await openResults(tester);

    expect(tester.getBottomLeft(find.byType(WhatIfBar)).dy, 2400);
  });

  testWidgets('the bar has both actions, both on', (tester) async {
    await openResults(tester);

    final trash = find.widgetWithText(
      FilledButton,
      'Move to trash · undo within 30 days',
    );
    expect(trash, findsOneWidget);
    expect(tester.widget<FilledButton>(trash).onPressed, isNotNull);
    expect(
      tester
          .widget<TextButton>(
            find.ancestor(
              of: find.textContaining('Delete for good'),
              matching: find.byType(TextButton),
            ),
          )
          .onPressed,
      isNotNull,
    );
    expect(find.textContaining('Delete for good'), findsOneWidget);
    expect(find.textContaining('still takes up space'), findsOneWidget);
  });

  testWidgets('clearing the group boxes hides the bar', (tester) async {
    await openResults(tester);

    await tester.tap(find.byType(Checkbox).at(0));
    await tester.pump();
    await tester.tap(find.byType(Checkbox).at(2));
    await tester.pump();

    expect(find.byType(WhatIfBar), findsNothing);
  });

  testWidgets('a filter keeps the selection, hidden groups counted', (
    tester,
  ) async {
    await openResults(tester);

    await tester.tap(chip('Burst'));
    await tester.pump();

    expect(card, findsOneWidget);
    expect(find.textContaining('5 items selected'), findsOneWidget);
    expect(tester.widget<FilterChip>(chip('Burst')).selected, isTrue);

    await tester.tap(chip('100% identical'));
    await tester.pump();
    expect(card, findsNWidgets(2));
  });

  testWidgets('an empty filter says so and Show all brings the groups back', (
    tester,
  ) async {
    final onlyExact = ScanResult(
      groups: [
        dup(1, GroupType.exact, [1, 2], 1000000),
      ],
      bytesReclaimable: 1000000,
      scannedCount: 10,
      skippedCount: 0,
    );
    await openResults(tester, stored: onlyExact);

    await tester.tap(chip('Burst'));
    await tester.pump();

    expect(find.text('No burst groups left'), findsOneWidget);
    expect(find.text('The other groups are still there.'), findsOneWidget);
    expect(card, findsNothing);
    expect(chip('Burst'), findsOneWidget);
    expect(find.textContaining('can be freed'), findsNothing);

    await tester.tap(find.widgetWithText(OutlinedButton, 'Show all'));
    await tester.pump();
    expect(card, findsOneWidget);
  });

  testWidgets('no skipped items: the summary leaves them out', (tester) async {
    await openResults(tester, stored: threeGroups(skipped: 0));

    expect(find.text('can be freed from 3 groups'), findsOneWidget);
  });

  testWidgets('a scan with no groups ends on the empty state', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final scan = FakeScanRepository();
    await tester.pumpWidget(
      KeepSiftApp(
        compress: FakeCompressRepository(),
        storage: FakeStorage(),
        scan: scan,
        media: FakeMediaRepository(),
        permissions: FakePermissions(),
      ),
    );
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Scan'));
    await tester.pump(const Duration(milliseconds: 500));
    scan.emit(
      ScanResult(
        groups: [],
        bytesReclaimable: 0,
        scannedCount: 3856,
        skippedCount: 4,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No duplicate photos found'), findsOneWidget);
    expect(
      find.text('Looked at 3856 photos · 4 unreadable items skipped'),
      findsOneWidget,
    );
    expect(chip('All'), findsNothing);

    await tester.tap(find.widgetWithText(OutlinedButton, 'Back to Home'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(FilledButton, 'Scan'), findsOneWidget);
  });

  testWidgets('tapping a card opens S05, a photo opens S06', (tester) async {
    await openResults(tester);

    await tester.tap(
      find.descendant(of: card.at(1), matching: find.byType(MediaThumb)).at(1),
    );
    await tester.pumpAndSettle();
    expect(find.byType(CompareScreen), findsOneWidget);
    final compare = tester.widget<CompareScreen>(find.byType(CompareScreen));
    expect([for (final i in compare.items) i.id], [6, 7, 8]);
    expect(compare.initial, 1);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('+3'));
    await tester.pumpAndSettle();
    expect(find.byType(GroupScreen), findsOneWidget);
    expect(tester.widget<GroupScreen>(find.byType(GroupScreen)).groupId, 1);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(of: card.at(2), matching: find.byType(Text)).first,
    );
    await tester.pumpAndSettle();
    expect(tester.widget<GroupScreen>(find.byType(GroupScreen)).groupId, 3);
  });

  testWidgets('loading shows grey blocks after a second', (tester) async {
    final media = mediaFor(10)..itemsGate = Completer<void>().future;
    await openResults(tester, media: media);

    expect(find.byType(Skeleton), findsOneWidget);
    expect(find.byType(DupGroupCard), findsNothing);
    await tester.pump(const Duration(seconds: 2));
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
  });

  testWidgets('a failed read: Scan stopped, nothing deleted, Scan again', (
    tester,
  ) async {
    final media = mediaFor(10)..itemsError = PlatformException(code: 'x');
    await openResults(tester, media: media);

    expect(find.text('Scan stopped'), findsOneWidget);
    expect(
      find.text('Could not read the scan result. Nothing was deleted.'),
      findsOneWidget,
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Scan again'));
    // The old route leaves first, then the new one enters.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Scanning'), findsOneWidget);
  });

  testWidgets('limited access: the banner sits above the figure', (
    tester,
  ) async {
    await openResults(
      tester,
      permissions: FakePermissions()..mediaState = MediaPermission.limited,
    );

    final banner = tester.getTopLeft(find.text('Allow all')).dy;
    final figure = tester
        .getTopLeft(find.textContaining(RegExp(r'^390.MB$')))
        .dy;
    expect(banner, lessThan(figure));
  });

  testWidgets('very large text: the bar shrinks to a button and a sheet', (
    tester,
  ) async {
    await openResults(tester, textScale: 2, size: const Size(360, 640));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(FilledButton, 'Clean up 5 items'), findsOne);
    expect(
      find.widgetWithText(FilledButton, 'Move to trash · undo within 30 days'),
      findsNothing,
    );

    await tester.tap(find.widgetWithText(FilledButton, 'Clean up 5 items'));
    await tester.pumpAndSettle();
    expect(find.text('Close'), findsOneWidget);
    expect(
      find.widgetWithText(FilledButton, 'Move to trash · undo within 30 days'),
      findsOneWidget,
    );
  });

  testWidgets('Arabic is right-to-left at 200% text without overflow', (
    tester,
  ) async {
    await openResults(
      tester,
      locale: const Locale('ar'),
      textScale: 2,
      size: const Size(360, 640),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      card,
      200,
      scrollable: find
          .descendant(
            of: find.byType(ResultsScreen),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(tester.takeException(), isNull);
    expect(card, findsWidgets);
    // The kept photo comes first, at the right edge.
    expect(
      tester.getCenter(find.byType(MediaThumb).first).dx,
      greaterThan(tester.getCenter(card.first).dx),
    );
  });
}
