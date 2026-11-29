import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fintech_wallet/core/theme/app_theme.dart';

// ──────────────────────────────────────────────
// Theme Mode Provider
// ──────────────────────────────────────────────
final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>(
  (ref) => ThemeModeNotifier(),
);

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier() : super(ThemeMode.dark);

  void toggle() {
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }

  bool get isDark => state == ThemeMode.dark;
}

// ──────────────────────────────────────────────
// Light Theme
// ──────────────────────────────────────────────
class AppLightColors {
  AppLightColors._();

  static const Color scaffoldBg = Color(0xFFF5F6FA);
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFFF0F1F6);
  static const Color surfaceLight = Color(0xFFE8E9F0);
  static const Color glassWhite = Color(0x40FFFFFF);
  static const Color glassBorder = Color(0x1A000000);
  static const Color textPrimary = Color(0xFF1A1B2E);
  static const Color textSecondary = Color(0xFF6B6E82);
  static const Color textHint = Color(0xFF9A9DB0);
}

class AppLightTheme {
  AppLightTheme._();

  static ThemeData get theme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppLightColors.scaffoldBg,
      primaryColor: AppColors.primary,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppLightColors.cardBg,
        error: AppColors.expense,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.headlineMedium.copyWith(
          color: AppLightColors.textPrimary,
        ),
        iconTheme: const IconThemeData(color: AppLightColors.textPrimary),
      ),
      cardTheme: CardThemeData(
        color: AppLightColors.cardBg,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.lg),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppLightColors.textHint,
      ),
    );
  }
}
