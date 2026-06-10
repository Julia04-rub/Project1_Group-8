import 'package:flutter/material.dart';

class AppTheme {
  // ALU Colors
  static const Color primary = Color(0xFFFFC107);    // Gold/Yellow
  static const Color background = Color(0xFF0D0D1A); // Dark navy
  static const Color surface = Color(0xFF1A1A2E);    // Slightly lighter dark
  static const Color textLight = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFF9E9E9E);

  static ThemeData get darkTheme {
    return ThemeData(
      scaffoldBackgroundColor: background,
      primaryColor: primary,
      fontFamily: 'Inter',
      colorScheme: const ColorScheme.dark(
        primary: primary,
        background: background,
        surface: surface,
      ),
    );
  }
}