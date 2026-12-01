import 'package:flutter/material.dart';


class AppColors {
  AppColors._();

  static const Color background    = Color(0xFF0B0912);
  static const Color surface       = Color(0xFF16131F);
  static const Color surfaceAlt    = Color(0xFF241E33);
  static const Color primary       = Color(0xFF8B5CF6);
  static const Color primarySoft   = Color(0xFFA78BFA);
  static const Color accent        = Color(0xFF22D3EE);
  static const Color textPrimary   = Color(0xFFF4F2FF);
  static const Color textSecondary = Color(0xFF9A94AE);
  static const Color gold          = Color(0xFFFBBF24);
  static const Color danger        = Color(0xFFF43F5E);
}

class AppTheme {
  AppTheme._();

  static ThemeData get dark {
    return ThemeData.dark(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppColors.surface,
        onPrimary: Colors.white,
        onSurface: AppColors.textPrimary,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.primarySoft,
        selectionColor: AppColors.primary,
        selectionHandleColor: AppColors.primary,
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.surfaceAlt,
        contentTextStyle: TextStyle(color: AppColors.textPrimary),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}