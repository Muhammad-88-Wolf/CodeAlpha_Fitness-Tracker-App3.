import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color darkNavy = Color(0xFF0A0E21);
  static const Color darkNavyLight = Color(0xFF1A1A2E);
  static const Color darkCard = Color(0xFF16213E);
  static const Color darkCardAlt = Color(0xFF1F2B47);

  static const Color neonGreen = Color(0xFF00FF88);
  static const Color neonGreenDark = Color(0xFF00CC6A);
  static const Color neonGreenLight = Color(0xFF66FFB2);

  static const Color cyan = Color(0xFF00D4FF);
  static const Color purple = Color(0xFF7C3AED);
  static const Color purpleLight = Color(0xFFA855F7);
  static const Color pink = Color(0xFFFF3B7F);
  static const Color orange = Color(0xFFFF6B35);
  static const Color yellow = Color(0xFFFFD93D);
  static const Color red = Color(0xFFFF4757);

  static const Color blueGradientStart = Color(0xFF4158D0);
  static const Color blueGradientEnd = Color(0xFFC850C0);

  static const Color glassWhite = Color(0x33FFFFFF);
  static const Color glassWhiteLight = Color(0x1AFFFFFF);
  static const Color glassWhiteStrong = Color(0x4DFFFFFF);

  static const Color surfaceLight = Color(0xFFF5F7FA);
  static const Color surfaceDark = Color(0xFF0A0E21);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF16213E);

  static const Color textPrimaryLight = Color(0xFF1A1A2E);
  static const Color textSecondaryLight = Color(0xFF6B7280);
  static const Color textPrimaryDark = Color(0xFFF1F5F9);
  static const Color textSecondaryDark = Color(0xFF94A3B8);

  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowDark = Color(0x4D000000);

  static const Color premiumGold = Color(0xFFFFD700);
  static const Color premiumSilver = Color(0xFFC0C0C0);
  static const Color premiumBronze = Color(0xFFCD7F32);
}

class AppGradients {
  AppGradients._();

  static LinearGradient get primary => const LinearGradient(
    colors: [AppColors.blueGradientStart, AppColors.blueGradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient get neonGreen => const LinearGradient(
    colors: [AppColors.neonGreen, AppColors.cyan],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient get sunset => const LinearGradient(
    colors: [AppColors.orange, AppColors.pink],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient get purpleCyan => const LinearGradient(
    colors: [AppColors.purple, AppColors.cyan],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient get darkOverlay => const LinearGradient(
    colors: [Colors.transparent, AppColors.darkNavy],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static LinearGradient get glassEffect => const LinearGradient(
    colors: [AppColors.glassWhite, AppColors.glassWhiteLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
