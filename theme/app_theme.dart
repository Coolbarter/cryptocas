import 'package:flutter/material.dart';

class AppColors {
  static const gold = Color(0xFFC9A84C);
  static const goldLight = Color(0xFFE8CC7A);
  static const goldPale = Color(0xFFF5EDD5);
  static const goldGlow = Color(0x18C9A84C);
  static const white = Color(0xFFFAFAF8);
  static const offWhite = Color(0xFFF2EFE8);
  static const dark = Color(0xFF1A1713);
  static const mid = Color(0xFF3D3828);
  static const muted = Color(0xFF8C8472);
  static const border = Color(0x25C9A84C);
  static const darkBg = Color(0xFF1A1713);
  static const successGreen = Color(0xFF2E7D32);
  static const errorRed = Color(0xFFC62828);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.offWhite,
      colorScheme: const ColorScheme.light(
        primary: AppColors.gold,
        secondary: AppColors.goldLight,
        surface: AppColors.white,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.white,
        titleTextStyle: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.dark),
      ),
    );
  }
}
