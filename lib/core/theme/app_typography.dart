import 'package:material_ui/material_ui.dart';

/// Typography tokens matching `design/DESIGN.md` (bundled Cairo for UI,
/// SourceCodePro with Cairo fallback for codes/timers).
abstract final class AppTypography {
  static const String uiFontFamily = 'Cairo';
  static const String monoFontFamily = 'SourceCodePro';
  static const List<String> monoFallback = ['Cairo'];

  static TextTheme textTheme(Color onSurface, Color onSurfaceVariant) {
    return TextTheme(
      displayLarge: TextStyle(
        fontFamily: uiFontFamily,
        fontSize: 32,
        fontWeight: FontWeight.w800,
        height: 38 / 32,
        letterSpacing: -0.25,
        color: onSurface,
      ),
      headlineLarge: TextStyle(
        fontFamily: uiFontFamily,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 32 / 24,
        letterSpacing: -0.2,
        color: onSurface,
      ),
      headlineMedium: TextStyle(
        fontFamily: uiFontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 28 / 20,
        letterSpacing: -0.1,
        color: onSurface,
      ),
      headlineSmall: TextStyle(
        fontFamily: uiFontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        height: 26 / 18,
        letterSpacing: 0,
        color: onSurface,
      ),
      titleLarge: TextStyle(
        fontFamily: uiFontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        height: 24 / 18,
        letterSpacing: 0,
        color: onSurface,
      ),
      titleMedium: TextStyle(
        fontFamily: uiFontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 24 / 16,
        letterSpacing: 0,
        color: onSurface,
      ),
      bodyLarge: TextStyle(
        fontFamily: uiFontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24 / 16,
        letterSpacing: 0,
        color: onSurface,
      ),
      bodyMedium: TextStyle(
        fontFamily: uiFontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 20 / 14,
        letterSpacing: 0,
        color: onSurfaceVariant,
      ),
      bodySmall: TextStyle(
        fontFamily: uiFontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 18 / 12,
        letterSpacing: 0,
        color: onSurfaceVariant,
      ),
      labelLarge: TextStyle(
        fontFamily: uiFontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 20 / 14,
        letterSpacing: 0.1,
        color: onSurface,
      ),
      labelMedium: TextStyle(
        fontFamily: uiFontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 16 / 12,
        letterSpacing: 0.2,
        color: onSurface,
      ),
      labelSmall: TextStyle(
        fontFamily: uiFontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 14 / 12,
        letterSpacing: 0.3,
        color: onSurfaceVariant,
      ),
    );
  }

  static TextStyle monoLarge(Color color) {
    return TextStyle(
      fontFamily: monoFontFamily,
      fontFamilyFallback: monoFallback,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 32 / 24,
      letterSpacing: 2,
      color: color,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  static TextStyle monoMedium(Color color) {
    return TextStyle(
      fontFamily: monoFontFamily,
      fontFamilyFallback: monoFallback,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      height: 20 / 14,
      letterSpacing: 0.5,
      color: color,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }
}
