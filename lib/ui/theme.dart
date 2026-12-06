import 'package:material_ui/material_ui.dart';

// DESIGN_TOKENS. Type scale and component radii are the Material 3 defaults.
abstract final class Space {
  static const s4 = 4.0, s8 = 8.0, s16 = 16.0, s24 = 24.0;
}

abstract final class Radii {
  static const xs = 4.0, sm = 8.0, md = 12.0, xl = 28.0, full = 9999.0;
}

/// Category colors (DESIGN_SYSTEM §2.1).
class CategoryColors extends ThemeExtension<CategoryColors> {
  const CategoryColors({
    required this.image,
    required this.video,
    required this.audio,
    required this.other,
    required this.free,
  });

  final Color image, video, audio, other, free;

  @override
  CategoryColors copyWith({
    Color? image,
    Color? video,
    Color? audio,
    Color? other,
    Color? free,
  }) => CategoryColors(
    image: image ?? this.image,
    video: video ?? this.video,
    audio: audio ?? this.audio,
    other: other ?? this.other,
    free: free ?? this.free,
  );

  @override
  CategoryColors lerp(CategoryColors? to, double t) => to == null
      ? this
      : CategoryColors(
          image: Color.lerp(image, to.image, t)!,
          video: Color.lerp(video, to.video, t)!,
          audio: Color.lerp(audio, to.audio, t)!,
          other: Color.lerp(other, to.other, t)!,
          free: Color.lerp(free, to.free, t)!,
        );
}

ThemeData appTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: Colors.indigo,
    brightness: brightness,
  );
  final light = brightness == Brightness.light;
  return ThemeData(
    colorScheme: scheme,
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: scheme.surfaceContainer,
    ),
    extensions: [
      CategoryColors(
        image: scheme.primary,
        // Tertiary hue at fixed tones, not a scheme role.
        video: const Color(0xffe6bad7),
        audio: Color(light ? 0xff5d3c55 : 0xff906b85),
        other: light ? scheme.outlineVariant : scheme.outline,
        free: light
            ? scheme.surfaceContainerHigh
            : scheme.surfaceContainerHighest,
      ),
    ],
  );
}
