import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF2C2C2C);
  static const Color backgroundColor = Color(0xFF1C1C1C);
  static const Color cardColor = Color(0xFF2C2C2C);
  static const Color textPrimaryColor = Colors.white;
  static const Color textSecondaryColor = Color(0xFFB0B0B0);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      cardColor: cardColor,
      appBarTheme: AppBarTheme(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.raleway(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: textPrimaryColor,
        ),
        iconTheme: const IconThemeData(color: textPrimaryColor),
      ),
      textTheme: TextTheme(
        headlineLarge: GoogleFonts.raleway(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: textPrimaryColor,
        ),
        headlineMedium: GoogleFonts.raleway(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: textPrimaryColor,
        ),
        headlineSmall: GoogleFonts.raleway(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: textPrimaryColor,
        ),
        bodyLarge: GoogleFonts.openSans(fontSize: 16, color: textPrimaryColor),
        bodyMedium: GoogleFonts.openSans(fontSize: 14, color: textPrimaryColor),
        bodySmall: GoogleFonts.openSans(
          fontSize: 12,
          color: textSecondaryColor,
        ),
      ),
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: Color(0xFF4CAF50),
        surface: cardColor,
      ),
    );
  }

  static const Map<String, Color> categoryColors = {
    'c1': Color(0xFF9C27B0),
    'c2': Color(0xFFE91E63),
    'c3': Color(0xFFFF9800),
    'c4': Color(0xFF795548),
    'c5': Color(0xFF2196F3),
    'c6': Color(0xFF4CAF50),
    'c7': Color(0xFF3F51B5),
    'c8': Color(0xFF8BC34A),
    'c9': Color(0xFF673AB7),
    'c10': Color(0xFF009688),
  };
}
