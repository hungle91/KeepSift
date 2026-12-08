import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/ui/category_row.dart';
import 'package:material_ui/material_ui.dart';

Future<void> pumpRow(
  WidgetTester tester, {
  required String label,
  required String value,
  double width = 360,
  double textScale = 1,
}) async {
  tester.view.physicalSize = Size(width, 400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: MediaQuery.withClampedTextScaling(
        minScaleFactor: textScale,
        maxScaleFactor: textScale,
        child: Scaffold(
          body: CategoryRow(color: Colors.grey, label: label, value: value),
        ),
      ),
    ),
  );
}

double lineHeight(WidgetTester tester, String text) =>
    tester.getSize(find.text(text)).height;

void main() {
  testWidgets('a short label leaves the value on one line', (tester) async {
    await pumpRow(tester, label: 'Audio', value: 'No access');

    expect(lineHeight(tester, 'No access'), lineHeight(tester, 'Audio'));
  });

  testWidgets('a long label wraps and the value stays on one line', (
    tester,
  ) async {
    const label = 'Apps, system and other files kept on this phone';
    await pumpRow(tester, label: label, value: '112.2 GB');

    expect(
      lineHeight(tester, label),
      greaterThan(lineHeight(tester, '112.2 GB')),
    );
  });

  testWidgets('a value wider than half the row wraps without overflow', (
    tester,
  ) async {
    const value = 'Permission has not been granted';
    await pumpRow(
      tester,
      label: 'Audio',
      value: value,
      width: 320,
      textScale: 2,
    );

    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.text(value)).width, lessThanOrEqualTo(160));
  });
}
