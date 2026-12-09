import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/app_shell.dart';
import 'package:keepsift/ui/storage_ruler.dart';
import 'package:keepsift/ui/suggestion_card.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_permissions.dart';
import 'support/fake_cleanup.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/lifecycle.dart';

Future<void> pumpHome(
  WidgetTester tester,
  FakeStorage storage, {
  Locale locale = const Locale('en'),
  Size size = const Size(400, 800),
  FakeScanRepository? scan,
  FakeCleanupRepository? cleanup,
}) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    KeepSiftApp(
      storage: storage,
      scan: scan ?? FakeScanRepository(),
      permissions: FakePermissions(),
      cleanup: cleanup ?? FakeCleanupRepository(),
    ),
  );
  await tester.pump();
}

Future<void> resume(WidgetTester tester) async {
  leaveAndResume(tester);
  await tester.pump();
}

final scanButton = find.widgetWithText(FilledButton, 'Scan');
const bannerText = 'Cannot read device storage. Showing the last numbers.';

void main() {
  testWidgets('success: figures, ruler label, four rows, enabled Scan', (
    tester,
  ) async {
    await pumpHome(tester, FakeStorage());

    expect(find.text('9.4 GB free'), findsOneWidget);
    expect(find.text('118.6 GB used of 128 GB'), findsOneWidget);
    for (final text in [
      'Photos',
      '42.1 GB',
      'Videos',
      '38.7 GB',
      'Audio',
      '4.2 GB',
      'Apps, system and other',
      '33.6 GB',
    ]) {
      expect(find.text(text), findsOneWidget);
    }
    expect(find.byIcon(Icons.info_outlined), findsOneWidget);
    // Three category rows and the Tools row.
    expect(find.byIcon(Icons.chevron_right), findsNWidgets(4));
    expect(
      tester.getSemantics(find.byType(StorageRuler)).label,
      'Photos 42.1 GB, videos 38.7 GB, audio 4.2 GB, other 33.6 GB, free 9.4 GB',
    );
    expect(tester.widget<FilledButton>(scanButton).onPressed, isNotNull);
    expect(find.text(bannerText), findsNothing);
  });

  testWidgets('loading: nothing for a second, then grey blocks, no Scan', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    final pending = Completer<StorageSummary>();
    await pumpHome(tester, FakeStorage.sequence([pending.future]));

    await tester.pump(const Duration(milliseconds: 500));
    expect(find.bySemanticsLabel('Loading'), findsNothing);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
    expect(scanButton, findsNothing);

    pending.complete(sampleSummary());
    await tester.pump();
    await tester.pump();
    expect(find.text('9.4 GB free'), findsOneWidget);
    expect(find.bySemanticsLabel('Loading'), findsNothing);
    handle.dispose();
  });

  testWidgets('error with nothing to show: StateView, retry recovers', (
    tester,
  ) async {
    final storage = FakeStorage.sequence([Exception('read'), sampleSummary()]);
    await pumpHome(tester, storage);

    expect(find.text('Cannot read storage'), findsOneWidget);
    expect(find.byIcon(Icons.error), findsOneWidget);
    expect(scanButton, findsNothing);
    expect(find.byType(FilledButton), findsOneWidget);

    await tester.tap(find.text('Try again'));
    await tester.pump();

    expect(find.text('9.4 GB free'), findsOneWidget);
    expect(find.text('Cannot read storage'), findsNothing);
  });

  testWidgets('error after a read: banner keeps the last figures', (
    tester,
  ) async {
    final storage = FakeStorage.sequence([
      sampleSummary(),
      Exception('read'),
      sampleSummary(),
    ]);
    await pumpHome(tester, storage);
    await resume(tester);

    expect(find.text(bannerText), findsOneWidget);
    expect(find.text('9.4 GB free'), findsOneWidget);
    expect(find.text('Photos'), findsOneWidget);
    expect(scanButton, findsOneWidget);

    await tester.tap(find.text('Try again'));
    await tester.pump();

    expect(find.text(bannerText), findsNothing);
    expect(find.text('9.4 GB free'), findsOneWidget);
    expect(storage.calls, 3);
  });

  testWidgets('returning to the app reads again and keeps figures meanwhile', (
    tester,
  ) async {
    final second = Completer<StorageSummary>();
    final storage = FakeStorage.sequence([sampleSummary(), second.future]);
    await pumpHome(tester, storage);

    await resume(tester);
    expect(find.text('9.4 GB free'), findsOneWidget);
    expect(find.text('Photos'), findsOneWidget);

    second.complete(sampleSummary().._freeTo(1000000000));
    await tester.pump();
    await tester.pump();
    expect(find.text('1 GB free'), findsOneWidget);
  });

  testWidgets('without audio access: row says so, ruler skips the size', (
    tester,
  ) async {
    await pumpHome(tester, FakeStorage(sampleSummary(audio: null)));

    expect(find.text('Not allowed'), findsOneWidget);
    expect(find.text('37.8 GB'), findsOneWidget);
    expect(
      tester.getSemantics(find.byType(StorageRuler)).label,
      contains('audio not measured'),
    );
  });

  group('scan suggestion', () {
    ScanResult twelveGroups() => ScanResult(
      groups: [
        for (var i = 0; i < 12; i++)
          DupGroup(
            groupId: i,
            type: GroupType.exact,
            memberIds: [i * 2, i * 2 + 1],
            keepId: i * 2,
            reasonCode: 'earliest',
            reasonParams: {},
            bytesReclaimable: 53000000,
          ),
      ],
      bytesReclaimable: 640000000,
      scannedCount: 500,
      skippedCount: 0,
    );
    const neverScanned = 'Not scanned yet';
    const title = '12 duplicate photo groups · 640 MB';

    testWidgets('stored result: tonal card with the real numbers', (
      tester,
    ) async {
      await pumpHome(
        tester,
        FakeStorage(),
        scan: FakeScanRepository(stored: twelveGroups()),
      );
      await tester.pump();

      expect(find.text(title), findsOneWidget);
      expect(find.text('From the last scan'), findsOneWidget);
      expect(find.text(neverScanned), findsNothing);
      expect(find.byIcon(Icons.chevron_right), findsNWidgets(5));
    });

    testWidgets('no stored result: never-scanned card', (tester) async {
      await pumpHome(tester, FakeStorage(), scan: FakeScanRepository());

      expect(find.text(neverScanned), findsOneWidget);
      expect(
        find.text(
          'Scan to find duplicate and burst photos. Photos never leave your device.',
        ),
        findsOneWidget,
      );
      expect(find.text('From the last scan'), findsNothing);
    });

    testWidgets('result not known yet: no card', (tester) async {
      final pending = Completer<ScanResult?>();
      await pumpHome(
        tester,
        FakeStorage(),
        scan: FakeScanRepository(stored: pending.future),
      );
      await tester.pump();

      expect(find.text(neverScanned), findsNothing);
      expect(find.text('From the last scan'), findsNothing);

      pending.complete(twelveGroups());
      await tester.pump();
      await tester.pump();
      expect(find.text(title), findsOneWidget);
    });

    testWidgets('failed read: no card, nothing made up', (tester) async {
      await pumpHome(
        tester,
        FakeStorage(),
        scan: FakeScanRepository(stored: Exception('db')),
      );

      expect(find.text(neverScanned), findsNothing);
      expect(find.text('From the last scan'), findsNothing);
    });

    testWidgets('scan found no groups: no-duplicates card', (tester) async {
      final empty = ScanResult(
        groups: [],
        bytesReclaimable: 0,
        scannedCount: 100,
        skippedCount: 0,
      );
      await pumpHome(
        tester,
        FakeStorage(),
        scan: FakeScanRepository(stored: empty),
      );

      await tester.pump();

      expect(find.text('No duplicates found'), findsOneWidget);
      expect(
        find.text('The last scan found no duplicate or burst photos.'),
        findsOneWidget,
      );
      expect(find.text(neverScanned), findsNothing);
      expect(find.textContaining('duplicate photo group'), findsNothing);
    });
  });

  group('StorageRuler', () {
    Future<List<double>> widthsOf(
      WidgetTester tester,
      List<int> bytes, {
      double width = 300,
    }) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: SizedBox(
              width: width,
              child: StorageRuler(
                label: 'x',
                segments: [for (final b in bytes) RulerSegment(b, Colors.blue)],
              ),
            ),
          ),
        ),
      );
      return [
        for (final box
            in find
                .descendant(
                  of: find.byType(StorageRuler),
                  matching: find.byType(ColoredBox),
                )
                .evaluate())
          tester.getSize(find.byElementPredicate((e) => e == box)).width,
      ];
    }

    testWidgets('a tiny segment is still 4dp wide', (tester) async {
      final widths = await widthsOf(tester, [1000000, 1, 2000000]);

      expect(widths, hasLength(3));
      expect(widths[1], 4);
      expect(widths.reduce((a, b) => a + b) + 2 * 2, closeTo(300, 0.01));
    });

    testWidgets('zero segments are left out', (tester) async {
      final widths = await widthsOf(tester, [0, 5, 5]);

      expect(widths, hasLength(2));
      expect(widths.first, closeTo(149, 0.01));
    });
  });

  testWidgets('Arabic is mirrored and the ruler starts at the right', (
    tester,
  ) async {
    await pumpHome(
      tester,
      FakeStorage(),
      locale: const Locale('ar'),
      scan: FakeScanRepository(stored: sampleResult()),
    );

    final label = tester.getTopLeft(find.text('الصور')).dx;
    final swatch = tester
        .getTopLeft(
          find
              .descendant(
                of: find.byType(Card),
                matching: find.byType(DecoratedBox),
              )
              .first,
        )
        .dx;
    expect(swatch, greaterThan(label));

    final boxes = find.descendant(
      of: find.byType(StorageRuler),
      matching: find.byType(ColoredBox),
    );
    expect(
      tester.getTopLeft(boxes.first).dx,
      greaterThan(tester.getTopLeft(boxes.last).dx),
    );

    final card = find.ancestor(
      of: find.byIcon(Icons.chevron_right).at(3),
      matching: find.byType(InkWell),
    );
    expect(
      tester.getCenter(find.byIcon(Icons.chevron_right).at(3)).dx,
      lessThan(tester.getCenter(card).dx),
    );
  });

  for (final locale in const [Locale('en'), Locale('de'), Locale('vi')]) {
    testWidgets('${locale.languageCode} fits at 200% text on a small phone', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpHome(
        tester,
        FakeStorage.sequence([sampleSummary(), Exception('read')]),
        locale: locale,
        size: const Size(320, 640),
        scan: FakeScanRepository(stored: sampleResult()),
      );
      await resume(tester);

      expect(tester.takeException(), isNull);
      expect(find.byType(StorageRuler), findsOneWidget);
      // The Scan button stays on screen while the content scrolls.
      expect(
        tester.getBottomLeft(find.byType(FilledButton)).dy,
        lessThanOrEqualTo(640),
      );
    });
  }

  group('trash suggestion', () {
    TrashItem item(int id, int size) =>
        TrashItem(id: id, kind: CategoryKind.image, sizeBytes: size);
    const title = 'Trash holds 1.2 GB';
    const body = 'Still takes up space until you delete it for good';

    testWidgets('held trash: outlined card with the real size', (tester) async {
      await pumpHome(
        tester,
        FakeStorage(),
        cleanup: FakeCleanupRepository()
          ..trashContents = [item(1, 700000000), item(2, 500000000)],
      );
      await tester.pumpAndSettle();

      expect(find.text(title), findsOneWidget);
      expect(find.text(body), findsOneWidget);
    });

    testWidgets('empty trash: no card', (tester) async {
      await pumpHome(tester, FakeStorage(), cleanup: FakeCleanupRepository());
      await tester.pumpAndSettle();

      expect(find.text(body), findsNothing);
    });

    testWidgets('at most two cards: scan result and trash', (tester) async {
      await pumpHome(
        tester,
        FakeStorage(),
        scan: FakeScanRepository(stored: sampleResult()),
        cleanup: FakeCleanupRepository()..trashContents = [item(1, 1200000000)],
      );
      await tester.pumpAndSettle();

      expect(find.byType(SuggestionCard), findsNWidgets(2));
      expect(find.text(title), findsOneWidget);
    });

    testWidgets('tap switches to the Trash tab', (tester) async {
      await pumpHome(
        tester,
        FakeStorage(),
        cleanup: FakeCleanupRepository()..trashContents = [item(1, 1200000000)],
      );
      await tester.pumpAndSettle();
      await Scrollable.ensureVisible(
        tester.element(find.text(title)),
        alignment: 0.5,
      );
      await tester.pump();
      await tester.tap(find.text(title));
      await tester.pump(const Duration(seconds: 1));

      // The tab changes in place: no second shell, and Back returns to Home.
      expect(find.byType(AppShell, skipOffstage: false), findsOneWidget);
      expect(find.text('Select all'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
    });

    testWidgets('a failed read shows no card', (tester) async {
      await pumpHome(
        tester,
        FakeStorage(),
        cleanup: FakeCleanupRepository()..trashContents = Exception('read'),
      );
      await tester.pumpAndSettle();

      expect(find.text(body), findsNothing);
    });

    testWidgets('Arabic at 200% text: the card lays out without exception', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpHome(
        tester,
        FakeStorage(),
        locale: const Locale('ar'),
        size: const Size(320, 640),
        cleanup: FakeCleanupRepository()..trashContents = [item(1, 1200000000)],
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.byType(SuggestionCard),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(SuggestionCard), findsOneWidget);
    });

    testWidgets('the trash is read again on resume', (tester) async {
      final cleanup = FakeCleanupRepository();
      await pumpHome(tester, FakeStorage(), cleanup: cleanup);
      await tester.pump();
      final before = cleanup.trashReads;

      await resume(tester);

      expect(cleanup.trashReads, before + 1);
    });
  });
  testWidgets('the Tools card lists compression, marked Pro for Free', (
    tester,
  ) async {
    await pumpHome(tester, FakeStorage());
    await tester.ensureVisible(find.text('Tools'));

    expect(find.text('Tools'), findsOneWidget);
    expect(find.text('Compress photos'), findsOneWidget);
    expect(find.text('Pro'), findsOneWidget);
  });
  testWidgets(
    'on a small screen at 200% text the Tools card scrolls clear of Scan',
    (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpHome(tester, FakeStorage(), size: const Size(360, 640));

      await tester.scrollUntilVisible(
        find.text('Compress photos'),
        100,
        scrollable: find.descendant(
          of: find.byType(CustomScrollView),
          matching: find.byType(Scrollable),
        ),
      );
      await tester.pump();

      expect(
        tester.getBottomLeft(find.text('Compress photos')).dy,
        lessThanOrEqualTo(tester.getTopLeft(scanButton).dy),
      );
      await tester.tap(find.text('Compress photos'));
      await tester.pump();
    },
  );
}

extension on StorageSummary {
  void _freeTo(int bytes) => freeBytes = bytes;
}
