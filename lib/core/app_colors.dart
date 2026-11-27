import 'package:material_ui/material_ui.dart';

/// Design tokens for the app (dark "midnight" palette).
abstract final class AppColors {
  // Surfaces
  static const surface = Color(0xFF0B1326);
  static const low = Color(0xFF131B2E);
  static const lowest = Color(0xFF060E20);
  static const high = Color(0xFF222A3D);
  static const highest = Color(0xFF2D3449);

  // Text
  static const onSurface = Color(0xFFDAE2FD);
  static const onVariant = Color(0xFFC2C6D6);

  // Brand
  static const primary = Color(0xFFADC6FF);
  static const primaryContainer = Color(0xFF4D8EFF);
  static const onPrimary = Color(0xFF002E6A);
  static const secondary = Color(0xFF5DE6FF);
  static const onSecondary = Color(0xFF00363E);
  static const tertiary = Color(0xFF4EDEA3);

  // Lines
  static const outline = Color(0xFF8C909F);
  static const outlineVariant = Color(0xFF424754);
}

extension ColorOpacity on Color {
  /// Shorthand for `withValues(alpha: ...)` (replaces deprecated `withOpacity`).
  Color faded(double opacity) => withValues(alpha: opacity);
}
