import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF00897B);
  static const primaryDark = Color(0xFF00695C);
  static const light = Color(0xFFE6F4F1);
  static const field = Color(0xFFF1F8F7);
  static const border = Color(0xFFC2DDD8);
  static const green = Color(0xFF2E9E3F);
  static const greenBg = Color(0xFFE0F5DF);
  static const red = Color(0xFFD62F3A);
  static const redBg = Color(0xFFFFE3E5);
  static const text = Color(0xFF12332F);
}

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
    scaffoldBackgroundColor: AppColors.light,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.field,
      hintStyle: const TextStyle(color: Colors.black38),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
    ),
  );
}
