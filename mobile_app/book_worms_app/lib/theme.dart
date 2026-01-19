import 'package:flutter/material.dart';

class AppTheme {
  static const Color emerald = Color(0xFF1B3A2F);
  static const Color cream = Color(0xFFF6F1EB);
  static const Color gold = Color(0xFFC9A24D);
  static const Color textDark = Color(0xFF3A2E2A);

  static ThemeData theme = ThemeData(
    scaffoldBackgroundColor: cream,
    primaryColor: emerald,
    appBarTheme: const AppBarTheme(
      backgroundColor: emerald,
      foregroundColor: cream,
      elevation: 0,
    ),
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: textDark,
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
        color: textDark,
      ),
    ),
  );
}