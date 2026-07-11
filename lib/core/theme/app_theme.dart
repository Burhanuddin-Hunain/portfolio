import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors - Bold Black & Yellow Palette
  static const Color primaryColor = Color(0xFFFFD700); // Golden Yellow
  static const Color secondaryColor = Color(0xFFFACC15); // Bright Yellow
  static const Color accentColor = Color(0xFFFFFFFF); // White
  static const Color backgroundColor = Color(0xFF000000); // Pure Black
  static const Color cardColor = Color(0xFF111111); // Very Dark Grey Card
  static const Color textColor = Color(0xFFFFFFFF); // White
  static const Color textSecondaryColor = Color(0xFFA3A3A3); // Neutral 400

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.dark,
      background: backgroundColor,
      surface: cardColor,
      onBackground: textColor,
      onSurface: textColor,
    ),
    textTheme: GoogleFonts.interTextTheme(
      ThemeData.dark().textTheme.copyWith(
        displayLarge: GoogleFonts.outfit(
          fontSize: 64,
          fontWeight: FontWeight.w900,
          color: textColor,
          letterSpacing: -1,
        ),
        displayMedium: GoogleFonts.outfit(
          fontSize: 48,
          fontWeight: FontWeight.w800,
          color: textColor,
        ),
        titleLarge: GoogleFonts.outfit(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 18,
          color: textSecondaryColor,
          height: 1.6,
        ),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
    ),
  );
}
