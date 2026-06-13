import 'package:flutter/material.dart';

import '../../../../design_system/tokens/app_colors.dart';

class FeedActions extends StatelessWidget {
  const FeedActions({
    super.key,
    required this.likeCount,
    required this.commentCount,
    required this.liked,
    this.onLikeTap,
    this.onCommentTap,
  });

  final int likeCount;
  final int commentCount;
  final bool liked;
  final VoidCallback? onLikeTap;
  final VoidCallback? onCommentTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onLikeTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                liked ? Icons.favorite : Icons.favorite_border,
                size: 20,
                color: liked ? AppColors.candyPink : AppColors.inkBlack,
              ),
              const SizedBox(width: 4),
              Text(
                '喜欢 $likeCount',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.inkBlack,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        GestureDetector(
          onTap: onCommentTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.chat_bubble_outline,
                  size: 18, color: AppColors.inkBlack),
              const SizedBox(width: 4),
              Text(
                '评论 $commentCount',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.inkBlack,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
