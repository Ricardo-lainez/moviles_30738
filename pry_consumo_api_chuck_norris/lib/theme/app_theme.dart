import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.deepOrange,
        primary: Colors.orange[900],
        secondary: Colors.amber[700],
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.orange[900],
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 4,
      ),
      cardTheme: const CardThemeData(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
        ),
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
        bodyMedium: TextStyle(
          fontSize: 16,
          color: Colors.black54,
        ),
      ),
    );
  }
}
