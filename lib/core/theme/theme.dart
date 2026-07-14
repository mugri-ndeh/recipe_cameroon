import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import '../constants/colors.dart';
import '../constants/sizes.dart';
import 'typography.dart';
import '../../gen/fonts.gen.dart';

class AppTheme {
  AppTheme._(); // Prevents instantiation

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      onPrimary: Colors.white,
    ),
    scaffoldBackgroundColor: Colors.white,
    primaryColor: AppColors.primary,
    brightness: Brightness.light,
    fontFamily: FontFamily.inter,
    textTheme: AppTypography.textTheme,
    buttonTheme: const ButtonThemeData(),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: .circular(AppSizes.xl)),
        minimumSize: Size(double.infinity, 56.h),
        elevation: 0,
        textStyle: TextStyle(
          fontSize: 16.sp,
          fontWeight: .bold,
          // color: Colors.white,
        ),
      ),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    primaryColor: AppColors.primary,
    brightness: Brightness.dark,
    fontFamily: FontFamily.inter,
    textTheme: AppTypography.textTheme.apply(bodyColor: AppColors.secondary),
  );
}
