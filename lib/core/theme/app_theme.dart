import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF2E7D32), // Primary
      primary: const Color(0xFF2E7D32),
      secondary: const Color(0xFF81C784), // Secondary
      surface: const Color(0xFFF5F5F5), // Background
      brightness: Brightness.light,
    ),
    // You can define other theme properties here, like text themes, button themes, etc.
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2E7D32), // Primary color for AppBar
      foregroundColor: Colors.white, // White text on AppBar
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFFFFB300), // Accent color for FAB
      foregroundColor: Colors.black, // Black icon on FAB
    ),
  );

  // Add darkTheme if needed in the future
  // static ThemeData darkTheme = ThemeData(...);
}

