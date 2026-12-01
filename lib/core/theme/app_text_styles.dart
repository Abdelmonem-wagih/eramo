import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Arabic-friendly text styles built on Cairo, matching the design's
/// clean geometric look.
class AppTextStyles {
  AppTextStyles._();

  static TextStyle _base(double size, FontWeight weight, Color color) {
    return GoogleFonts.cairo(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: 1.35,
    );
  }

  static TextStyle get h1 => _base(22, FontWeight.w700, AppColors.textPrimary);
  static TextStyle get h2 => _base(18, FontWeight.w700, AppColors.textPrimary);
  static TextStyle get sectionTitle =>
      _base(16, FontWeight.w700, AppColors.textPrimary);

  static TextStyle get body => _base(14, FontWeight.w500, AppColors.textPrimary);
  static TextStyle get bodySecondary =>
      _base(13, FontWeight.w500, AppColors.textSecondary);

  static TextStyle get caption =>
      _base(12, FontWeight.w500, AppColors.textSecondary);
  static TextStyle get captionMuted =>
      _base(11, FontWeight.w500, AppColors.textMuted);

  static TextStyle get price => _base(17, FontWeight.w800, AppColors.textPrimary);
  static TextStyle get link => _base(13, FontWeight.w700, AppColors.primary);

  static TextStyle get button => _base(14, FontWeight.w700, Colors.white);
}
