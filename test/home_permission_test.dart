import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/storage_ruler.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/fake_compress.dart';

const noAccessTitle = 'No access to photos';
const audioNote =
    'Audio access is not allowed, so this part is counted in “Apps, system and other”.';
final allow = find.widgetWithText(FilledButton, 'Allow access');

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
      storage: FakeStorage(summary),
      scan: FakeScanRepository(),
      permissions: permissions,
    ),
  );
  await tester.pump();
  await tester.pump();
}

class _PendingPermissions extends FakePermissions {
  @override
  Future<MediaPermission> media() => Completer<MediaPermission>().future;
}

void main() {
  testWidgets('access not known yet: no Scan button, categories stay', (
    tester,
  ) async {
    await pumpHome(tester, _PendingPermissions());

    expect(find.widgetWithText(FilledButton, 'Scan'), findsNothing);
    expect(find.text('Photos'), findsOneWidget);
  });

  testWidgets('access read failed: Allow shows instead of Scan', (
    tester,
  ) async {
    await pumpHome(tester, FakePermissions()..failReads = true);

    expect(find.text(noAccessTitle), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Scan'), findsNothing);
  });

  for (final state in [
    MediaPermission.denied,
    MediaPermission.permanentlyDenied,
  ]) {
    testWidgets('$state: totals and state view replace categories and Scan', (
      tester,
    ) async {
      await pumpHome(tester, FakePermissions()..mediaState = state);

      expect(find.textContaining('free'), findsOneWidget);
      expect(find.text(noAccessTitle), findsOneWidget);
      expect(allow, findsOneWidget);
      expect(find.byType(StorageRuler), findsNothing);
      expect(find.text('Photos'), findsNothing);
      expect(find.widgetWithText(FilledButton, 'Scan'), findsNothing);
    });
  }

  testWidgets('granting refreshes Home to the full view', (tester) async {
    final permissions = FakePermissions()..mediaState = MediaPermission.denied;
    await pumpHome(tester, permissions);

    await tester.tap(allow);
    await tester.pump();
    await tester.pump();

    expect(permissions.mediaRequests, 1);
    expect(find.text(noAccessTitle), findsNothing);
    expect(find.byType(StorageRuler), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Scan'), findsOneWidget);
  });

  testWidgets('permanently denied: the button opens app settings', (
    tester,
  ) async {
    final permissions = FakePermissions()
      ..mediaState = MediaPermission.permanentlyDenied;
    await pumpHome(tester, permissions);

    await tester.tap(allow);
    await tester.pump();

    expect(permissions.settingsOpened, 1);
  });

  testWidgets('no audio access: row says so and the note explains', (
    tester,
  ) async {
    await pumpHome(
      tester,
      FakePermissions()..mediaState = MediaPermission.limited,
      summary: sampleSummary(audio: null),
    );

    await tester.pump();
    expect(find.text('Not allowed'), findsOneWidget);
    await tester.scrollUntilVisible(find.text(audioNote), 100);
    expect(find.text(audioNote), findsOneWidget);
  });

  testWidgets('audio access granted: no note', (tester) async {
    await pumpHome(
      tester,
      FakePermissions()..mediaState = MediaPermission.granted,
    );

    expect(find.text(audioNote), findsNothing);
  });

  testWidgets('Arabic at 200% text scale lays out without overflow', (
    tester,
  ) async {
    await pumpHome(
      tester,
      FakePermissions()..mediaState = MediaPermission.denied,
      locale: const Locale('ar'),
      textScale: 2,
    );

    expect(tester.takeException(), isNull);
    expect(find.byType(FilledButton), findsOneWidget);
  });
}
