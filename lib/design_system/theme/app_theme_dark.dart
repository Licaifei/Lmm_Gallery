import 'package:flutter/material.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_borders.dart';

ThemeData buildDarkTheme() {
  final scheme = const ColorScheme.dark(
    primary: AppColors.candyGreen,
    secondary: AppColors.candyBlue,
    surface: AppColors.inkBlack,
    onSurface: AppColors.paperWhite,
    error: AppColors.error,
  );

  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.inkBlack,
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
