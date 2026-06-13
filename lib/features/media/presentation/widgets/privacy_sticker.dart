import 'package:flutter/material.dart';

import '../../../../design_system/components/sticker_badge.dart';
import '../../../../design_system/tokens/app_colors.dart';

class PrivacySticker extends StatelessWidget {
  const PrivacySticker({super.key});

  @override
  Widget build(BuildContext context) {
    return const StickerBadge(
      label: '仅家人可见',
      backgroundColor: AppColors.candyGreen,
      icon: Icons.lock_outline,
      rotation: -3.0,
    );
  }
}
