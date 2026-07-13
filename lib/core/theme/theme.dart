import 'package:flutter/material.dart';
import '../constants/colors.dart';
import 'typography.dart';
import '../../gen/fonts.gen.dart';

class AppTheme {
  AppTheme._(); // Prevents instantiation

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    primaryColor: AppColors.primary,
    brightness: Brightness.light,
    fontFamily: FontFamily.inter,
    textTheme: AppTypography.textTheme,
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    primaryColor: AppColors.primary,
    brightness: Brightness.dark,
    fontFamily: FontFamily.inter,
    textTheme: AppTypography.textTheme.apply(bodyColor: AppColors.secondary),
  );
}
