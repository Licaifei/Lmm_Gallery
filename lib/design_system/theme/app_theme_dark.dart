import 'package:flutter/material.dart';

import '../tokens/app_colors.dart';

ThemeData buildDarkTheme() {
  final scheme = const ColorScheme.dark(
    primary: AppColors.primary500,
    secondary: AppColors.accentGreen,
    surface: AppColors.surfaceDark,
    onSurface: AppColors.textPrimaryDark,
    error: AppColors.error,
  );

  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.bgDark,
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.accentGreen,
      foregroundColor: Colors.white,
    ),
  );
}
