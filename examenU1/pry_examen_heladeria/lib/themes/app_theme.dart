import 'package:flutter/material.dart';

class AppTheme {
  static const Color rosado = Color(0xFFFFC1CC);
  static const Color celeste = Color(0xFFB3E5FC);
  static const Color blanco = Colors.white;

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: rosado,
      scaffoldBackgroundColor: blanco,
      appBarTheme: const AppBarTheme(
        backgroundColor: rosado,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: celeste,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: blanco,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: rosado, width: 2),
        ),
      ),
    );
  }
}
