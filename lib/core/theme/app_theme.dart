import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF340A6B),
      brightness: Brightness.light,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: ColorScheme.fromSeed(seedColor: const Color(0xFF340A6B)).primary,
      foregroundColor: const Color.fromARGB(255, 110, 19, 196),
    ),
  );
}
