import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import '../../gen/fonts.gen.dart';

@immutable
class AppTypography {
  // Prevent instantiation
  const AppTypography._();

  // Font family names (Defined in your pubspec.yaml)
  static const String _primaryFont = FontFamily.inter;

  // --- Display Styles ---
  static TextStyle displayLarge = TextStyle(
    fontFamily: _primaryFont,
    fontSize: 57.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static TextStyle displayMedium = TextStyle(
    fontFamily: _primaryFont,
    fontSize: 45.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.0,
  );

  // --- Headline Styles ---
  static TextStyle headlineLarge = TextStyle(
    fontFamily: _primaryFont,
    fontSize: 32.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.0,
  );

  static TextStyle headlineMedium = TextStyle(
    fontFamily: _primaryFont,
    fontSize: 28.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.0,
  );

  // --- Title Styles ---
  static TextStyle titleLarge = TextStyle(
    fontFamily: _primaryFont,
    fontSize: 22.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.0,
  );

  static TextStyle titleMedium = TextStyle(
    fontFamily: _primaryFont,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.15,
  );

  // --- Body Styles ---
  static TextStyle bodyLarge = TextStyle(
    fontFamily: _primaryFont,
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
  );

  static TextStyle bodyMedium = TextStyle(
    fontFamily: _primaryFont,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
  );

  // --- Label Styles ---
  static TextStyle labelLarge = TextStyle(
    fontFamily: _primaryFont,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );

  static TextStyle labelSmall = TextStyle(
    fontFamily: _primaryFont,
    fontSize: 11.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  );

  /// Generates a unified [TextTheme] to plug into [ThemeData]
  static TextTheme get textTheme {
    return TextTheme(
      displayLarge: displayLarge,
      displayMedium: displayMedium,
      headlineLarge: headlineLarge,
      headlineMedium: headlineMedium,
      titleLarge: titleLarge,
      titleMedium: titleMedium,
      bodyLarge: bodyLarge,
      bodyMedium: bodyMedium,
      labelLarge: labelLarge,
      labelSmall: labelSmall,
    );
  }
}
