import 'package:flutter/material.dart';

import '../../../../design_system/components/brutal_button.dart';
import '../../../../design_system/tokens/app_colors.dart';

class QuickActionTile extends StatelessWidget {
  const QuickActionTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: BrutalButton(
              label: '发布动态',
              color: AppColors.candyBlue,
              icon: const Icon(Icons.edit_note,
                  size: 20, color: AppColors.inkBlack),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('发布动态 - 功能开发中')),
                );
              },
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: BrutalButton(
              label: '上传照片',
              color: AppColors.candyGreen,
              icon: const Icon(Icons.cloud_upload_outlined,
                  size: 20, color: AppColors.inkBlack),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('上传照片 - 功能开发中')),
                );
              },
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}
