import 'package:material_ui/material_ui.dart';

/// Color tokens matching `design/DESIGN.md` and `design/tailwind.config.js`
/// (El Safy Gym — Crimson Red, Charcoal/Black, and Silver).
abstract final class AppColors {
  static const Color accent = Color(0xFFD71920);
  static const Color onAccent = Color(0xFFFFFFFF);
  static const Color silver = Color(0xFFC9CCD1);

  static const Color success = Color(0xFF22C55E);
  static const Color onSuccess = Color(0xFF052E16);

  static const Color warning = Color(0xFFF59E0B);
  static const Color onWarning = Color(0xFF451A03);

  static const Color danger = Color(0xFFEF4444);
  static const Color onDanger = Color(0xFFFFFFFF);

  // Light palette (WCAG AA compliant)
  static const Color lightPrimary = Color(0xFFB51218);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightPrimaryContainer = Color(0xFFD71920);
  static const Color lightOnPrimaryContainer = Color(0xFFFFFFFF);
  static const Color lightSecondary = Color(0xFFB51218);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);
  static const Color lightSecondaryContainer = Color(0xFFFDE8E9);
  static const Color lightOnSecondaryContainer = Color(0xFF5F080C);
  static const Color lightTertiary = Color(0xFF446279);
  static const Color lightOnTertiary = Color(0xFFFFFFFF);
  static const Color lightTertiaryContainer = Color(0xFFC4E3FF);
  static const Color lightOnTertiaryContainer = Color(0xFF001E30);
  static const Color lightError = Color(0xFFB91C1C);
  static const Color lightOnError = Color(0xFFFFFFFF);
  static const Color lightErrorContainer = Color(0xFFFEE2E2);
  static const Color lightOnErrorContainer = Color(0xFF450A0A);
  static const Color lightBackground = Color(0xFFF5F5F6);
  static const Color lightOnBackground = Color(0xFF121214);
  static const Color lightSurface = Color(0xFFF5F5F6);
  static const Color lightSurfaceDim = Color(0xFFE1E2E5);
  static const Color lightSurfaceBright = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerLow = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainer = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerHigh = Color(0xFFF5F5F6);
  static const Color lightSurfaceContainerHighest = Color(0xFFE1E2E5);
  static const Color lightOnSurface = Color(0xFF121214);
  static const Color lightSurfaceVariant = Color(0xFFE1E2E5);
  static const Color lightOnSurfaceVariant = Color(0xFF55575D);
  static const Color lightOutline = Color(0xFF8A8D94);
  static const Color lightOutlineVariant = Color(0xFFE1E2E5);
  static const Color lightInverseSurface = Color(0xFF1A1A1D);
  static const Color lightInverseOnSurface = Color(0xFFFFFFFF);
  static const Color lightInversePrimary = Color(0xFFFF5A5F);

  // Light semantic status (WCAG AA on #FFFFFF / #F5F5F6)
  static const Color lightSuccess = Color(0xFF15803D);
  static const Color lightWarning = Color(0xFFB45309);
  static const Color lightDanger = Color(0xFFB91C1C);

  // Dark palette (default primary experience)
  static const Color darkPrimary = Color(0xFFFF5A5F);
  static const Color darkOnPrimary = Color(0xFFFFFFFF);
  static const Color darkPrimaryContainer = Color(0xFFD71920);
  static const Color darkOnPrimaryContainer = Color(0xFFFFFFFF);
  static const Color darkSecondary = Color(0xFFFF5A5F);
  static const Color darkOnSecondary = Color(0xFFFFFFFF);
  static const Color darkSecondaryContainer = Color(0xFF3B1114);
  static const Color darkOnSecondaryContainer = Color(0xFFFFDAD9);
  static const Color darkTertiary = Color(0xFF94B3CE);
  static const Color darkOnTertiary = Color(0xFF001E30);
  static const Color darkTertiaryContainer = Color(0xFF2C4A60);
  static const Color darkOnTertiaryContainer = Color(0xFFE6F2FF);
  static const Color darkError = Color(0xFFFF6B6B);
  static const Color darkOnError = Color(0xFF450A0A);
  static const Color darkErrorContainer = Color(0xFF7F1D1D);
  static const Color darkOnErrorContainer = Color(0xFFFEE2E2);
  static const Color darkBackground = Color(0xFF0E0E10);
  static const Color darkOnBackground = Color(0xFFFFFFFF);
  static const Color darkSurface = Color(0xFF0E0E10);
  static const Color darkSurfaceDim = Color(0xFF09090B);
  static const Color darkSurfaceBright = Color(0xFF2E2E33);
  static const Color darkSurfaceContainerLowest = Color(0xFF09090B);
  static const Color darkSurfaceContainerLow = Color(0xFF1A1A1D);
  static const Color darkSurfaceContainer = Color(0xFF1A1A1D);
  static const Color darkSurfaceContainerHigh = Color(0xFF242429);
  static const Color darkSurfaceContainerHighest = Color(0xFF2E2E33);
  static const Color darkOnSurface = Color(0xFFFFFFFF);
  static const Color darkSurfaceVariant = Color(0xFF2E2E33);
  static const Color darkOnSurfaceVariant = Color(0xFFB8BABF);
  static const Color darkOutline = Color(0xFF6E7078);
  static const Color darkOutlineVariant = Color(0xFF2E2E33);
  static const Color darkInverseSurface = Color(0xFFFFFFFF);
  static const Color darkInverseOnSurface = Color(0xFF121214);
  static const Color darkInversePrimary = Color(0xFFB51218);
}
