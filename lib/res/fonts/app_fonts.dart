import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../colors/app_colors.dart';

class AppFonts {
  // Default Font Families
  static TextStyle lexend({
    Color color = Colors.white,
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.normal,
    TextDecoration? decoration,
    Color? decorationColor,
    TextDecorationStyle? decorationStyle,
  }) {
    return GoogleFonts.lexend(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      decoration: decoration,
      decorationColor: decorationColor,
      decorationStyle: decorationStyle,
    );
  }

  // Predefined TextStyles
  static TextStyle heading1 = lexend(
    color: AppColors.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static TextStyle heading2 = lexend(
    color: AppColors.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );

  static TextStyle heading3 = lexend(
    color: AppColors.textPrimary,
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );
  static TextStyle headingSmall = lexend(
    color: AppColors.textPrimary,
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  static TextStyle bodyLarge = lexend(
    color: AppColors.textPrimary,
    fontSize: 18,
    fontWeight: FontWeight.normal,
  );

  static TextStyle mediumBlack = lexend(
    color: AppColors.textPrimary,
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );
  static TextStyle smallBlack = lexend(
    color: AppColors.textPrimary,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  static TextStyle bodyMedium = lexend(
    color: AppColors.textSecondary,
    fontSize: 16,
  );

  static TextStyle bodySmall = lexend(
    color: AppColors.textHint,
    fontSize: 14,
  );

  static TextStyle bodySmallTextFieldHint = lexend(
      color: AppColors.textFieldHint,
      fontSize: 14,
      fontWeight: FontWeight.w400);

  static TextStyle buttonText = lexend(
    color: Colors.white,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static TextStyle caption = lexend(
    color: AppColors.textHint,
    fontSize: 12,
  );
  static TextStyle caption2 = lexend(
    color: AppColors.textHint,
    fontSize: 14,
  );
}
