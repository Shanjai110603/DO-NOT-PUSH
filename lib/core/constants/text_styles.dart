import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

/// App text styles
class AppTextStyles {
  // Display - Large titles
  static TextStyle display = GoogleFonts.rubik(
    fontSize: 64,
    fontWeight: FontWeight.w900,
    color: AppColors.textPrimary,
    letterSpacing: -2,
  );

  static TextStyle displayMedium = GoogleFonts.rubik(
    fontSize: 48,
    fontWeight: FontWeight.w800,
    color: AppColors.textPrimary,
    letterSpacing: -1.5,
  );

  // Headings
  static TextStyle h1 = GoogleFonts.rubik(
    fontSize: 36,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static TextStyle h2 = GoogleFonts.rubik(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle h3 = GoogleFonts.rubik(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Body
  static TextStyle body = GoogleFonts.robotoMono(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  static TextStyle bodyLarge = GoogleFonts.robotoMono(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  // Button
  static TextStyle button = GoogleFonts.rubik(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: 1,
  );

  // Timer
  static TextStyle timer = GoogleFonts.robotoMono(
    fontSize: 72,
    fontWeight: FontWeight.w700,
    color: AppColors.accent,
    letterSpacing: -2,
  );

  // Game Over
  static TextStyle gameOver = GoogleFonts.rubik(
    fontSize: 80,
    fontWeight: FontWeight.w900,
    color: AppColors.error,
    letterSpacing: -3,
  );

  // Distraction text
  static TextStyle distraction = GoogleFonts.rubik(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
}
