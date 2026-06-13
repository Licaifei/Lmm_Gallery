import 'package:flutter/material.dart';

import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_borders.dart';
import '../../../../design_system/tokens/app_shadows.dart';

class LivePhotoBadge extends StatelessWidget {
  const LivePhotoBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -5 * (3.14159 / 180),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.candyYellow,
          border: AppBorders.brutal,
          borderRadius: BorderRadius.circular(4),
          boxShadow: AppShadows.brutal,
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.circle, size: 8, color: AppColors.inkBlack),
            SizedBox(width: 6),
            Text(
              'Live Photo',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.inkBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
