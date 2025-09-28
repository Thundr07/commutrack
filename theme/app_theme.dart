import 'package:flutter/material.dart';

class AppTheme {
  // Colors - tweak to match your branding
  static const Color primaryBlue = Color(0xFF1366D6);
  static const Color accent = Color(0xFF00C2A8);
  static const Color background = Color(0xFFF7F9FB);
  static const Color card = Colors.white;
  static const Color muted = Color(0xFF8A939E);

  static ThemeData lightTheme = ThemeData(
    primaryColor: primaryBlue,
    scaffoldBackgroundColor: background,
    useMaterial3: false,
    colorScheme: ColorScheme.light(
      primary: primaryBlue,
      secondary: accent,
      background: background,
      onPrimary: Colors.white,
      onBackground: Colors.black,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: background,
      centerTitle: true,
      foregroundColor: Colors.black,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      bodyLarge: TextStyle(fontSize: 16),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.black87),
      labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
