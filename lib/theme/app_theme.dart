import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: AppColors.blueGradientStart,
      secondary: AppColors.neonGreen,
      tertiary: AppColors.purple,
      surface: AppColors.surfaceLight,
      onPrimary: Colors.white,
      onSecondary: AppColors.darkNavy,
      onSurface: AppColors.textPrimaryLight,
    ),
    scaffoldBackgroundColor: AppColors.surfaceLight,
    appBarTheme: AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: AppColors.surfaceLight,
      foregroundColor: AppColors.textPrimaryLight,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimaryLight,
      ),
    ),
    textTheme: GoogleFonts.poppinsTextTheme(
      ThemeData.light().textTheme.copyWith(
            displayLarge: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimaryLight,
            ),
            displayMedium: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimaryLight,
            ),
            displaySmall: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimaryLight,
            ),
            headlineLarge: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimaryLight,
            ),
            headlineMedium: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimaryLight,
            ),
            headlineSmall: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimaryLight,
            ),
            titleLarge: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimaryLight,
            ),
            titleMedium: const TextStyle(
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimaryLight,
            ),
            titleSmall: const TextStyle(
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondaryLight,
            ),
            bodyLarge: const TextStyle(color: AppColors.textPrimaryLight),
            bodyMedium: const TextStyle(color: AppColors.textSecondaryLight),
            bodySmall: const TextStyle(color: AppColors.textSecondaryLight),
            labelLarge: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimaryLight,
            ),
          ),
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shadowColor: AppColors.shadowLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      color: AppColors.cardLight,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.glassWhite,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.blueGradientStart, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      hintStyle: const TextStyle(color: AppColors.textSecondaryLight),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        backgroundColor: AppColors.blueGradientStart,
        foregroundColor: Colors.white,
        textStyle: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      elevation: 4,
      backgroundColor: AppColors.neonGreen,
      foregroundColor: AppColors.darkNavy,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.cardLight,
      selectedItemColor: AppColors.blueGradientStart,
      unselectedItemColor: AppColors.textSecondaryLight,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.glassWhite,
      thickness: 1,
    ),
    chipTheme: ChipThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      backgroundColor: AppColors.glassWhite,
      selectedColor: AppColors.blueGradientStart,
      labelStyle: const TextStyle(color: AppColors.textPrimaryLight),
      side: BorderSide.none,
    ),
    dialogTheme: DialogThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      elevation: 8,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: AppColors.neonGreen,
      secondary: AppColors.cyan,
      tertiary: AppColors.purpleLight,
      surface: AppColors.surfaceDark,
      onPrimary: AppColors.darkNavy,
      onSecondary: AppColors.darkNavy,
      onSurface: AppColors.textPrimaryDark,
    ),
    scaffoldBackgroundColor: AppColors.surfaceDark,
    appBarTheme: AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: AppColors.darkNavy,
      foregroundColor: AppColors.textPrimaryDark,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimaryDark,
      ),
    ),
    textTheme: GoogleFonts.poppinsTextTheme(
      ThemeData.dark().textTheme.copyWith(
            displayLarge: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimaryDark,
            ),
            displayMedium: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimaryDark,
            ),
            displaySmall: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimaryDark,
            ),
            headlineLarge: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimaryDark,
            ),
            headlineMedium: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimaryDark,
            ),
            headlineSmall: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimaryDark,
            ),
            titleLarge: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimaryDark,
            ),
            titleMedium: const TextStyle(
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimaryDark,
            ),
            titleSmall: const TextStyle(
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondaryDark,
            ),
            bodyLarge: const TextStyle(color: AppColors.textPrimaryDark),
            bodyMedium: const TextStyle(color: AppColors.textSecondaryDark),
            bodySmall: const TextStyle(color: AppColors.textSecondaryDark),
            labelLarge: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimaryDark,
            ),
          ),
    ),
    cardTheme: CardThemeData(
      elevation: 4,
      shadowColor: AppColors.shadowDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      color: AppColors.darkCard,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkCardAlt,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.neonGreen, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      hintStyle: const TextStyle(color: AppColors.textSecondaryDark),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        backgroundColor: AppColors.neonGreen,
        foregroundColor: AppColors.darkNavy,
        textStyle: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      elevation: 4,
      backgroundColor: AppColors.neonGreen,
      foregroundColor: AppColors.darkNavy,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkCard,
      selectedItemColor: AppColors.neonGreen,
      unselectedItemColor: AppColors.textSecondaryDark,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.glassWhite,
      thickness: 1,
    ),
    chipTheme: ChipThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      backgroundColor: AppColors.darkCardAlt,
      selectedColor: AppColors.neonGreen,
      labelStyle: const TextStyle(color: AppColors.textPrimaryDark),
      side: BorderSide.none,
    ),
    dialogTheme: DialogThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      backgroundColor: AppColors.darkCard,
      elevation: 8,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      backgroundColor: AppColors.darkCardAlt,
    ),
  );
}
