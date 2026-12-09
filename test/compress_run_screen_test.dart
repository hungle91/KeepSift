import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/entitlement_repository.dart';
import 'package:keepsift/logic/compress_run_view_model.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/cleanup_screen.dart';
import 'package:keepsift/ui/compress_run_screen.dart';
import 'package:keepsift/ui/compress_screen.dart';
import 'package:keepsift/ui/home_screen.dart';
import 'package:keepsift/ui/state_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_billing.dart';
import 'support/fake_cleanup.dart';
import 'support/fake_compress.dart';
import 'support/fake_media.dart';
import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/lifecycle.dart';

late FakeCompressRepository compress;
late FakeCleanupRepository cleanup;
late FakePermissions permissions;

CompressRunViewModel runOf(WidgetTester tester) => tester
    .element(find.byType(HomeScreen, skipOffstage: false))
    .read<CompressRunViewModel>();

/// Home with S12 open and a run of photos 1 and 2 started from it, S13 on top.
Future<void> openRun(
  WidgetTester tester, {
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
      permissions: permissions,
      cleanup: cleanup,
      compress: compress,
    ),
  );
  await tester.pump();
  final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
  navigator.push(CompressScreen.page());
  await tester.pumpAndSettle();
  await runOf(tester).start([1, 2], CompressLevel.balanced);
  navigator.push(CompressRunScreen.page());
  // The bar of a run is indeterminate until the first report, so it never settles.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

Future<void> end(WidgetTester tester, CompressFinished finish) async {
  compress.emit(finish);
  await tester.pumpAndSettle();
}

final keepButton = find.widgetWithText(FilledButton, 'Keep originals');
final trashOriginals = find.widgetWithText(
  OutlinedButton,
  'Move originals to trash',
);

void main() {
  setUp(() {
    compress = FakeCompressRepository()..photos = photoList(3);
    cleanup = FakeCleanupRepository();
    permissions = FakePermissions();
  });

  group('while compressing', () {
    testWidgets('shows the count and the bar, and Cancel stops once', (
      tester,
    ) async {
      await openRun(tester);
      expect(find.text('Getting ready'), findsOneWidget);

      compress.emit(CompressProgress(done: 7, total: 18));
      await tester.pump();
      expect(find.text('7 / 18'), findsOneWidget);
      expect(find.text('Your original photos stay untouched.'), findsOneWidget);

      await tester.tap(find.widgetWithText(OutlinedButton, 'Cancel'));
      await tester.pump();

      expect(compress.cancels, 1);
      expect(
        tester
            .widget<OutlinedButton>(
              find.widgetWithText(OutlinedButton, 'Cancel'),
            )
            .onPressed,
        isNull,
      );
    });

    testWidgets('a cancel that made no copy goes back to S12 quietly', (
      tester,
    ) async {
      await openRun(tester);
      await tester.tap(find.widgetWithText(OutlinedButton, 'Cancel'));
      await end(tester, finished([], stop: CompressStop.cancelled));

      expect(find.byType(CompressRunScreen), findsNothing);
      expect(find.byType(CompressScreen), findsOneWidget);
    });

    testWidgets('Back leaves while the run goes on', (tester) async {
      await openRun(tester);
      await tester.pageBack();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(CompressScreen), findsOneWidget);
      expect(runOf(tester).running, isTrue);
    });
  });

  group('result', () {
    testWidgets('done: the copies, both sizes and the two choices', (
      tester,
    ) async {
      await openRun(tester);
      await end(
        tester,
        finished([
          samplePair(1, before: 60000000, after: 25000000),
          samplePair(2, before: 36000000, after: 16000000),
        ]),
      );

      expect(find.text('Made 2 compressed copies'), findsOneWidget);
      expect(find.text('Saved in Pictures/KeepSift.'), findsOneWidget);
      expect(find.text('Originals, untouched'), findsOneWidget);
      expect(find.text('New copies'), findsOneWidget);
      expect(find.textContaining('Your phone now uses'), findsOneWidget);
      expect(trashOriginals, findsOneWidget);
      expect(keepButton, findsOneWidget);
    });

    testWidgets('skipped photos are told apart by reason', (tester) async {
      await openRun(tester);
      await end(tester, finished([samplePair(1)], noGain: 2, unreadable: 1));

      expect(find.text('Compressed 1 photo, 3 skipped'), findsOneWidget);
      expect(find.text('1 photo could not be read.'), findsOneWidget);
      expect(
        find.text(
          '2 photos are already small enough; compressing saves nothing more.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('a cancel after some copies keeps them with both choices', (
      tester,
    ) async {
      await openRun(tester);
      await end(
        tester,
        finished([samplePair(1)], stop: CompressStop.cancelled),
      );

      expect(find.text('Stopped after 1 photo'), findsOneWidget);
      expect(find.text('The copy made is kept.'), findsOneWidget);
      expect(trashOriginals, findsOneWidget);
    });

    testWidgets('out of space with copies points to the trash', (tester) async {
      await openRun(tester);
      await end(tester, finished([samplePair(1)], stop: CompressStop.noSpace));

      expect(find.text('Out of space after 1 photo'), findsOneWidget);
      expect(
        find.text(
          'Move the originals to the trash, then delete them for good to make room.',
        ),
        findsOneWidget,
      );
      expect(trashOriginals, findsOneWidget);
    });

    testWidgets('lost access with copies says why it stopped', (tester) async {
      await openRun(tester);
      await end(tester, finished([samplePair(1)], stop: CompressStop.noAccess));

      expect(find.text('Stopped after 1 photo'), findsOneWidget);
      expect(find.text('Photo access was lost.'), findsOneWidget);
    });

    testWidgets('Keep originals leaves to S12 and drops the result', (
      tester,
    ) async {
      await openRun(tester);
      await end(tester, finished([samplePair(1)]));

      await tester.tap(keepButton);
      await tester.pumpAndSettle();

      expect(find.byType(CompressScreen), findsOneWidget);
      expect(runOf(tester).result, isNull);
    });

    testWidgets('Back keeps the result for the next visit', (tester) async {
      await openRun(tester);
      await end(tester, finished([samplePair(1)]));

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(find.byType(CompressScreen), findsOneWidget);
      expect(runOf(tester).result, isNotNull);
    });
  });

  group('moving the originals to the trash', () {
    testWidgets('moves only originals native still finds paired, then S09', (
      tester,
    ) async {
      compress.onOriginals = (pairs) async => [2];
      await openRun(tester);
      await end(tester, finished([samplePair(1), samplePair(2)]));

      await tester.tap(trashOriginals);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      expect(cleanup.calls.single, [2]);
      expect(cleanup.actions.single.name, 'trash');
      expect(find.byType(CleanupScreen), findsOneWidget);
      expect(runOf(tester).result, isNull);
    });

    testWidgets('no copy left: stays with a message and touches nothing', (
      tester,
    ) async {
      compress.onOriginals = (pairs) async => [];
      await openRun(tester);
      await end(tester, finished([samplePair(1)]));

      await tester.tap(trashOriginals);
      await tester.pump();

      expect(cleanup.calls, isEmpty);
      expect(
        find.text(
          'The compressed copies are gone or changed, so the originals stay.',
        ),
        findsOneWidget,
      );
      expect(find.byType(CompressRunScreen), findsOneWidget);
    });

    testWidgets('a dismissed dialog keeps the result', (tester) async {
      cleanup.answers.add(null);
      await openRun(tester);
      await end(tester, finished([samplePair(1)]));

      await tester.tap(trashOriginals);
      await tester.pumpAndSettle();

      expect(find.byType(CompressRunScreen), findsOneWidget);
      expect(runOf(tester).result, isNotNull);
    });
  });

  group('no copy made', () {
    testWidgets('out of space goes Home', (tester) async {
      await openRun(tester);
      await end(tester, finished([], stop: CompressStop.noSpace));

      expect(find.text('Not enough space for the copies'), findsOneWidget);
      await tester.tap(find.text('Back to Home'));
      await tester.pumpAndSettle();

      expect(find.byType(CompressScreen), findsNothing);
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(runOf(tester).result, isNull);
    });

    testWidgets('unreadable photos are counted and not retried', (
      tester,
    ) async {
      await openRun(tester);
      await end(tester, finished([], unreadable: 2, noGain: 1));

      expect(
        find.textContaining('2 photos could not be read.'),
        findsOneWidget,
      );
      expect(find.text('Try again'), findsNothing);
      expect(find.text('Back to Home'), findsOneWidget);
    });

    testWidgets('an error heard after the app came back offers Home only', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(400, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        KeepSiftApp(
          storage: FakeStorage(),
          scan: FakeScanRepository(),
          media: FakeMediaRepository(),
          permissions: permissions,
          cleanup: cleanup,
          compress: compress,
        ),
      );
      await tester.pump();
      // The end of a run this process never started, as native replays it.
      compress.emit(finished([], stop: CompressStop.failed));
      await tester.pump();
      tester
          .state<NavigatorState>(find.byType(Navigator).first)
          .push(CompressRunScreen.page());
      await tester.pumpAndSettle();

      expect(find.text('Could not compress the photos'), findsOneWidget);
      expect(find.text('Try again'), findsNothing);
      expect(find.text('Back to Home'), findsOneWidget);
    });

    testWidgets('every photo already small says so', (tester) async {
      await openRun(tester);
      await end(tester, finished([], noGain: 2));

      expect(find.text('Photos are already small enough'), findsOneWidget);
      expect(find.text('Back to Home'), findsOneWidget);
    });

    testWidgets('an error offers Try again with the same photos and level', (
      tester,
    ) async {
      await openRun(tester);
      await end(tester, finished([], stop: CompressStop.failed));
      expect(find.text('Could not compress the photos'), findsOneWidget);

      await tester.tap(find.text('Try again'));
      await tester.pump();

      expect(compress.started, hasLength(2));
      expect(compress.started.last.$1, [1, 2]);
      expect(compress.started.last.$2, CompressLevel.balanced);
    });

    testWidgets('Try again while a scan runs says so', (tester) async {
      await openRun(tester);
      await end(tester, finished([], stop: CompressStop.failed));
      compress.startError = PlatformException(code: 'busy');

      await tester.tap(find.text('Try again'));
      await tester.pump();

      expect(
        find.text('A scan is running. Try again when it ends.'),
        findsOneWidget,
      );
      expect(find.byType(StateView), findsOneWidget);
    });

    testWidgets('lost access asks for it, then runs again once allowed', (
      tester,
    ) async {
      permissions.mediaState = MediaPermission.denied;
      await openRun(tester);
      await end(tester, finished([], stop: CompressStop.noAccess));

      await tester.tap(find.text('Allow access again'));
      await tester.pump();
      await tester.pump();

      expect(permissions.mediaRequests, 1);
      expect(compress.started, hasLength(2));
    });
  });

  group('opening S13', () {
    Future<void> pumpApp(WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({'pro_owned': true});
      final prefs = await SharedPreferences.getInstance();
      tester.view.physicalSize = const Size(400, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        KeepSiftApp(
          storage: FakeStorage(),
          scan: FakeScanRepository(),
          media: FakeMediaRepository(),
          permissions: permissions,
          cleanup: cleanup,
          compress: compress,
          entitlement: EntitlementRepository(
            FakeBilling(),
            FakePlayPurchases()..past = [playPurchase(acknowledged: true)],
            prefs,
          ),
        ),
      );
      await tester.pump();
    }

    testWidgets('a tap on N04 opens S13 on the screen on top', (tester) async {
      await pumpApp(tester);
      expect(find.byType(CompressRunScreen), findsNothing);

      compress.openRequest = true;
      leaveAndResume(tester);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(CompressRunScreen), findsOneWidget);
      expect(runOf(tester).running, isTrue);
    });

    testWidgets('the Tools card opens S13 over S12 while a result waits', (
      tester,
    ) async {
      await pumpApp(tester);
      await runOf(tester).start([1], CompressLevel.safe);
      compress.emit(finished([samplePair(1)]));
      await tester.pump();

      await tester.ensureVisible(find.text('Compress photos'));
      await tester.tap(find.text('Compress photos'));
      await tester.pumpAndSettle();

      expect(find.byType(CompressRunScreen), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(CompressScreen), findsOneWidget);
    });

    testWidgets('with nothing waiting the Tools card opens S12 only', (
      tester,
    ) async {
      await pumpApp(tester);

      await tester.ensureVisible(find.text('Compress photos'));
      await tester.tap(find.text('Compress photos'));
      await tester.pumpAndSettle();

      expect(find.byType(CompressScreen), findsOneWidget);
      expect(find.byType(CompressRunScreen), findsNothing);
    });
  });

  testWidgets('Arabic at 200% text fits', (tester) async {
    await openRun(tester, locale: const Locale('ar'), textScale: 2);
    await end(
      tester,
      finished([samplePair(1)], stop: CompressStop.noSpace, noGain: 1),
    );

    expect(tester.takeException(), isNull);
    expect(
      Directionality.of(tester.element(find.byType(CompressRunScreen))),
      TextDirection.rtl,
    );
  });
}
