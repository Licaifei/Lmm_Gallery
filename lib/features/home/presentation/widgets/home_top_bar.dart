import 'package:flutter/material.dart';

import '../../../../design_system/components/sticker_badge.dart';
import '../../../../design_system/tokens/app_colors.dart';

class HomeTopBar extends StatelessWidget {
  const HomeTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Text(
            'Lmm Gallery',
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.inkBlack,
                ),
          ),
          const SizedBox(width: 6),
          const StickerBadge(
            label: '仅家人可见',
            backgroundColor: AppColors.candyGreen,
            icon: Icons.lock,
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
