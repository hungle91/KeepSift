import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/main.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/fake_compress.dart';

final otherRow = find.text('Apps, system and other');
final sheetTitle = find.textContaining('Apps, system and other ·');
final bothWarning = find.text(
  'It still includes photos and audio the app is not allowed to see.',
);
final photosWarning = find.text(
  'It still includes photos and videos the app is not allowed to see.',
);
final audioWarning = find.text(
  'It still includes audio the app is not allowed to see.',
);
final anyWarning = find.textContaining('It still includes');
final sheet = find.byType(BottomSheet);
final allowAll = find.descendant(
  of: sheet,
  matching: find.widgetWithText(TextButton, 'Allow all'),
);
final gotIt = find.descendant(
  of: sheet,
  matching: find.widgetWithText(OutlinedButton, 'Got it'),
);

Future<void> pumpHome(
  WidgetTester tester,
  FakePermissions permissions, {
  StorageSummary? summary,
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
      storage: FakeStorage(summary ?? sampleSummary()),
      scan: FakeScanRepository(),
      permissions: permissions,
    ),
  );
  await tester.pump();
  await tester.pump();
}

Future<void> openSheet(WidgetTester tester) async {
  await tester.tap(otherRow);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('tapping Other opens the sheet with total, scope and reason', (
    tester,
  ) async {
    await pumpHome(tester, FakePermissions());
    await openSheet(tester);

    expect(sheetTitle, findsOneWidget);
    expect(find.text('Apps and their data'), findsOneWidget);
    expect(find.text('The operating system'), findsOneWidget);
    expect(find.text('Documents and other files'), findsOneWidget);
    expect(
      find.text('KeepSift does not ask for permission to list this part.'),
      findsOneWidget,
    );
    expect(gotIt, findsOneWidget);
  });

  testWidgets('full access and audio granted: no warning, no Allow all', (
    tester,
  ) async {
    await pumpHome(tester, FakePermissions());
    await openSheet(tester);

    expect(anyWarning, findsNothing);
    expect(allowAll, findsNothing);
  });

  testWidgets('limited access: photo warning and Allow all asks again', (
    tester,
  ) async {
    final permissions = FakePermissions()..mediaState = MediaPermission.limited;
    await pumpHome(tester, permissions);
    await openSheet(tester);

    expect(photosWarning, findsOneWidget);
    expect(anyWarning, findsOneWidget);
    await tester.tap(allowAll);
    await tester.pumpAndSettle();

    expect(permissions.mediaRequests, 1);
  });

  testWidgets('audio not granted: audio warning only, no Allow all', (
    tester,
  ) async {
    await pumpHome(
      tester,
      FakePermissions(),
      summary: sampleSummary(audio: null),
    );
    await openSheet(tester);

    expect(audioWarning, findsOneWidget);
    expect(anyWarning, findsOneWidget);
    expect(allowAll, findsNothing);
  });

  testWidgets('limited access and audio not granted: warning names both', (
    tester,
  ) async {
    await pumpHome(
      tester,
      FakePermissions()..mediaState = MediaPermission.limited,
      summary: sampleSummary(audio: null),
    );
    await openSheet(tester);

    expect(bothWarning, findsOneWidget);
    expect(allowAll, findsOneWidget);
  });

  testWidgets('Got it closes the sheet', (tester) async {
    await pumpHome(tester, FakePermissions());
    await openSheet(tester);

    await tester.tap(gotIt);
    await tester.pumpAndSettle();

    expect(sheetTitle, findsNothing);
  });

  testWidgets('tapping the scrim closes the sheet', (tester) async {
    await pumpHome(tester, FakePermissions());
    await openSheet(tester);

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(sheetTitle, findsNothing);
  });

  testWidgets('200% text: sheet scrolls and Got it stays reachable', (
    tester,
  ) async {
    await pumpHome(
      tester,
      FakePermissions()..mediaState = MediaPermission.limited,
      textScale: 2,
    );
    await tester.scrollUntilVisible(
      otherRow,
      100,
      scrollable: find.descendant(
        of: find.byType(CustomScrollView),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -200));
    await tester.pump();
    await openSheet(tester);

    expect(find.byType(SingleChildScrollView), findsWidgets);
    await tester.ensureVisible(gotIt);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Arabic at 200%: sheet scrolls, no layout errors', (
    tester,
  ) async {
    await pumpHome(
      tester,
      FakePermissions()..mediaState = MediaPermission.limited,
      locale: const Locale('ar'),
      textScale: 2,
    );
    await tester.scrollUntilVisible(
      find.byIcon(Icons.info_outlined),
      100,
      scrollable: find.descendant(
        of: find.byType(CustomScrollView),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.ensureVisible(find.byIcon(Icons.info_outlined));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.info_outlined));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(SingleChildScrollView), findsWidgets);
    await tester.ensureVisible(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.byType(OutlinedButton),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Arabic: sheet opens without layout errors', (tester) async {
    await pumpHome(
      tester,
      FakePermissions()..mediaState = MediaPermission.limited,
      locale: const Locale('ar'),
    );
    await tester.tap(find.byIcon(Icons.info_outlined));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(BottomSheet), findsOneWidget);
  });
}
