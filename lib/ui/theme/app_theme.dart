import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:maozinhas_app/ui/theme/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    // Define text styles using Google Fonts
    final textTheme = TextTheme(
      displayLarge: GoogleFonts.nunito(
          fontSize: 57,
          fontWeight: FontWeight.w400,
          color: AppColors.textDarkGray),
      displayMedium: GoogleFonts.nunito(
          fontSize: 45,
          fontWeight: FontWeight.w400,
          color: AppColors.textDarkGray),
      displaySmall: GoogleFonts.nunito(
          fontSize: 36,
          fontWeight: FontWeight.w400,
          color: AppColors.textDarkGray),
      headlineLarge: GoogleFonts.nunito(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: AppColors.textDarkGray),
      headlineMedium: GoogleFonts.nunito(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.textDarkGray),
      headlineSmall: GoogleFonts.nunito(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.textDarkGray),
      titleLarge: GoogleFonts.nunito(
          fontSize: 22,
          fontWeight: FontWeight.w500,
          color: AppColors.textDarkGray),
      titleMedium: GoogleFonts.nunito(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.textDarkGray),
      titleSmall: GoogleFonts.nunito(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.textDarkGray),
      bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.textDarkGray),
      bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.textDarkGray),
      bodySmall: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: AppColors.textDarkGray),
      labelLarge: GoogleFonts.nunito(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppColors.white), // For buttons
      labelMedium: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.textDarkGray),
      labelSmall: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: AppColors.textDarkGray),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: AppColors.primaryBlue,
        secondary: AppColors.secondaryGreen,
        tertiary: AppColors.accentYellow,
        surface: AppColors.white,
        onPrimary: AppColors.white,
        onSecondary: AppColors.white,
        onSurface: AppColors.textDarkGray,
        error: AppColors.errorRed,
      ),
      scaffoldBackgroundColor: AppColors.backgroundOffWhite,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.backgroundOffWhite,
        foregroundColor: AppColors.textDarkGray,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.headlineSmall,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2.0),
        ),
        labelStyle: textTheme.bodyMedium?.copyWith(color: AppColors.textDarkGray.withOpacity(0.6)),
        hintStyle: textTheme.bodyMedium?.copyWith(color: AppColors.textDarkGray.withOpacity(0.4)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.0),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          textStyle: textTheme.labelLarge,
          elevation: 4,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      ),
      // Use a custom button for the "Mãozinhas Button" requirement later
    );
  }

  static ThemeData get darkTheme {
    // A simple dark theme for compliance, focusing on contrast
    final textTheme = TextTheme(
      displayLarge: GoogleFonts.nunito(
          fontSize: 57,
          fontWeight: FontWeight.w400,
          color: AppColors.white),
      displayMedium: GoogleFonts.nunito(
          fontSize: 45,
          fontWeight: FontWeight.w400,
          color: AppColors.white),
      displaySmall: GoogleFonts.nunito(
          fontSize: 36,
          fontWeight: FontWeight.w400,
          color: AppColors.white),
      headlineLarge: GoogleFonts.nunito(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: AppColors.white),
      headlineMedium: GoogleFonts.nunito(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.white),
      headlineSmall: GoogleFonts.nunito(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.white),
      titleLarge: GoogleFonts.nunito(
          fontSize: 22,
          fontWeight: FontWeight.w500,
          color: AppColors.white),
      titleMedium: GoogleFonts.nunito(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.white),
      titleSmall: GoogleFonts.nunito(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.white),
      bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.white),
      bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.white),
      bodySmall: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: AppColors.white),
      labelLarge: GoogleFonts.nunito(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppColors.white),
      labelMedium: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.white),
      labelSmall: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: AppColors.white),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.dark(
        primary: AppColors.primaryBlue,
        secondary: AppColors.secondaryGreen,
        tertiary: AppColors.accentYellow,
        surface: const Color(0xFF4A5A67),
        onPrimary: AppColors.white,
        onSecondary: AppColors.white,
        onSurface: AppColors.white,
        error: AppColors.errorRed,
      ),
      scaffoldBackgroundColor: AppColors.textDarkGray,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.textDarkGray,
        foregroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.headlineSmall,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF4A5A67),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2.0),
        ),
        labelStyle: textTheme.bodyMedium?.copyWith(color: AppColors.white.withOpacity(0.8)),
        hintStyle: textTheme.bodyMedium?.copyWith(color: AppColors.white.withOpacity(0.6)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.0),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          textStyle: textTheme.labelLarge,
          elevation: 4,
        ),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF4A5A67),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      ),
    );
  }
}
