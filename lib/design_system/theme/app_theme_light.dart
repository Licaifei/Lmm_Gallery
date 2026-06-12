import 'package:flutter/material.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_borders.dart';

ThemeData buildLightTheme() {
  final scheme = const ColorScheme.light(
    primary: AppColors.inkBlack,
    secondary: AppColors.candyGreen,
    surface: AppColors.paperWhite,
    onSurface: AppColors.inkBlack,
    error: AppColors.error,
  );

  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.paperWhite,
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.candyYellow,
      foregroundColor: AppColors.inkBlack,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: AppBorders.brutalBlack,
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
  );
}
