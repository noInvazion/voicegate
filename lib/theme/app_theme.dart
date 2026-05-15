import 'package:flutter/material.dart';

class AppColors {
  static const lightPrimary        = Color(0xFF16A34A);
  static const lightPrimaryContainer = Color(0xFFF0FDF4);
  static const lightPrimaryBorder  = Color(0xFFBBF7D0);
  static const lightSecondary      = Color(0xFF111827);
  static const lightTertiary       = Color(0xFF6B7280);
  static const lightBackground     = Color(0xFFF8FAFC);
  static const lightSurface        = Color(0xFFFFFFFF);
  static const lightBorder         = Color(0xFFE5E7EB);
  static const lightError          = Color(0xFFEF4444);
  static const lightMuted          = Color(0xFF9CA3AF);

  static const darkPrimary         = Color(0xFF4ADE80);
  static const darkPrimaryContainer = Color(0xFF052E16);
  static const darkSecondary       = Color(0xFFF9FAFB);
  static const darkTertiary        = Color(0xFF9CA3AF);
  static const darkBackground      = Color(0xFF0A0A0F);
  static const darkSurface         = Color(0xFF1A1A24);
  static const darkBorder          = Color(0xFF2A2A35);
  static const darkError           = Color(0xFFF87171);
  static const darkMuted           = Color(0xFF4B5563);
}

class AppTheme {
  static ThemeData light() => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: AppColors.lightPrimary,
      primaryContainer: AppColors.lightPrimaryContainer,
      secondary: AppColors.lightSecondary,
      surface: AppColors.lightSurface,
      error: AppColors.lightError,
      onPrimary: Colors.white,
      onSurface: AppColors.lightSecondary,
    ),
    scaffoldBackgroundColor: AppColors.lightBackground,
    textTheme: _textTheme(AppColors.lightSecondary, AppColors.lightTertiary),
    inputDecorationTheme: _inputTheme(
      fill: AppColors.lightSurface,
      border: AppColors.lightBorder,
      hint: AppColors.lightMuted,
    ),
  );

  static ThemeData dark() => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.darkPrimary,
      primaryContainer: AppColors.darkPrimaryContainer,
      secondary: AppColors.darkSecondary,
      surface: AppColors.darkSurface,
      error: AppColors.darkError,
      onPrimary: Color(0xFF0A0A0F),
      onSurface: AppColors.darkSecondary,
    ),
    scaffoldBackgroundColor: AppColors.darkBackground,
    textTheme: _textTheme(AppColors.darkSecondary, AppColors.darkTertiary),
    inputDecorationTheme: _inputTheme(
      fill: AppColors.darkSurface,
      border: AppColors.darkBorder,
      hint: AppColors.darkMuted,
    ),
  );

  static TextTheme _textTheme(Color primary, Color secondary) => TextTheme(
    displayLarge:  TextStyle(fontSize: 36, fontWeight: FontWeight.w700, color: primary, letterSpacing: -0.5),
    displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: primary, letterSpacing: -0.3),
    headlineLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: primary, letterSpacing: -0.3),
    headlineMedium:TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: primary),
    titleLarge:    TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: primary),
    titleMedium:   TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: primary),
    bodyLarge:     TextStyle(fontSize: 16, color: primary),
    bodyMedium:    TextStyle(fontSize: 15, color: secondary),
    bodySmall:     TextStyle(fontSize: 13, color: secondary),
    labelSmall:    TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: secondary),
  );

  static InputDecorationTheme _inputTheme({
    required Color fill, required Color border, required Color hint,
  }) => InputDecorationTheme(
    filled: true,
    fillColor: fill,
    hintStyle: TextStyle(color: hint, fontSize: 15),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border:        OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: border)),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: border)),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: hint, width: 1.5)),
  );
}
