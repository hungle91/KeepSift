import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/main.dart';
import 'package:keepsift/ui/theme.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_compress.dart';

List<int> roles(ColorScheme c) => [
  c.primary,
  c.onPrimary,
  c.primaryContainer,
  c.onPrimaryContainer,
  c.secondary,
  c.onSecondary,
  c.secondaryContainer,
  c.onSecondaryContainer,
  c.tertiary,
  c.onTertiary,
  c.tertiaryContainer,
  c.onTertiaryContainer,
  c.error,
  c.onError,
  c.errorContainer,
  c.onErrorContainer,
  c.surface,
  c.onSurface,
  c.onSurfaceVariant,
  c.surfaceContainerLowest,
  c.surfaceContainerLow,
  c.surfaceContainer,
  c.surfaceContainerHigh,
  c.surfaceContainerHighest,
  c.outline,
  c.outlineVariant,
  c.inverseSurface,
  c.onInverseSurface,
  c.inversePrimary,
].map((color) => color.toARGB32() & 0xffffff).toList();

// DESIGN_TOKENS color table, same order as roles().
const light = [
  0x515b92,
  0xffffff,
  0xdee0ff,
  0x394379,
  0x5b5d72,
  0xffffff,
  0xe0e1f9,
  0x434659,
  0x77536d,
  0xffffff,
  0xffd7f1,
  0x5d3c55,
  0xba1a1a,
  0xffffff,
  0xffdad6,
  0x93000a,
  0xfbf8ff,
  0x1b1b21,
  0x46464f,
  0xffffff,
  0xf5f2fa,
  0xefedf4,
  0xe9e7ef,
  0xe4e1e9,
  0x767680,
  0xc7c5d0,
  0x303036,
  0xf2eff7,
  0xbac3ff,
];
const dark = [
  0xbac3ff,
  0x222c61,
  0x394379,
  0xdee0ff,
  0xc3c5dd,
  0x2d2f42,
  0x434659,
  0xe0e1f9,
  0xe6bad7,
  0x44263d,
  0x5d3c55,
  0xffd7f1,
  0xffb4ab,
  0x690005,
  0x93000a,
  0xffdad6,
  0x121318,
  0xe4e1e9,
  0xc7c5d0,
  0x0d0e13,
  0x1b1b21,
  0x1f1f25,
  0x29292f,
  0x34343a,
  0x90909a,
  0x46464f,
  0xe4e1e9,
  0x303036,
  0x515b92,
];

void main() {
  testWidgets('type scale matches DESIGN_TOKENS', (tester) async {
    await tester.pumpWidget(KeepSiftApp(compress: FakeCompressRepository()));
    final t = Theme.of(tester.element(find.byType(IndexedStack))).textTheme;

    // size, line height, weight, letter spacing
    for (final (style, size, line, weight, spacing) in [
      (t.displayLarge, 57, 64, 400, -0.25),
      (t.displayMedium, 45, 52, 400, 0),
      (t.displaySmall, 36, 44, 400, 0),
      (t.headlineLarge, 32, 40, 400, 0),
      (t.headlineMedium, 28, 36, 400, 0),
      (t.headlineSmall, 24, 32, 400, 0),
      (t.titleLarge, 22, 28, 400, 0),
      (t.titleMedium, 16, 24, 500, 0.15),
      (t.titleSmall, 14, 20, 500, 0.1),
      (t.bodyLarge, 16, 24, 400, 0.5),
      (t.bodyMedium, 14, 20, 400, 0.25),
      (t.bodySmall, 12, 16, 400, 0.4),
      (t.labelLarge, 14, 20, 500, 0.1),
      (t.labelMedium, 12, 16, 500, 0.5),
      (t.labelSmall, 11, 16, 500, 0.5),
    ]) {
      expect(style!.fontSize, size);
      expect(style.fontSize! * style.height!, closeTo(line, 0.5));
      expect(style.fontWeight!.value, weight);
      expect(style.letterSpacing, spacing);
    }
  });

  for (final (brightness, expected, categories) in [
    (
      Brightness.light,
      light,
      [0x515b92, 0xe6bad7, 0x5d3c55, 0xc7c5d0, 0xe9e7ef],
    ),
    (Brightness.dark, dark, [0xbac3ff, 0xe6bad7, 0x906b85, 0x90909a, 0x34343a]),
  ]) {
    testWidgets('follows the system into ${brightness.name} tokens', (
      tester,
    ) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await tester.pumpWidget(KeepSiftApp(compress: FakeCompressRepository()));
      final theme = Theme.of(tester.element(find.byType(IndexedStack)));

      expect(roles(theme.colorScheme), expected);
      final c = theme.extension<CategoryColors>()!;
      expect(
        [
          c.image,
          c.video,
          c.audio,
          c.other,
          c.free,
        ].map((color) => color.toARGB32() & 0xffffff),
        categories,
      );
      expect(
        theme.navigationRailTheme.backgroundColor,
        theme.colorScheme.surfaceContainer,
      );
    });
  }
}
