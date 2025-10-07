import 'package:flutter/material.dart';

final ThemeData spooktacularTheme = ThemeData(
  useMaterial3: true,
  colorScheme: const ColorScheme.dark(
    primary: Colors.orangeAccent,
    secondary: Colors.deepPurpleAccent,
  ),
  scaffoldBackgroundColor: Colors.black,
  snackBarTheme: const SnackBarThemeData(
    behavior: SnackBarBehavior.floating,
    backgroundColor: Colors.black87,
    contentTextStyle: TextStyle(color: Colors.white),
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(
        fontSize: 48, fontWeight: FontWeight.w700, color: Colors.orangeAccent),
    displayMedium: TextStyle(
        fontSize: 36, fontWeight: FontWeight.w700, color: Colors.orangeAccent),
    titleLarge: TextStyle(
        fontSize: 24, fontWeight: FontWeight.w600, color: Colors.orangeAccent),
    bodyLarge: TextStyle(fontSize: 18, color: Colors.white70),
    bodyMedium: TextStyle(fontSize: 16, color: Colors.white70),
    bodySmall: TextStyle(fontSize: 14, color: Colors.white70),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.orange,
      foregroundColor: Colors.black,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
    ),
  ),
);
