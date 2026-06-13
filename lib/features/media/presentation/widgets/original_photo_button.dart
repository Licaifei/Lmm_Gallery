import 'package:flutter/material.dart';

import '../../../../design_system/components/brutal_button.dart';
import '../../../../design_system/tokens/app_colors.dart';

enum OriginalPhotoState { notLoaded, loading, ready, failed }

class OriginalPhotoButton extends StatelessWidget {
  const OriginalPhotoButton({super.key, required this.state, this.onTap});

  final OriginalPhotoState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    switch (state) {
      case OriginalPhotoState.notLoaded:
        return BrutalButton(
          label: '查看原图',
          icon: const Icon(Icons.download, size: 18),
          color: AppColors.candyYellow,
          onTap: onTap,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        );
      case OriginalPhotoState.loading:
        return _LoadingButton();
      case OriginalPhotoState.ready:
        return _ReadyIndicator();
      case OriginalPhotoState.failed:
        return BrutalButton(
          label: '加载失败，点按重试',
          icon: const Icon(Icons.refresh, size: 18),
          color: AppColors.candyPink,
          onTap: onTap,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        );
    }
  }
}

class _LoadingButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.candyYellow,
        border: Border.all(color: AppColors.inkBlack, width: 3),
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: AppColors.inkBlack,
            offset: Offset(4, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: AppColors.inkBlack,
            ),
          ),
          SizedBox(width: 10),
          Text(
            '正在加载原图',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.inkBlack,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadyIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.candyGreen,
        border: Border.all(color: AppColors.inkBlack, width: 3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle, size: 18, color: AppColors.inkBlack),
          SizedBox(width: 8),
          Text(
            '已缓存，可离线查看',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.inkBlack,
            ),
          ),
        ],
      ),
    );
  }
}
