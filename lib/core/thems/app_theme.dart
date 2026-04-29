import 'package:flutter/material.dart';

class AppTheme {
  // تعريف الألوان الأساسية
  static const Color primaryBlue = Color(0xFF1A5276); //
  static const Color secondaryGreen = Color(0xFF27AE60);
  static const Color lightBlue = Color(0xFFEBF5FB);
  static const Color accentGreen = Color(0xFF58D68D); //

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: primaryBlue,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        primary: primaryBlue,
        secondary: secondaryGreen,
        surface: Colors.white,
        background: primaryBlue,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: primaryBlue,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: primaryBlue),
      ),

      // تنسيق النصوص
      textTheme: const TextTheme(
        headlineMedium: TextStyle(color: primaryBlue),
        titleMedium: TextStyle(),
        bodyMedium: TextStyle(color: Colors.black54),
      ),
    );
  }
}
