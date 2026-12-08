import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle get h2 => GoogleFonts.cairo(
      fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.text);

  static TextStyle get title => GoogleFonts.cairo(
      fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.text);

  static TextStyle get body =>
      GoogleFonts.cairo(fontSize: 14, color: AppColors.text);

  static TextStyle get muted =>
      GoogleFonts.cairo(fontSize: 13, color: AppColors.muted);

  static TextStyle get button =>
      GoogleFonts.cairo(fontSize: 16, fontWeight: FontWeight.w700);

  static TextStyle get wordmark => GoogleFonts.cormorantGaramond(
      fontSize: 34, fontWeight: FontWeight.w600, color: AppColors.cream);
}