import 'package:flutter/material.dart';

import '../../../../design_system/components/brutal_card.dart';
import '../../../../design_system/tokens/app_colors.dart';

class GreetingBanner extends StatelessWidget {
  const GreetingBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: BrutalCard(
        backgroundColor: AppColors.candyYellow,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '早上好，家人们！',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.inkBlack,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              '记录宝宝成长的每一个美好瞬间',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.inkBlack.withValues(alpha: 0.7),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
