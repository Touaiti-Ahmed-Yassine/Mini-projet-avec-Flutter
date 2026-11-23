// lib/theme/app_theme.dart
// TP étape 3 : thème et identité visuelle

import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryBlue = Color(0xFF0073C6);
  static const Color backgroundLight = Color(0xFFEBF4FB);

  static ThemeData light = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryBlue,
      primary: primaryBlue,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: backgroundLight,
    useMaterial3: true,
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
  );

  static ThemeData dark = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryBlue,
      brightness: Brightness.dark,
    ),
    useMaterial3: true,
  );
}
