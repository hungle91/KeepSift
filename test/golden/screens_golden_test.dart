import 'dart:typed_data';

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/entitlement_repository.dart';
import 'package:keepsift/logic/entitlement_view_model.dart';
import 'package:keepsift/ui/storage_ruler.dart';
import 'package:keepsift/ui/what_if_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../cleanup_screen_test.dart' show trash;
import '../compress_run_screen_test.dart' as run;
import '../group_screen_test.dart' show openGroup;
import '../home_screen_test.dart' show pumpHome;
import '../pro_screen_test.dart' as pro;
import '../results_screen_test.dart' show openResults, threeGroups;
import '../similar_scan_test.dart' show openSimilar;
import '../support/fake_billing.dart';
import '../support/fake_cleanup.dart';
import '../support/fake_compress.dart';
import '../support/fake_permissions.dart';
import '../support/fake_scan.dart';
import '../support/fake_storage.dart';
import '../trash_screen_test.dart' show openTrash, trashed;

/// SYSTEM_DESIGN §16.8: the main screens in the eight locales that stress
/// layout, at the normal text size and at 200%. Text is the test font (a box
/// per character, wider than any real font), so a screen that fits here also
/// fits with a real one; the checks are the pictures and "no overflow".
const _locales = [
  Locale('en'),
  Locale('de'),
  Locale('ru'),
  Locale('ar'),
  Locale('ja'),
  Locale('th'),
  Locale('hi'),
  Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant', countryCode: 'TW'),
];

const _size = Size(360, 760);

/// Windows and Linux render the same screen up to 2.3% of the pixels apart
/// (measured on CI), so the pictures catch a moved block, not a one-pixel
/// shift; the overflow check and the RTL checks catch the rest.
const _tolerance = 0.03;

class _TolerantComparator extends LocalFileComparator {
  _TolerantComparator(super.testFile);

  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final result = await GoldenFileComparator.compareLists(
      imageBytes,
      await getGoldenBytes(golden),
    );
    if (result.passed || result.diffPercent <= _tolerance) return true;
    throw FlutterError(await generateFailureOutput(result, golden, basedir));
  }
}

String _tag(Locale l) => [
  l.languageCode,
  if (l.scriptCode != null) l.scriptCode,
  if (l.countryCode != null) l.countryCode,
].join('_');

/// The app is opened in English, where the helpers know their way around, then
/// switched: the screen under test stays on screen.
Future<void> _restyle(WidgetTester tester, Locale locale, double scale) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpAndSettle();
}

typedef _Open = Future<void> Function(WidgetTester tester);

Future<void> _openHome(WidgetTester tester) => pumpHome(
  tester,
  FakeStorage(),
  size: _size,
  scan: FakeScanRepository(stored: threeGroups()),
);

Future<void> _openResults(WidgetTester tester) =>
    openResults(tester, size: _size);

Future<void> _openSimilar(WidgetTester tester) =>
    openSimilar(tester, size: _size);

Future<void> _openGroup(WidgetTester tester) async {
  tester.view.physicalSize = _size;
  await openGroup(tester);
}

Future<void> _openCleanup(WidgetTester tester) async {
  await openResults(tester, size: _size);
  await trash(tester);
  await tester.pumpAndSettle();
}

Future<void> _openTrash(WidgetTester tester) async {
  await openTrash(
    tester,
    size: _size,
    cleanup: FakeCleanupRepository()
      ..trashContents = [
        trashed(1, size: 1300000, days: 2, name: 'Screenshot_88.png'),
        trashed(2, size: 6200000, days: 26, name: 'IMG_2041.jpg'),
        trashed(3, size: 84000000, days: 14, kind: CategoryKind.video),
      ],
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('Select all'));
  await tester.pumpAndSettle();
}

Future<void> _openPro(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  pro.billing = FakeBilling();
  pro.play = FakePlayPurchases();
  pro.model = EntitlementViewModel(
    EntitlementRepository(pro.billing, pro.play, prefs),
  );
  addTearDown(pro.model.dispose);
  await pro.openPro(tester);
  tester.view.physicalSize = _size;
  await tester.pumpAndSettle();
}

Future<void> _openCompressResult(WidgetTester tester) async {
  run.compress = FakeCompressRepository()..photos = photoList(3);
  run.cleanup = FakeCleanupRepository();
  run.permissions = FakePermissions();
  await run.openRun(tester, size: _size);
  await run.end(
    tester,
    finished([
      samplePair(1, before: 60000000, after: 25000000),
      samplePair(2, before: 36000000, after: 16000000),
    ]),
  );
}

final _screens = <String, _Open>{
  'S02_home': _openHome,
  'S04_results': _openResults,
  'S04_similar': _openSimilar,
  'S05_group': _openGroup,
  'S09_cleanup': _openCleanup,
  'S10_trash': _openTrash,
  'S13_compress_result': _openCompressResult,
  'S16_pro': _openPro,
};

void main() {
  final base = goldenFileComparator as LocalFileComparator;
  goldenFileComparator = _TolerantComparator(
    base.basedir.resolve('screens_golden_test.dart'),
  );

  for (final MapEntry(key: screen, value: open) in _screens.entries) {
    for (final locale in _locales) {
      for (final scale in const [1.0, 2.0]) {
        final name = '${screen}_${_tag(locale)}_${scale == 1 ? '1x' : '2x'}';
        testWidgets(name, (tester) async {
          await open(tester);
          await _restyle(tester, locale, scale);

          expect(tester.takeException(), isNull);
          await expectLater(
            find.byType(MaterialApp),
            matchesGoldenFile('goldens/$name.png'),
          );
        });
      }
    }
  }

  group('Arabic is mirrored', () {
    const ar = Locale('ar');

    Future<void> mirrored(WidgetTester tester, _Open open) async {
      await open(tester);
      await _restyle(tester, ar, 1);
    }

    testWidgets('S02: the storage bar starts at the right', (tester) async {
      await mirrored(tester, _openHome);
      final ruler = tester.getRect(find.byType(StorageRuler));

      expect(
        Directionality.of(tester.element(find.byType(StorageRuler))),
        TextDirection.rtl,
      );
      final firstSegment = tester.getRect(
        find
            .descendant(
              of: find.byType(StorageRuler),
              matching: find.byType(ColoredBox),
            )
            .first,
      );
      expect(firstSegment.right, closeTo(ruler.right, 1));
    });

    testWidgets('S10: the What-if bar text runs right to left', (tester) async {
      await mirrored(tester, _openTrash);
      final text = find
          .descendant(of: find.byType(WhatIfBar), matching: find.byType(Text))
          .first;

      expect(
        tester.renderObject<RenderParagraph>(text).textDirection,
        TextDirection.rtl,
      );
    });
  });
}
