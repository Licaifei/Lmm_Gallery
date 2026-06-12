import 'package:flutter/widgets.dart';

import 'app_colors.dart';

class AppBorders {
  AppBorders._();

  static const width2 = 2.0;
  static const width3 = 3.0;
  static const width4 = 4.0;

  static const brutalBlack = BorderSide(
    color: AppColors.inkBlack,
    width: width3,
  );

  static const brutalBlackThin = BorderSide(
    color: AppColors.inkBlack,
    width: width2,
  );

  static const brutalBlackThick = BorderSide(
    color: AppColors.inkBlack,
    width: width4,
  );

  static Border get brutal => Border.all(
        color: AppColors.inkBlack,
        width: width3,
      );
}
