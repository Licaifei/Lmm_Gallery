import 'package:flutter/widgets.dart';

import 'app_colors.dart';

class AppShadows {
  AppShadows._();

  static const brutal = <BoxShadow>[
    BoxShadow(
      color: AppColors.inkBlack,
      offset: Offset(4, 4),
      blurRadius: 0,
    ),
  ];

  static const brutalDeep = <BoxShadow>[
    BoxShadow(
      color: AppColors.inkBlack,
      offset: Offset(5, 5),
      blurRadius: 0,
    ),
  ];

  static const brutalNone = <BoxShadow>[];
}
