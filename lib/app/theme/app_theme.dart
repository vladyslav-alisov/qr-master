import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppColors {
  static const backgroundTop = Color(0xFFFFFFFF);
  static const backgroundBottom = Color(0xFFF6F7FA);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFF3F7FB);
  static const surfaceSubtle = Color(0xFFF8FAFD);
  static const controlMuted = Color(0xFFF2F4F8);
  static const chipMuted = Color(0xFFF1F3F7);
  static const primary = Color(0xFF7ACBFF);
  static const primaryDark = Color(0xFF56B5F2);
  static const accent = Color(0xFFFFB86C);
  static const success = Color(0xFF77D67E);
  static const destructive = Color(0xFFE85D5D);
  static const textPrimary = Color(0xFF111111);
  static const textSecondary = Color(0xFF5A5A5A);
  static const textTertiary = Color(0xFFB1B5BC);
  static const disabled = Color(0xFFD6D6D9);
  static const border = Color(0xFFE3E3E3);
  static const chevron = Color(0xFFC0C3C9);
  static const sheetHandle = Color(0xFFE2E5EA);
  static const neutralAction = Color(0xFFBDBDBF);
}

abstract final class AppRadii {
  static const double sm = 10;
  static const double md = 14;
  static const double lg = 18;
  static const double xl = 22;
  static const double xxl = 28;
  static const double scanner = 30;
}

abstract final class AppShadows {
  static const card = BoxShadow(color: Color(0x08000000), blurRadius: 14, offset: Offset(0, 5));

  static const cardLarge = BoxShadow(color: Color(0x08000000), blurRadius: 16, offset: Offset(0, 6));
}

abstract final class AppTheme {
  static ThemeData light() {
    final textTheme = GoogleFonts.interTextTheme();

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.backgroundBottom,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.primary,
        surface: AppColors.surface,
        onPrimary: Colors.white,
        onSecondary: AppColors.textPrimary,
        onSurface: AppColors.textPrimary,
      ),
      textTheme: textTheme.copyWith(
        headlineLarge: textTheme.headlineLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: -1.0,
        ),
        headlineMedium: textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: -0.8,
        ),
        titleLarge: textTheme.titleLarge?.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        bodyLarge: textTheme.bodyLarge?.copyWith(color: AppColors.textPrimary, height: 1.5),
        bodyMedium: textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary, height: 1.5),
      ),
      dividerColor: AppColors.border,
      appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0),
    );
  }
}
