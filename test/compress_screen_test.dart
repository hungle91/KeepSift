import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/compress_repository.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/media_repository.dart';
import 'package:keepsift/data/permission_repository.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/logic/compress_run_view_model.dart';
import 'package:keepsift/logic/media_permission_view_model.dart';
import 'package:keepsift/logic/scan_view_model.dart';
import 'package:keepsift/ui/compress_run_screen.dart';
import 'package:keepsift/ui/compress_screen.dart';
import 'package:keepsift/ui/media_thumb.dart';
import 'package:keepsift/ui/status_banner.dart';
import 'package:keepsift/ui/theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'support/fake_compress.dart';
import 'support/fake_media.dart';
import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';

late FakeCompressRepository compress;
late FakePermissions permissions;
late FakeScanRepository scan;

Future<void> openCompress(
  WidgetTester tester, {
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
    MultiProvider(
      providers: [
        Provider<CompressRepository>.value(value: compress),
        Provider<PermissionRepository>.value(value: permissions),
        Provider<MediaRepository>.value(value: FakeMediaRepository()),
        ChangeNotifierProvider(
          create: (_) => MediaPermissionViewModel(permissions)..refresh(),
        ),
        ChangeNotifierProvider(create: (_) => ScanViewModel(scan)),
        ChangeNotifierProvider(create: (_) => CompressRunViewModel(compress)),
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: locale,
        theme: appTheme(Brightness.light),
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(CompressScreen.page()),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

/// Waits past the pause before an estimate is asked for.
Future<void> estimated(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pumpAndSettle();
}

final button = find.byType(FilledButton);
final thumbs = find.byType(MediaThumb);

void main() {
  setUp(() {
    compress = FakeCompressRepository()..photos = photoList(6);
    permissions = FakePermissions()..locationState = MediaPermission.granted;
    scan = FakeScanRepository();
  });

  testWidgets('nothing picked: hint and a button that is off', (tester) async {
    await openCompress(tester);

    expect(find.text('Safe'), findsOneWidget);
    expect(find.text('Balanced'), findsOneWidget);
    expect(find.text('Maximum'), findsOneWidget);
    expect(
      find.text(
        'Reduces the size moderately and keeps the date and the details of each photo.',
      ),
      findsOneWidget,
    );
    expect(thumbs, findsNWidgets(6));
    expect(find.text('Pick photos to see the estimate.'), findsOneWidget);
    expect(tester.widget<FilledButton>(button).onPressed, isNull);
    // Nothing compressed yet: no filter chips.
    expect(find.byType(FilterChip), findsNothing);
  });

  testWidgets('picking shows the estimate and counts the button', (
    tester,
  ) async {
    await openCompress(tester);
    await tester.tap(thumbs.at(0));
    await tester.tap(thumbs.at(1));
    await tester.pump();
    expect(find.text('Compressing a few photos to estimate…'), findsOneWidget);
    expect(tester.widget<FilledButton>(button).onPressed, isNull);

    await estimated(tester);

    expect(find.text('4 MB → about 2 MB'), findsOneWidget);
    expect(find.text('Your original photos stay untouched.'), findsOneWidget);
    expect(find.text('Compress 2 photos'), findsOneWidget);
    expect(tester.widget<FilledButton>(button).onPressed, isNotNull);
  });

  testWidgets('changing the level asks for a new estimate', (tester) async {
    await openCompress(tester);
    await tester.tap(thumbs.first);
    await estimated(tester);
    expect(compress.estimates.last.$2, CompressLevel.balanced);

    await tester.tap(find.text('Maximum'));
    await tester.pump();
    expect(
      find.text(
        'Makes the smallest files and keeps the date and the details of each photo. Fine detail may soften.',
      ),
      findsOneWidget,
    );
    await estimated(tester);

    expect(compress.estimates.last.$2, CompressLevel.max);
  });

  testWidgets('a failed estimate offers to try again', (tester) async {
    compress.onEstimate = (_, _) => Future.error(StateError('unreadable'));
    await openCompress(tester);
    await tester.tap(thumbs.first);
    await estimated(tester);

    expect(find.text('Could not estimate the savings.'), findsOneWidget);
    expect(tester.widget<FilledButton>(button).onPressed, isNull);

    compress.onEstimate = null;
    await tester.tap(
      find.descendant(
        of: find.byType(StatusBanner),
        matching: find.text('Try again'),
      ),
    );
    await estimated(tester);

    expect(find.text('2 MB → about 1 MB'), findsOneWidget);
  });

  testWidgets('a running scan turns the button off', (tester) async {
    await openCompress(tester);
    await tester.tap(thumbs.first);
    await estimated(tester);
    expect(tester.widget<FilledButton>(button).onPressed, isNotNull);

    final model = tester
        .element(find.byType(CompressScreen))
        .read<ScanViewModel>();
    await model.start();
    await tester.pump();

    expect(
      find.text('A scan is running. You can compress when it ends.'),
      findsOneWidget,
    );
    expect(tester.widget<FilledButton>(button).onPressed, isNull);
  });

  testWidgets('the button starts compression and opens the progress page', (
    tester,
  ) async {
    await openCompress(tester);
    await tester.tap(thumbs.at(2));
    await estimated(tester);

    await tester.tap(button);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(compress.started.single.$1, [3]);
    expect(find.byType(CompressRunScreen), findsOneWidget);
  });

  testWidgets('a busy start says so and stays', (tester) async {
    compress.startError = PlatformException(code: 'busy');
    await openCompress(tester);
    await tester.tap(thumbs.first);
    await estimated(tester);

    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(
      find.text('A scan is running. Try again when it ends.'),
      findsOneWidget,
    );
    expect(find.byType(CompressRunScreen), findsNothing);
  });

  testWidgets('Compressed lists labeled photos that cannot be picked', (
    tester,
  ) async {
    compress.done = [sampleItem(30), sampleItem(31)];
    await openCompress(tester);
    expect(find.byType(FilterChip), findsNWidgets(2));

    await tester.tap(find.widgetWithText(FilterChip, 'Compressed'));
    await tester.pumpAndSettle();

    expect(thumbs, findsNWidgets(2));
    expect(find.text('Compressed'), findsNWidgets(3));
    expect(
      find.text(
        'Includes compressed originals and their copies. They cannot be compressed again.',
      ),
      findsOneWidget,
    );
    expect(find.text('Safe'), findsNothing);
    expect(button, findsNothing);
    expect(tester.widget<MediaThumb>(thumbs.first).onTap, isNull);
  });

  testWidgets('every photo compressed: say so and link to Compressed', (
    tester,
  ) async {
    compress
      ..photos = []
      ..done = [sampleItem(30)];
    await openCompress(tester);

    expect(find.text('No photos left to compress'), findsOneWidget);
    await tester.tap(find.text('View compressed photos'));
    await tester.pumpAndSettle();

    expect(thumbs, findsOneWidget);
  });

  testWidgets('no photo at all: the empty state without chips', (tester) async {
    compress.photos = [];
    await openCompress(tester);

    expect(find.text('No photos to compress'), findsOneWidget);
    expect(find.byType(FilterChip), findsNothing);
    expect(button, findsNothing);
  });

  testWidgets('a failed read offers to try again', (tester) async {
    compress.candidatesError = StateError('bridge');
    await openCompress(tester);
    expect(find.text('Could not read your photos'), findsOneWidget);
    expect(find.text('No file was created or deleted.'), findsOneWidget);

    compress.candidatesError = null;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(thumbs, findsNWidgets(6));
  });

  testWidgets('a missing location shows the banner without blocking', (
    tester,
  ) async {
    permissions
      ..locationState = MediaPermission.denied
      ..afterLocationRequest = MediaPermission.denied;
    await openCompress(tester);

    expect(permissions.locationRequests, 1);
    expect(
      find.textContaining('will not keep where the photo was taken'),
      findsOneWidget,
    );
    await tester.tap(thumbs.first);
    await estimated(tester);
    expect(tester.widget<FilledButton>(button).onPressed, isNotNull);

    await tester.tap(find.text('Allow'));
    await tester.pump();
    expect(permissions.settingsOpened, 1);
  });

  testWidgets('with the location allowed there is no banner', (tester) async {
    await openCompress(tester);

    expect(find.textContaining('will not keep where'), findsNothing);
  });

  testWidgets('Arabic at 200% text fits', (tester) async {
    compress.done = [sampleItem(30)];
    await openCompress(tester, locale: const Locale('ar'), textScale: 2);
    await tester.tap(thumbs.first);
    await estimated(tester);

    expect(tester.takeException(), isNull);
    expect(find.text('ضغط الصور'), findsWidgets);
  });
}
