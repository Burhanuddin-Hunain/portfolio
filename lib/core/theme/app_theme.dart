import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors - Conversion Pro (Lime Green & Deep Dark Grey)
  static const Color primaryColor = Color(0xFFC6F135); // Lime Green
  static const Color secondaryColor = Color(0xFF9DC40F); // Deep Lime Green
  static const Color backgroundColor = Color(0xFF0C0C0E); // Dark Grey/Black background
  static const Color cardColor = Color(0xFF131316); // Panel background
  static const Color borderSecondaryColor = Color(0xFF242429); // Border color
  static const Color textLightCardColor = Color(0xFFF2F2EC); // Off-white for project collages
  static const Color textColor = Color(0xFFF4F4F2); // Off-white Text
  static const Color textSecondaryColor = Color(0xFFA6A6AE); // Muted gray Text
  static const Color inkColor = Color(0xFF0C0C0E); // Dark Ink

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
    textTheme: GoogleFonts.manropeTextTheme(
      ThemeData.dark().textTheme.copyWith(
        displayLarge: GoogleFonts.sora(
          fontSize: 64,
          fontWeight: FontWeight.w800,
          color: textColor,
          letterSpacing: -1,
        ),
        displayMedium: GoogleFonts.sora(
          fontSize: 44,
          fontWeight: FontWeight.w800,
          color: textColor,
          letterSpacing: -0.5,
        ),
        titleLarge: GoogleFonts.sora(
          fontSize: 21,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
        bodyLarge: GoogleFonts.manrope(
          fontSize: 17,
          color: textSecondaryColor,
          height: 1.7,
        ),
        bodyMedium: GoogleFonts.manrope(
          fontSize: 15,
          color: textSecondaryColor,
          height: 1.7,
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
