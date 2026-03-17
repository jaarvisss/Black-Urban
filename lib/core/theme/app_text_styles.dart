import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Headings - Modern Geometric Sans
  static TextStyle h1 = GoogleFonts.inter(
    fontSize: 48,
    fontWeight: FontWeight.w900,
    color: AppColors.black,
    height: 1.1,
    letterSpacing: -1.5,
  );

  static TextStyle h2 = GoogleFonts.inter(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    color: AppColors.black,
    height: 1.2,
    letterSpacing: -0.8,
  );

  static TextStyle h3 = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
    letterSpacing: -0.5,
  );

  //  ns
  static TextStyle bodyLarge = GoogleFonts.outfit(
    fontSize: 16,
    color: AppColors.black,
    height: 1.5,
  );

  static TextStyle bodyMedium = GoogleFonts.outfit(
    fontSize: 14,
    color: AppColors.black,
    height: 1.5,
  );

  static TextStyle button = GoogleFonts.outfit(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );

  static TextStyle navLink = GoogleFonts.outfit(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.mutedGray,
  );
}
