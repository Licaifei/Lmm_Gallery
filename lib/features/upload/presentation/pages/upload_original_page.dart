import 'package:flutter/material.dart';

import '../../../../design_system/components/brutal_button.dart';
import '../../../../design_system/components/brutal_card.dart';
import '../../../../design_system/components/sticker_badge.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../domain/upload_models.dart';
import '../widgets/upload_file_tile.dart';

class UploadOriginalPage extends StatelessWidget {
  const UploadOriginalPage({
    super.key,
    this.drafts = uploadOriginalMockDrafts,
  });

  final List<UploadAssetDraft> drafts;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paperWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.maybePop(context),
                    icon: const Icon(Icons.arrow_back, color: AppColors.inkBlack),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    '上传照片',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: AppColors.inkBlack,
                    ),
                  ),
                  const Spacer(),
                  const StickerBadge(
                    label: '原图',
                    backgroundColor: AppColors.candyGreen,
                    icon: Icons.verified,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              BrutalCard(
                backgroundColor: AppColors.candyYellow,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '原图保留，不破坏 EXIF',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppColors.inkBlack,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '上传链路只登记原文件，缩略图单独生成；Live Photo 会保留 HEIC/JPG + MOV 成对文件。',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.4,
                        fontWeight: FontWeight.w600,
                        color: AppColors.inkBlack.withValues(alpha: 0.72),
                      ),
                    ),
                    const SizedBox(height: 14),
                    BrutalButton(
                      label: '添加原图',
                      icon: const Icon(Icons.add_photo_alternate_outlined),
                      color: AppColors.candyBlue,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('文件选择功能开发中')),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                '上传队列',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.inkBlack,
                ),
              ),
              const SizedBox(height: 12),
              for (final draft in drafts) ...[
                UploadFileTile(
                  draft: draft,
                  onRetry: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('已加入重试队列')),
                    );
                  },
                ),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 4),
              const BrutalCard(
                backgroundColor: AppColors.candyGreen,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.lock_outline, color: AppColors.inkBlack),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '原图不会被压缩，缩略图仅用于浏览',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: AppColors.inkBlack,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
