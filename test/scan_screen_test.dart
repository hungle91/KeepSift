import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/scan_screen.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_permissions.dart';
import 'support/lifecycle.dart';
import 'support/fake_media.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/fake_compress.dart';

const notifyNote =
    'You can leave this screen. The scan keeps running and shows in a notification.';
const plainNote = 'You can leave this screen. The scan keeps running.';

final scanButton = find.widgetWithText(FilledButton, 'Scan');
final cancelButton = find.widgetWithText(OutlinedButton, 'Cancel');
final notifyButton = find.text('Show progress in a notification');

Future<void> openScan(
  WidgetTester tester,
  FakeScanRepository scan,
  FakePermissions permissions, {
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  tester.view.physicalSize = const Size(400, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    KeepSiftApp(
      compress: FakeCompressRepository(),
      storage: FakeStorage(),
      scan: scan,
      media: FakeMediaRepository(),
      permissions: permissions,
    ),
  );
  await tester.pump();
  await tester.tap(find.byType(FilledButton));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

Future<void> emit(
  WidgetTester tester,
  FakeScanRepository scan,
  ScanEvent event,
) async {
  scan.emit(event);
  await tester.pump();
  // Two timed frames: a route's exit animation starts on the first.
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump(const Duration(milliseconds: 500));
}

void main() {
  testWidgets('tapping Scan starts the scan and shows the preparing state', (
    tester,
  ) async {
    final scan = FakeScanRepository();
    await openScan(tester, scan, FakePermissions());

    expect(scan.starts, 1);
    expect(find.text('Scanning'), findsOneWidget);
    expect(find.text('Getting ready'), findsOneWidget);
    expect(
      tester
          .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
          .value,
      isNull,
    );
    expect(cancelButton, findsOneWidget);
    expect(find.text('Scan stopped'), findsNothing);
  });

  testWidgets('unknown total keeps the indeterminate bar', (tester) async {
    final scan = FakeScanRepository();
    await openScan(tester, scan, FakePermissions());
    await emit(
      tester,
      scan,
      ScanProgress(
        mode: ScanMode.standard,
        stage: ScanStage.indexing,
        done: 5,
        total: 0,
      ),
    );

    expect(find.text('Getting ready'), findsOneWidget);
    expect(
      tester
          .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
          .value,
      isNull,
    );
  });

  testWidgets('progress: count, bar, four stages with the current one marked', (
    tester,
  ) async {
    final scan = FakeScanRepository();
    await openScan(tester, scan, FakePermissions());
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

    expect(find.text('1,240 / 3,860'), findsOneWidget);
    final bar = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(bar.value, closeTo(1240 / 3860, 1e-9));
    for (final stage in [
      'Indexing your library',
      'Comparing content',
      'Confirming identical photos',
      'Finding burst shots',
    ]) {
      expect(find.text(stage), findsOneWidget);
    }
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(
      tester.widget<Text>(find.text('Comparing content')).style!.fontWeight,
      FontWeight.w600,
    );
    expect(
      tester.widget<Text>(find.text('Finding burst shots')).style!.fontWeight,
      FontWeight.w400,
    );
  });

  testWidgets('notifications not allowed: plain note and a button that asks', (
    tester,
  ) async {
    final scan = FakeScanRepository();
    final permissions = FakePermissions();
    await openScan(tester, scan, permissions);
    await emit(
      tester,
      scan,
      ScanProgress(
        mode: ScanMode.standard,
        stage: ScanStage.indexing,
        done: 1,
        total: 10,
      ),
    );

    expect(find.text(plainNote), findsOneWidget);
    expect(notifyButton, findsOneWidget);

    await tester.tap(notifyButton);
    await tester.pump();
    expect(permissions.requests, 1);
    expect(notifyButton, findsNothing);
    expect(find.text(notifyNote), findsOneWidget);
  });

  testWidgets('declined in the dialog keeps the button until denied for good', (
    tester,
  ) async {
    final scan = FakeScanRepository();
    final permissions = FakePermissions()
      ..afterRequest = NotificationPermission.denied;
    await openScan(tester, scan, permissions);
    await emit(
      tester,
      scan,
      ScanProgress(
        mode: ScanMode.standard,
        stage: ScanStage.indexing,
        done: 1,
        total: 10,
      ),
    );

    await tester.tap(notifyButton);
    await tester.pump();
    expect(notifyButton, findsOneWidget);
    expect(scan.cancels, 0);
  });

  for (final (state, note) in [
    (NotificationPermission.permanentlyDenied, plainNote),
    (NotificationPermission.granted, notifyNote),
    (NotificationPermission.notRequired, notifyNote),
  ]) {
    testWidgets('notification $state: no button, matching note', (
      tester,
    ) async {
      final scan = FakeScanRepository();
      await openScan(tester, scan, FakePermissions(state));
      await emit(
        tester,
        scan,
        ScanProgress(
          mode: ScanMode.standard,
          stage: ScanStage.indexing,
          done: 1,
          total: 10,
        ),
      );

      expect(notifyButton, findsNothing);
      expect(find.text(note), findsOneWidget);
    });
  }

  testWidgets('Cancel disables itself and leaves when the scan reports it', (
    tester,
  ) async {
    final scan = FakeScanRepository();
    await openScan(tester, scan, FakePermissions());
    await emit(
      tester,
      scan,
      ScanProgress(
        mode: ScanMode.standard,
        stage: ScanStage.indexing,
        done: 1,
        total: 10,
      ),
    );

    await tester.tap(cancelButton);
    await tester.pump();
    expect(scan.cancels, 1);
    expect(tester.widget<OutlinedButton>(cancelButton).onPressed, isNull);
    expect(find.text('Scanning'), findsOneWidget);

    await emit(tester, scan, ScanCancelled());
    expect(find.text('Scanning'), findsNothing);
    expect(find.text('Scan results'), findsNothing);
    expect(scanButton, findsOneWidget);
  });

  testWidgets('a result opens S04 in place of the screen', (tester) async {
    final scan = FakeScanRepository();
    await openScan(tester, scan, FakePermissions());
    await emit(
      tester,
      scan,
      ScanProgress(
        mode: ScanMode.standard,
        stage: ScanStage.burst,
        done: 9,
        total: 10,
      ),
    );
    await emit(tester, scan, sampleResult());

    expect(find.text('Scanning'), findsNothing);
    expect(find.text('Scan results'), findsOneWidget);

    await tester.pageBack();
    await tester.pump(const Duration(milliseconds: 500));
    expect(scanButton, findsOneWidget);
  });

  testWidgets('Back only leaves: the scan is not cancelled', (tester) async {
    final scan = FakeScanRepository();
    await openScan(tester, scan, FakePermissions());
    await emit(
      tester,
      scan,
      ScanProgress(
        mode: ScanMode.standard,
        stage: ScanStage.indexing,
        done: 1,
        total: 10,
      ),
    );

    await tester.pageBack();
    await tester.pump(const Duration(milliseconds: 500));
    final viewProgress = find.widgetWithText(FilledButton, 'View progress');
    expect(viewProgress, findsOneWidget);
    expect(scan.cancels, 0);

    await tester.tap(viewProgress);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(scan.starts, 1);
    expect(find.text('1 / 10'), findsOneWidget);
  });

  testWidgets('access withdrawn: says so, nothing deleted, asks again', (
    tester,
  ) async {
    final scan = FakeScanRepository();
    final permissions = FakePermissions();
    await openScan(tester, scan, permissions);
    await emit(tester, scan, ScanFailed(reason: ScanFailure.noAccess));

    expect(find.text('Scan stopped'), findsOneWidget);
    expect(
      find.text('Photo access was removed. Nothing was deleted.'),
      findsOneWidget,
    );
    expect(cancelButton, findsNothing);

    await tester.tap(find.text('Allow access again'));
    expect(permissions.mediaRequests, 1);
    expect(permissions.settingsOpened, 0);
  });

  testWidgets('access withdrawn for good: opens settings', (tester) async {
    final scan = FakeScanRepository();
    final permissions = FakePermissions();
    await openScan(tester, scan, permissions);
    permissions.mediaState = MediaPermission.permanentlyDenied;
    await emit(tester, scan, ScanFailed(reason: ScanFailure.noAccess));

    await tester.tap(find.text('Allow access again'));
    expect(permissions.settingsOpened, 1);
    expect(permissions.mediaRequests, 0);
  });

  testWidgets('access granted again from the dialog: the scan starts again', (
    tester,
  ) async {
    final scan = FakeScanRepository();
    final permissions = FakePermissions()
      ..afterMediaRequest = MediaPermission.limited;
    await openScan(tester, scan, permissions);
    await emit(tester, scan, ScanFailed(reason: ScanFailure.noAccess));

    await tester.tap(find.text('Allow access again'));
    await tester.pump();

    expect(scan.starts, 2);
    expect(find.text('Allow access again'), findsNothing);
  });

  testWidgets('access granted again in settings: the scan starts on return', (
    tester,
  ) async {
    final scan = FakeScanRepository();
    final permissions = FakePermissions();
    await openScan(tester, scan, permissions);
    permissions.mediaState = MediaPermission.permanentlyDenied;
    await emit(tester, scan, ScanFailed(reason: ScanFailure.noAccess));
    await tester.tap(find.text('Allow access again'));
    await tester.pump();
    expect(scan.starts, 1);

    permissions.mediaState = MediaPermission.granted;
    leaveAndResume(tester);
    await tester.pump();

    expect(scan.starts, 2);
  });

  testWidgets('refused again: the error stays and nothing starts', (
    tester,
  ) async {
    final scan = FakeScanRepository();
    final permissions = FakePermissions()
      ..afterMediaRequest = MediaPermission.denied;
    await openScan(tester, scan, permissions);
    await emit(tester, scan, ScanFailed(reason: ScanFailure.noAccess));

    await tester.tap(find.text('Allow access again'));
    await tester.pump();

    expect(scan.starts, 1);
    expect(find.text('Allow access again'), findsOneWidget);
  });

  testWidgets('other failure: Try again starts the scan once more', (
    tester,
  ) async {
    final scan = FakeScanRepository();
    await openScan(tester, scan, FakePermissions());
    await emit(tester, scan, ScanFailed(reason: ScanFailure.failed));

    expect(
      find.text('Something went wrong during the scan. Nothing was deleted.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Try again'));
    await tester.pump();
    expect(scan.starts, 2);
    expect(find.text('Scan stopped'), findsNothing);
    expect(cancelButton, findsOneWidget);
  });

  testWidgets('Arabic is right-to-left at 200% text without overflow', (
    tester,
  ) async {
    final scan = FakeScanRepository();
    await openScan(
      tester,
      scan,
      FakePermissions(),
      locale: const Locale('ar'),
      textScale: 2,
    );
    await emit(
      tester,
      scan,
      ScanProgress(
        mode: ScanMode.standard,
        stage: ScanStage.fullHash,
        done: 1240,
        total: 3860,
      ),
    );

    expect(
      Directionality.of(tester.element(find.byType(LinearProgressIndicator))),
      TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
    expect(find.byType(OutlinedButton), findsOneWidget);
  });

  testWidgets('tapping N01 opens S03 once, and S03 follows the running scan', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final scan = FakeScanRepository()..openRequest = true;
    await tester.pumpWidget(
      KeepSiftApp(
        compress: FakeCompressRepository(),
        storage: FakeStorage(),
        scan: scan,
        permissions: FakePermissions(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final scanScreens = find.byType(ScanScreen, skipOffstage: false);
    expect(scanScreens, findsOneWidget);
    expect(scan.openRequest, isFalse);

    scan.openRequest = true;
    leaveAndResume(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(scanScreens, findsOneWidget);

    await emit(tester, scan, sampleResult());
    expect(scanScreens, findsNothing);
    expect(scan.starts, 0);
  });
}
