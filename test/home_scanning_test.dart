import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/scan_screen.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/fake_compress.dart';

final scanButton = find.widgetWithText(FilledButton, 'Scan');
final viewProgress = find.widgetWithText(FilledButton, 'View progress');
const progress1 = 'Comparing content · 1,240 / 3,860';

Future<FakeScanRepository> pumpHome(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  double textScale = 1,
  ScanResult? stored,
  bool openRequest = false,
}) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  tester.view.physicalSize = const Size(400, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final scan = FakeScanRepository(stored: stored)..openRequest = openRequest;
  await tester.pumpWidget(
    KeepSiftApp(
      compress: FakeCompressRepository(),
      storage: FakeStorage(),
      scan: scan,
      permissions: FakePermissions(),
    ),
  );
  await tester.pump();
  await tester.pump();
  return scan;
}

Future<void> emit(
  WidgetTester tester,
  FakeScanRepository scan,
  ScanEvent event,
) async {
  scan.emit(event);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump(const Duration(milliseconds: 500));
}

Future<void> startAndLeave(WidgetTester tester, FakeScanRepository scan) async {
  await tester.tap(find.byType(FilledButton));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
  await emit(
    tester,
    scan,
    ScanProgress(
      mode: ScanMode.standard,
      stage: ScanStage.quickHash,
      done: 1240,
      total: 3860,
    ),
  );
  tester.state<NavigatorState>(find.byType(Navigator).first).pop();
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump(const Duration(milliseconds: 500));
}

void main() {
  testWidgets('opened from the notification: getting ready, View progress', (
    tester,
  ) async {
    final scan = await pumpHome(tester, openRequest: true);
    await tester.pump(const Duration(milliseconds: 500));
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Getting ready'), findsOneWidget);
    expect(viewProgress, findsOneWidget);
    expect(scan.starts, 0);
  });

  testWidgets('scan running: card on top shows real progress, button changes', (
    tester,
  ) async {
    final scan = await pumpHome(tester);
    await startAndLeave(tester, scan);

    expect(find.text('Scanning'), findsOneWidget);
    expect(find.text(progress1), findsOneWidget);
    expect(scanButton, findsNothing);
    expect(viewProgress, findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Scanning')).dy,
      lessThan(tester.getTopLeft(find.textContaining('free')).dy),
    );

    await emit(
      tester,
      scan,
      ScanProgress(
        mode: ScanMode.standard,
        stage: ScanStage.fullHash,
        done: 5,
        total: 20,
      ),
    );
    expect(find.text('Confirming identical photos · 5 / 20'), findsOneWidget);
    final bar = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(bar.value, 0.25);
  });

  testWidgets('no progress yet: card says getting ready', (tester) async {
    final scan = await pumpHome(tester);
    await tester.tap(scanButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pageBack();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Getting ready'), findsOneWidget);
    expect(
      tester
          .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
          .value,
      isNull,
    );
    expect(scan.starts, 1);
  });

  testWidgets('View progress opens S03 without starting another scan', (
    tester,
  ) async {
    final scan = await pumpHome(tester);
    await startAndLeave(tester, scan);

    await tester.tap(viewProgress);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(ScanScreen), findsOneWidget);
    expect(scan.starts, 1);
  });

  testWidgets('scan done: card goes and the suggestion card updates', (
    tester,
  ) async {
    final scan = await pumpHome(tester);
    await startAndLeave(tester, scan);

    await emit(
      tester,
      scan,
      ScanResult(
        groups: [],
        bytesReclaimable: 0,
        scannedCount: 10,
        skippedCount: 0,
      ),
    );

    expect(find.text(progress1), findsNothing);
    expect(find.byType(LinearProgressIndicator), findsNothing);
    expect(scanButton, findsOneWidget);
    expect(find.text('No duplicates found'), findsOneWidget);
  });

  testWidgets('scan cancelled: card goes', (tester) async {
    final scan = await pumpHome(tester);
    await startAndLeave(tester, scan);

    await emit(tester, scan, ScanCancelled());

    expect(find.byType(LinearProgressIndicator), findsNothing);
    expect(scanButton, findsOneWidget);
  });

  testWidgets('Arabic at 200% text scale lays out without overflow', (
    tester,
  ) async {
    final scan = await pumpHome(
      tester,
      locale: const Locale('ar'),
      textScale: 2,
    );
    await startAndLeave(tester, scan);

    expect(tester.takeException(), isNull);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
  });
}
