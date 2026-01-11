import 'package:flutter/material.dart';
import 'package:reorderable_queue_manager/app/palette.dart';

mixin AppTheme {
  static ThemeData baseTheme() {
    final baseTheme = ThemeData(
      useMaterial3: true,
      primaryColor: Palette.primaryColor,
      scaffoldBackgroundColor: Palette.tertiaryColor,
      appBarTheme: const AppBarTheme(
        scrolledUnderElevation: 8,
        backgroundColor: Palette.primaryColor,
        foregroundColor: Palette.tertiaryColor,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w600,
          fontFamily: 'Poppins',
        ),
        headlineMedium: TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w500,
          fontFamily: 'Poppins',
        ),
        headlineSmall: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          fontFamily: 'Poppins',
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          fontFamily: 'Poppins',
        ),
        bodyMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          fontFamily: 'Poppins',
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.normal,
          fontFamily: 'Poppins',
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          fontFamily: 'Poppins',
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.normal,
          fontFamily: 'Poppins',
        ),
        labelSmall: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.normal,
          fontFamily: 'Poppins',
        ),
      ),
    );
    return baseTheme.copyWith();
  }
}
