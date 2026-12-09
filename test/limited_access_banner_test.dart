import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/main.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_permissions.dart';
import 'support/fake_scan.dart';
import 'support/fake_storage.dart';
import 'support/fake_compress.dart';

const message =
    'You only allowed some photos. Figures and scan results are incomplete.';
final allowAll = find.widgetWithText(TextButton, 'Allow all');

Future<void> pumpHome(
  WidgetTester tester,
  FakePermissions permissions, {
  Locale locale = const Locale('en'),
  double textScale = 1,
  Size size = const Size(400, 800),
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
      compress: FakeCompressRepository(),
      storage: FakeStorage(),
      scan: FakeScanRepository(),
      permissions: permissions,
    ),
  );
  await tester.pump();
  await tester.pump();
}

void main() {
  for (final state in [
    MediaPermission.granted,
    MediaPermission.denied,
    MediaPermission.permanentlyDenied,
  ]) {
    testWidgets('no banner when access is $state', (tester) async {
      await pumpHome(tester, FakePermissions()..mediaState = state);

      expect(find.text(message), findsNothing);
      expect(allowAll, findsNothing);
    });
  }

  testWidgets('limited: banner on top, Allow all asks again and goes away', (
    tester,
  ) async {
    final permissions = FakePermissions()..mediaState = MediaPermission.limited;
    await pumpHome(tester, permissions);

    expect(find.text(message), findsOneWidget);
    expect(
      tester.getTopLeft(find.text(message)).dy,
      lessThan(tester.getTopLeft(find.textContaining('free')).dy),
    );

    await tester.tap(allowAll);
    await tester.pump();
    await tester.pump();

    expect(permissions.mediaRequests, 1);
    expect(find.text(message), findsNothing);
    expect(allowAll, findsNothing);
  });

  testWidgets('still limited after the dialog: banner stays', (tester) async {
    final permissions = FakePermissions()
      ..mediaState = MediaPermission.limited
      ..afterMediaRequest = MediaPermission.limited;
    await pumpHome(tester, permissions);

    await tester.tap(allowAll);
    await tester.pump();
    await tester.pump();

    expect(permissions.mediaRequests, 1);
    expect(find.text(message), findsOneWidget);
  });

  testWidgets('Arabic: message sits at the right edge', (tester) async {
    await pumpHome(
      tester,
      FakePermissions()..mediaState = MediaPermission.limited,
      locale: const Locale('ar'),
    );

    final text = find.textContaining('سمحت');
    expect(text, findsOneWidget);
    expect(tester.getTopRight(text).dx, greaterThan(300));
  });

  testWidgets('fits at 200% text on a small phone', (tester) async {
    await pumpHome(
      tester,
      FakePermissions()..mediaState = MediaPermission.limited,
      textScale: 2,
      size: const Size(320, 640),
    );

    expect(tester.takeException(), isNull);
    expect(allowAll, findsOneWidget);
  });
}
