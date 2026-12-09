import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/logic/format_size.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/history_screen.dart';
import 'package:keepsift/ui/skeleton.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_cleanup.dart';
import 'support/fake_history.dart';
import 'support/fake_media.dart';
import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/fake_compress.dart';

final en = lookupAppLocalizations(const Locale('en'));
final _ts = DateTime(2026, 11, 12, 9).millisecondsSinceEpoch;

CleanupEntry entry(CleanupKind kind, int count, int bytes) =>
    CleanupEntry(tsMillis: _ts, kind: kind, count: count, bytes: bytes);

Future<void> openHistory(
  WidgetTester tester,
  FakeHistoryRepository history, {
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  tester.view.physicalSize = const Size(400, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    KeepSiftApp(
      compress: FakeCompressRepository(),
      storage: FakeStorage(),
      scan: FakeScanRepository(),
      media: FakeMediaRepository(),
      permissions: FakePermissions(),
      cleanup: FakeCleanupRepository(),
      history: history,
    ),
  );
  await tester.pump();
  await tester.tap(find.byIcon(Icons.delete));
  await tester.pump();
  Navigator.of(tester.element(find.byType(Scaffold).first))
      .push(HistoryScreen.page());
  await tester.pump();
  await tester.pump();
}

void main() {
  testWidgets('grey blocks while the first read is slow', (tester) async {
    final read = Completer<CleanupHistory>();
    await openHistory(
      tester,
      FakeHistoryRepository()..answers.add(read.future),
    );

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.byType(Skeleton), findsOneWidget);

    read.complete(
      CleanupHistory(
        freedBytes: 0,
        entries: [entry(CleanupKind.restore, 1, 100)],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(Skeleton), findsNothing);
  });

  testWidgets('the total, then the entries as read, each in its words', (
    tester,
  ) async {
    await openHistory(
      tester,
      FakeHistoryRepository()
        ..answers.add(
          CleanupHistory(
            freedBytes: 3440000000,
            entries: [
              entry(CleanupKind.deletePermanently, 24, 640000000),
              entry(CleanupKind.trash, 7, 310000000),
              entry(CleanupKind.restore, 1, 4100000),
            ],
          ),
        ),
    );
    await tester.pumpAndSettle();

    final date = DateFormat.yMd('en').format(DateTime(2026, 11, 12));
    expect(find.text(formatSize(en, 3440000000)), findsOneWidget);
    expect(find.text(en.historyFreedNote), findsOneWidget);
    expect(find.text(en.cleanupDeletedTitle(24)), findsOneWidget);
    expect(
      find.text(en.historyDetailsFreed(date, formatSize(en, 640000000))),
      findsOneWidget,
    );
    expect(find.text(en.cleanupTrashedTitle(7)), findsOneWidget);
    expect(
      find.text(en.historyDetails(date, formatSize(en, 310000000))),
      findsOneWidget,
    );
    expect(find.text(en.cleanupRestored(1)), findsOneWidget);
    final tops = [
      for (final n in [
        en.cleanupDeletedTitle(24),
        en.cleanupTrashedTitle(7),
        en.cleanupRestored(1),
      ])
        tester.getTopLeft(find.text(n)).dy,
    ];
    expect(tops, orderedEquals([...tops]..sort()));
  });

  testWidgets('nothing freed yet still shows the total and its note', (
    tester,
  ) async {
    await openHistory(
      tester,
      FakeHistoryRepository()
        ..answers.add(
          CleanupHistory(
            freedBytes: 0,
            entries: [entry(CleanupKind.trash, 2, 500)],
          ),
        ),
    );
    await tester.pumpAndSettle();

    expect(find.text(formatSize(en, 0)), findsOneWidget);
    expect(find.text(en.historyFreedNote), findsOneWidget);
  });

  testWidgets('an empty log says so and has no total', (tester) async {
    await openHistory(
      tester,
      FakeHistoryRepository()
        ..answers.add(CleanupHistory(freedBytes: 0, entries: [])),
    );
    await tester.pumpAndSettle();

    expect(find.text(en.historyEmptyTitle), findsOneWidget);
    expect(find.text(en.historyFreedNote), findsNothing);
  });

  testWidgets('a failed read offers Try again, which reads once more', (
    tester,
  ) async {
    final history = FakeHistoryRepository()
      ..answers.addAll([
        Exception('boom'),
        CleanupHistory(
          freedBytes: 10,
          entries: [entry(CleanupKind.deletePermanently, 1, 10)],
        ),
      ]);
    await openHistory(tester, history);
    await tester.pumpAndSettle();
    expect(find.text(en.historyErrorTitle), findsOneWidget);

    await tester.tap(find.text(en.retryButton));
    await tester.pumpAndSettle();

    expect(history.reads, 2);
    expect(find.text(en.historyErrorTitle), findsNothing);
    expect(find.text(en.cleanupDeletedTitle(1)), findsOneWidget);
  });

  testWidgets('Arabic and 200% text lay out without overflow', (tester) async {
    await openHistory(
      tester,
      FakeHistoryRepository()
        ..answers.add(
          CleanupHistory(
            freedBytes: 3440000000,
            entries: [entry(CleanupKind.deletePermanently, 24, 640000000)],
          ),
        ),
      locale: const Locale('ar'),
      textScale: 2,
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      Directionality.of(tester.element(find.byType(HistoryScreen))),
      TextDirection.rtl,
    );
  });
}
