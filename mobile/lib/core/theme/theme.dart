/// Quick+ PhishGuard — MD3 Design System
///
/// Central theme configuration with design tokens,
/// color system (light + dark), typography scale, and component themes.

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ═══════════════════════════════════════
// DESIGN TOKENS
// ═══════════════════════════════════════

/// 4px base grid spacing scale
class Spacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double base = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 40;
  static const double huge = 48;
  static const double massive = 64;
}

/// Border radius scale
class Radii {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double full = 999;
}

/// Elevation / shadow scale
class Elevations {
  static const double level0 = 0;
  static const double level1 = 1;
  static const double level2 = 3;
  static const double level3 = 6;
  static const double level4 = 8;
  static const double level5 = 12;
}

/// Animation durations
class Durations {
  static const Duration micro = Duration(milliseconds: 100);
  static const Duration small = Duration(milliseconds: 200);
  static const Duration medium = Duration(milliseconds: 300);
  static const Duration large = Duration(milliseconds: 500);
}

/// Icon sizes
class IconSizes {
  static const double inline = 16;
  static const double ui = 20;
  static const double standard = 24;
  static const double featured = 32;
  static const double hero = 48;
}

// ═══════════════════════════════════════
// COLOR SYSTEM
// ═══════════════════════════════════════

class AppColors {
  // ── Light Theme ──
  static const lightPrimary = Color(0xFF1565C0);       // Blue 800
  static const lightOnPrimary = Color(0xFFFFFFFF);
  static const lightPrimaryContainer = Color(0xFFD1E4FF);
  static const lightOnPrimaryContainer = Color(0xFF001D36);
  static const lightSecondary = Color(0xFF00897B);      // Teal 600
  static const lightOnSecondary = Color(0xFFFFFFFF);
  static const lightTertiary = Color(0xFFFF6F00);       // Amber 900
  static const lightError = Color(0xFFD32F2F);
  static const lightOnError = Color(0xFFFFFFFF);
  static const lightSurface = Color(0xFFFAFAFA);
  static const lightOnSurface = Color(0xFF1C1B1F);
  static const lightSurfaceVariant = Color(0xFFE7E0EC);
  static const lightOutline = Color(0xFF79747E);
  static const lightBackground = Color(0xFFFFFFFF);

  // ── Dark Theme ──
  static const darkPrimary = Color(0xFF90CAF9);         // Blue 200
  static const darkOnPrimary = Color(0xFF003258);
  static const darkPrimaryContainer = Color(0xFF004A7A);
  static const darkOnPrimaryContainer = Color(0xFFD1E4FF);
  static const darkSecondary = Color(0xFF80CBC4);        // Teal 200
  static const darkOnSecondary = Color(0xFF003731);
  static const darkTertiary = Color(0xFFFFB74D);         // Amber 300
  static const darkError = Color(0xFFEF9A9A);
  static const darkOnError = Color(0xFF601410);
  static const darkSurface = Color(0xFF1C1B1F);
  static const darkOnSurface = Color(0xFFE6E1E5);
  static const darkSurfaceVariant = Color(0xFF49454F);
  static const darkOutline = Color(0xFF938F99);
  static const darkBackground = Color(0xFF121212);

  // ── Semantic (verdict colors) ──
  static const safe = Color(0xFF4CAF50);
  static const suspicious = Color(0xFFFF9800);
  static const phishing = Color(0xFFF44336);
}

// ═══════════════════════════════════════
// TYPOGRAPHY
// ═══════════════════════════════════════

TextTheme _buildTextTheme(TextTheme base) {
  return GoogleFonts.interTextTheme(base).copyWith(
    displayLarge: GoogleFonts.inter(fontSize: 57, fontWeight: FontWeight.w400, letterSpacing: -0.25),
    displayMedium: GoogleFonts.inter(fontSize: 45, fontWeight: FontWeight.w400),
    displaySmall: GoogleFonts.inter(fontSize: 36, fontWeight: FontWeight.w400),
    headlineLarge: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w600),
    headlineMedium: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w600),
    headlineSmall: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w600),
    titleLarge: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w500),
    titleMedium: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: 0.15),
    titleSmall: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.1),
    bodyLarge: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400, letterSpacing: 0.5),
    bodyMedium: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400, letterSpacing: 0.25),
    bodySmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w400, letterSpacing: 0.4),
    labelLarge: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.1),
    labelMedium: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 0.5),
    labelSmall: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, letterSpacing: 0.5),
  );
}

// ═══════════════════════════════════════
// THEME BUILDERS
// ═══════════════════════════════════════

ThemeData buildLightTheme() {
  final base = ThemeData.light(useMaterial3: true);
  return base.copyWith(
    colorScheme: const ColorScheme.light(
      primary: AppColors.lightPrimary,
      onPrimary: AppColors.lightOnPrimary,
      primaryContainer: AppColors.lightPrimaryContainer,
      onPrimaryContainer: AppColors.lightOnPrimaryContainer,
      secondary: AppColors.lightSecondary,
      onSecondary: AppColors.lightOnSecondary,
      tertiary: AppColors.lightTertiary,
      error: AppColors.lightError,
      onError: AppColors.lightOnError,
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightOnSurface,
      surfaceContainerHighest: AppColors.lightSurfaceVariant,
      outline: AppColors.lightOutline,
    ),
    textTheme: _buildTextTheme(base.textTheme),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: AppColors.lightPrimary,
      foregroundColor: AppColors.lightOnPrimary,
    ),
    cardTheme: CardThemeData(
      elevation: Elevations.level2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.md)),
      margin: const EdgeInsets.symmetric(horizontal: Spacing.base, vertical: Spacing.sm),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: Elevations.level1,
        padding: const EdgeInsets.symmetric(horizontal: Spacing.xl, vertical: Spacing.md),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.xl)),
        textStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.lightSurfaceVariant.withOpacity(0.5),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Radii.sm),
        borderSide: const BorderSide(color: AppColors.lightOutline),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: Spacing.base, vertical: Spacing.md),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.lightPrimary,
      unselectedItemColor: AppColors.lightOutline,
      showUnselectedLabels: true,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.sm)),
    ),
    chipTheme: ChipThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.sm)),
    ),
    dividerTheme: const DividerThemeData(space: 1, thickness: 1),
  );
}

ThemeData buildDarkTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  return base.copyWith(
    colorScheme: const ColorScheme.dark(
      primary: AppColors.darkPrimary,
      onPrimary: AppColors.darkOnPrimary,
      primaryContainer: AppColors.darkPrimaryContainer,
      onPrimaryContainer: AppColors.darkOnPrimaryContainer,
      secondary: AppColors.darkSecondary,
      onSecondary: AppColors.darkOnSecondary,
      tertiary: AppColors.darkTertiary,
      error: AppColors.darkError,
      onError: AppColors.darkOnError,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkOnSurface,
      surfaceContainerHighest: AppColors.darkSurfaceVariant,
      outline: AppColors.darkOutline,
    ),
    textTheme: _buildTextTheme(base.textTheme),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: AppColors.darkSurface,
      foregroundColor: AppColors.darkOnSurface,
    ),
    cardTheme: CardThemeData(
      elevation: Elevations.level2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.md)),
      margin: const EdgeInsets.symmetric(horizontal: Spacing.base, vertical: Spacing.sm),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: Elevations.level1,
        padding: const EdgeInsets.symmetric(horizontal: Spacing.xl, vertical: Spacing.md),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.xl)),
        textStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkSurfaceVariant.withOpacity(0.3),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Radii.sm),
        borderSide: const BorderSide(color: AppColors.darkOutline),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: Spacing.base, vertical: Spacing.md),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.darkPrimary,
      unselectedItemColor: AppColors.darkOutline,
      showUnselectedLabels: true,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.sm)),
    ),
    chipTheme: ChipThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.sm)),
    ),
    dividerTheme: const DividerThemeData(space: 1, thickness: 1),
  );
}
