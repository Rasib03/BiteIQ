import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';

abstract class AppTextStyles {
  // Headings
  static TextStyle displayLarge({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontDisplayLG,
    fontWeight: FontWeight.w800,
    color: color ?? AppColors.textPrimaryLight,
    letterSpacing: -0.5,
  );

  static TextStyle displayMedium({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontDisplay,
    fontWeight: FontWeight.w700,
    color: color ?? AppColors.textPrimaryLight,
    letterSpacing: -0.5,
  );

  static TextStyle headlineLarge({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontXXXL,
    fontWeight: FontWeight.w700,
    color: color ?? AppColors.textPrimaryLight,
    letterSpacing: -0.3,
  );

  static TextStyle headlineMedium({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontXXL,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.textPrimaryLight,
    letterSpacing: -0.2,
  );

  static TextStyle headlineSmall({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontXL,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.textPrimaryLight,
  );

  // Body
  static TextStyle bodyLarge({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontMD,
    fontWeight: FontWeight.w400,
    color: color ?? AppColors.textPrimaryLight,
    height: 1.6,
  );

  static TextStyle bodyMedium({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontDefault,
    fontWeight: FontWeight.w400,
    color: color ?? AppColors.textPrimaryLight,
    height: 1.5,
  );

  static TextStyle bodySmall({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontSM,
    fontWeight: FontWeight.w400,
    color: color ?? AppColors.textSecondaryLight,
    height: 1.5,
  );

  // Labels
  static TextStyle labelLarge({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontMD,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.textPrimaryLight,
    letterSpacing: 0.1,
  );

  static TextStyle labelMedium({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontDefault,
    fontWeight: FontWeight.w500,
    color: color ?? AppColors.textPrimaryLight,
  );

  static TextStyle labelSmall({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontXS,
    fontWeight: FontWeight.w500,
    color: color ?? AppColors.textSecondaryLight,
    letterSpacing: 0.2,
  );

  // Button
  static TextStyle buttonPrimary({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontMD,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.white,
    letterSpacing: 0.3,
  );

  static TextStyle buttonSecondary({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontMD,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.primary,
    letterSpacing: 0.3,
  );

  // Input
  static TextStyle inputText({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontDefault,
    fontWeight: FontWeight.w400,
    color: color ?? AppColors.textPrimaryLight,
  );

  static TextStyle inputHint({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontDefault,
    fontWeight: FontWeight.w400,
    color: color ?? AppColors.grey400,
  );

  static TextStyle inputLabel({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontSM,
    fontWeight: FontWeight.w500,
    color: color ?? AppColors.grey600,
  );

  // Links
  static TextStyle link({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontDefault,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.primary,
    decoration: TextDecoration.none,
  );

  static TextStyle caption({Color? color}) => GoogleFonts.inter(
    fontSize: AppDimensions.fontXS,
    fontWeight: FontWeight.w400,
    color: color ?? AppColors.textSecondaryLight,
    height: 1.4,
  );
}
