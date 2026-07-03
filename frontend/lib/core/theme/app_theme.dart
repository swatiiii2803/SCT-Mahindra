import 'package:flutter/material.dart';

class AppTheme {
  static const Color mahindraRed = Color(0xFFDD052B);
  static const Color backgroundColor = Color(0xFFF5F5F7);
  static const Color cardColor = Colors.white;

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: mahindraRed,
      scaffoldBackgroundColor: backgroundColor,
      cardTheme: const CardTheme(color: cardColor),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black87),
        titleTextStyle: TextStyle(color: Colors.black87, fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
