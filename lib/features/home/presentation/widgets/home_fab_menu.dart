import 'package:flutter/material.dart';

import '../../../../design_system/tokens/app_borders.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_shadows.dart';

class HomeFabMenu extends StatelessWidget {
  const HomeFabMenu({
    super.key,
    required this.isOpen,
    required this.onToggle,
    required this.onUploadPhoto,
    required this.onCreatePost,
  });

  final bool isOpen;
  final VoidCallback onToggle;
  final VoidCallback onUploadPhoto;
  final VoidCallback onCreatePost;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Stack(
      children: [
        if (isOpen)
          Positioned.fill(
            child: GestureDetector(
              onTap: onToggle,
              child: Container(
                color: AppColors.inkBlack.withValues(alpha: 0.4),
              ),
            ),
          ),
        Positioned(
          right: 16,
          bottom: 16 + 56 + bottomInset,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (isOpen) ...[
                _FabMenuItem(
                  icon: Icons.cloud_upload_outlined,
                  label: '上传照片',
                  subtitle: '原图保留',
                  color: AppColors.candyBlue,
                  onTap: onUploadPhoto,
                ),
                const SizedBox(height: 12),
                _FabMenuItem(
                  icon: Icons.edit_note,
                  label: '发布动态',
                  subtitle: '写下这一刻',
                  color: AppColors.candyYellow,
                  onTap: onCreatePost,
                ),
                const SizedBox(height: 12),
              ],
              GestureDetector(
                onTap: onToggle,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.candyPink,
                    border: AppBorders.brutal,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: AppShadows.brutal,
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 150),
                    child: Icon(
                      isOpen ? Icons.close : Icons.add,
                      key: ValueKey(isOpen),
                      color: AppColors.inkBlack,
                      size: 28,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FabMenuItem extends StatelessWidget {
  const _FabMenuItem({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minWidth: 160, minHeight: 52),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: color,
          border: AppBorders.brutal,
          borderRadius: BorderRadius.circular(12),
          boxShadow: AppShadows.brutal,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 22, color: AppColors.inkBlack),
            const SizedBox(width: 10),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.inkBlack,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.inkBlack.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
