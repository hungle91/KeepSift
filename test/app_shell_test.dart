import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/logic/media_permission_view_model.dart';
import 'package:keepsift/logic/compress_run_view_model.dart';
import 'package:keepsift/logic/scan_view_model.dart';
import 'package:keepsift/logic/trash_view_model.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/app_shell.dart';
import 'package:keepsift/ui/home_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'support/fake_cleanup.dart';
import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_compress.dart';

Finder inBar(String label) =>
    find.descendant(of: find.byType(NavigationBar), matching: find.text(label));

Finder inAppBar(String title) =>
    find.descendant(of: find.byType(AppBar), matching: find.text(title));

void useLocale(WidgetTester tester, Locale locale) {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
}

void useSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void usePhone(WidgetTester tester) => useSize(tester, const Size(400, 800));

void main() {
  testWidgets('three tabs in order, opening on Home', (tester) async {
    useLocale(tester, const Locale('en'));
    usePhone(tester);
    await tester.pumpWidget(KeepSiftApp(compress: FakeCompressRepository()));

    final labels = tester
        .widget<NavigationBar>(find.byType(NavigationBar))
        .destinations
        .map((d) => (d as NavigationDestination).label);
    expect(labels, ['Home', 'Trash', 'Settings']);
    expect(inAppBar('KeepSift'), findsOneWidget);

    await tester.tap(inBar('Trash'));
    await tester.pumpAndSettle();
    expect(inAppBar('Trash'), findsOneWidget);
    // Home stays alive offstage, which is what keeps its scroll position.
    expect(find.byType(HomeScreen), findsNothing);
    expect(find.byType(HomeScreen, skipOffstage: false), findsOneWidget);

    await tester.tap(inBar('Settings'));
    await tester.pumpAndSettle();
    expect(inAppBar('Settings'), findsOneWidget);
  });

  testWidgets('a child screen covers the bar and Back goes up one level', (
    tester,
  ) async {
    useLocale(tester, const Locale('en'));
    usePhone(tester);
    await tester.pumpWidget(KeepSiftApp(compress: FakeCompressRepository()));
    await tester.tap(inBar('Trash'));
    await tester.pumpAndSettle();

    Navigator.of(tester.element(inAppBar('Trash')))
        .push(MaterialPageRoute<void>(builder: (_) => const Scaffold()));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(inAppBar('Trash'), findsOneWidget);
  });

  // DESIGN_SYSTEM §8: the framework runs controller animations at 5% length.
  for (final reduce in [false, true]) {
    testWidgets(
      reduce
          ? 'with reduced motion a child screen opens at once'
          : 'without reduced motion a child screen slides in',
      (tester) async {
        useLocale(tester, const Locale('en'));
        usePhone(tester);
        tester.platformDispatcher.accessibilityFeaturesTestValue =
            FakeAccessibilityFeatures(disableAnimations: reduce);
        addTearDown(
          tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
        );
        await tester.pumpWidget(
          KeepSiftApp(compress: FakeCompressRepository()),
        );

        Navigator.of(tester.element(inAppBar('KeepSift')))
            .push(MaterialPageRoute<void>(builder: (_) => const Scaffold()));
        await tester.pump();
        // A full transition takes 450ms; reduced, about 23ms.
        await tester.pump(const Duration(milliseconds: 50));
        expect(find.byType(NavigationBar), reduce ? findsNothing : findsOne);
      },
    );
  }

  testWidgets('Back and tab switches keep the scroll position', (tester) async {
    usePhone(tester);
    final scroll = ScrollController();
    addTearDown(scroll.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => ScanViewModel(FakeScanRepository()),
          ),
          ChangeNotifierProvider(
            create: (_) => CompressRunViewModel(FakeCompressRepository()),
          ),
          ChangeNotifierProvider(
            create: (_) => TrashViewModel(
              FakeCleanupRepository(),
              MediaPermissionViewModel(FakePermissions()),
            ),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: AppShell(
            screens: [
              ListView(
                controller: scroll,
                children: const [SizedBox(height: 3000)],
              ),
              const Scaffold(),
              const Scaffold(),
            ],
          ),
        ),
      ),
    );
    scroll.jumpTo(500);

    Navigator.of(tester.element(find.byType(ListView)))
        .push(MaterialPageRoute<void>(builder: (_) => const Scaffold()));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(scroll.offset, 500);

    await tester.tap(inBar('Trash'));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(scroll.offset, 500);
  });

  testWidgets('Back on another tab returns to Home first', (tester) async {
    useLocale(tester, const Locale('en'));
    usePhone(tester);
    await tester.pumpWidget(KeepSiftApp(compress: FakeCompressRepository()));
    await tester.tap(inBar('Settings'));
    await tester.pumpAndSettle();

    expect(await tester.binding.handlePopRoute(), isTrue);
    await tester.pumpAndSettle();
    expect(inAppBar('KeepSift'), findsOneWidget);
  });

  testWidgets('from 600dp a rail replaces the bar, content up to 640dp', (
    tester,
  ) async {
    useLocale(tester, const Locale('en'));
    useSize(tester, const Size(1000, 600));
    await tester.pumpWidget(KeepSiftApp(compress: FakeCompressRepository()));

    expect(find.byType(NavigationBar), findsNothing);
    final content = tester.getRect(find.byType(IndexedStack));
    final rail = tester.getRect(find.byType(NavigationRail));
    expect(content.width, 640);
    expect(content.center.dx, (rail.right + 1000) / 2);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();
    expect(inAppBar('Trash'), findsOneWidget);

    // Rotating to a narrow window keeps the tab and its state.
    final trash = tester.state(find.byType(Scaffold).last);
    tester.view.physicalSize = const Size(400, 800);
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(inAppBar('Trash'), findsOneWidget);
    expect(tester.state(find.byType(Scaffold).last), same(trash));
  });

  testWidgets('rail labels use the bar colors', (tester) async {
    useLocale(tester, const Locale('en'));
    useSize(tester, const Size(1000, 600));
    await tester.pumpWidget(KeepSiftApp(compress: FakeCompressRepository()));

    final colors = Theme.of(tester.element(find.text('Home'))).colorScheme;
    Color? color(String label) => tester
        .widget<RichText>(
          find.descendant(
            of: find.text(label),
            matching: find.byType(RichText),
          ),
        )
        .text
        .style
        ?.color;
    expect(color('Home'), colors.onSurface);
    expect(color('Trash'), colors.onSurfaceVariant);
  });

  for (final (locale, start) in const [
    (Locale('en'), EdgeInsets.only(left: 48)),
    (Locale('ar'), EdgeInsets.only(right: 48)),
  ]) {
    testWidgets('$locale: only the rail takes the start inset', (tester) async {
      useLocale(tester, locale);
      useSize(tester, const Size(1000, 600));
      tester.view.padding = FakeViewPadding(
        left: start.left,
        right: start.right,
      );
      await tester.pumpWidget(KeepSiftApp(compress: FakeCompressRepository()));

      final content = tester.element(find.byType(IndexedStack));
      expect(MediaQuery.paddingOf(content), EdgeInsets.zero);
    });
  }

  testWidgets('in Arabic the rail is on the right', (tester) async {
    useLocale(tester, const Locale('ar'));
    useSize(tester, const Size(1000, 600));
    await tester.pumpWidget(KeepSiftApp(compress: FakeCompressRepository()));

    expect(tester.getRect(find.byType(NavigationRail)).right, 1000);
  });

  testWidgets('the rail fits a short landscape window at 200% text', (
    tester,
  ) async {
    useLocale(tester, const Locale('de'));
    useSize(tester, const Size(640, 320));
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(KeepSiftApp(compress: FakeCompressRepository()));

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  // Every language: the labels are the narrowest text in the app.
  for (final locale in appLocales()) {
    testWidgets('$locale fits at 200% text on a narrow phone', (tester) async {
      useLocale(tester, locale);
      useSize(tester, const Size(320, 640));
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpWidget(KeepSiftApp(compress: FakeCompressRepository()));
      for (var tab = 0; tab < 3; tab++) {
        await tester.tap(find.byType(NavigationDestination).at(tab));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        final bar = tester.getRect(find.byType(NavigationBar));
        for (final label
            in find
                .descendant(
                  of: find.byType(NavigationBar),
                  matching: find.byType(Text),
                )
                .evaluate()) {
          final box = label.renderObject! as RenderBox;
          final rect = box.localToGlobal(Offset.zero) & box.size;
          expect(bar.expandToInclude(rect), bar);
        }
      }
    });
  }
}
