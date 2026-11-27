import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography helpers. Parameters: [w] weight, [c] color, [h] line-height, [ls] letter-spacing.
abstract final class AppText {
  static TextStyle inter(
    double size, {
    FontWeight w = FontWeight.w400,
    Color c = AppColors.onSurface,
    double? h,
    double? ls,
  }) =>
      GoogleFonts.inter(
        fontSize: size,
        fontWeight: w,
        color: c,
        height: h,
        letterSpacing: ls,
      );

  static TextStyle mono(
    double size, {
    FontWeight w = FontWeight.w500,
    Color c = AppColors.onVariant,
    double? ls,
  }) =>
      GoogleFonts.jetBrainsMono(
        fontSize: size,
        fontWeight: w,
        color: c,
        letterSpacing: ls,
      );
}
