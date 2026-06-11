import 'package:flutter/material.dart';

import '../tokens/app_colors.dart';

ThemeData buildLightTheme() {
  final scheme = const ColorScheme.light(
    primary: AppColors.primary500,
    secondary: AppColors.accentGreen,
    surface: AppColors.surfaceLight,
    onSurface: AppColors.textPrimaryLight,
    error: AppColors.error,
  );

  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.bgLight,
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.accentGreen,
      foregroundColor: Colors.white,
    ),
  );
}
