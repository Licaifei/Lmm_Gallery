import 'package:flutter/material.dart';

import '../tokens/app_borders.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_shadows.dart';

class StickerBadge extends StatelessWidget {
  const StickerBadge({
    super.key,
    required this.label,
    this.backgroundColor = AppColors.candyYellow,
    this.rotation = -4.0,
    this.icon,
  });

  final String label;
  final Color backgroundColor;
  final double rotation;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: rotation * (3.14159 / 180),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: AppBorders.brutal,
          borderRadius: BorderRadius.circular(4),
          boxShadow: AppShadows.brutal,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 12, color: AppColors.inkBlack),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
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
