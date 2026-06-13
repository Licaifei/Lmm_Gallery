import 'package:flutter/material.dart';

import '../../../../design_system/components/brutal_button.dart';
import '../../../../design_system/tokens/app_borders.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_shadows.dart';
import '../../domain/upload_models.dart';

class UploadFileTile extends StatelessWidget {
  const UploadFileTile({
    super.key,
    required this.draft,
    this.onRetry,
  });

  final UploadAssetDraft draft;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (draft.status) {
      UploadDraftStatus.ready => AppColors.candyGreen,
      UploadDraftStatus.livePhotoPaired => AppColors.candyBlue,
      UploadDraftStatus.failed => AppColors.candyPink,
    };

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        border: AppBorders.brutal,
        borderRadius: BorderRadius.circular(10),
        boxShadow: AppShadows.brutal,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: statusColor,
              border: AppBorders.brutal,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              draft.isLivePhoto ? Icons.motion_photos_on : Icons.image,
              color: AppColors.inkBlack,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  draft.fileName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.inkBlack,
                  ),
                ),
                if (draft.companionFileName != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    draft.companionFileName!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.inkBlack.withValues(alpha: 0.58),
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _MiniTag(label: draft.kindLabel, color: AppColors.candyYellow),
                    _MiniTag(label: draft.sizeLabel, color: AppColors.paperWhite),
                    _MiniTag(label: draft.statusLabel, color: statusColor),
                  ],
                ),
              ],
            ),
          ),
          if (draft.canRetry) ...[
            const SizedBox(width: 8),
            BrutalButton(
              label: '重试',
              color: AppColors.candyYellow,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              onTap: onRetry,
            ),
          ],
        ],
      ),
    );
  }
}
class _MiniTag extends StatelessWidget {
  const _MiniTag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: AppColors.inkBlack, width: 1.5),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: AppColors.inkBlack,
        ),
      ),
    );
  }
}
