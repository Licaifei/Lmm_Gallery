import 'package:flutter/material.dart';

import '../../../../design_system/components/brutal_card.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../domain/feed_models.dart';
import 'feed_actions.dart';
import 'feed_image_grid.dart';

class FeedCard extends StatelessWidget {
  const FeedCard({
    super.key,
    required this.post,
    this.onLikeTap,
    this.onCommentTap,
    this.onImageTap,
  });

  final FeedPost post;
  final VoidCallback? onLikeTap;
  final VoidCallback? onCommentTap;
  final VoidCallback? onImageTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: BrutalCard(
        backgroundColor: AppColors.paperWhite,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _authorRow(),
            const SizedBox(height: 10),
            Text(
              post.content,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.inkBlack,
                  ),
            ),
            if (post.assets.isNotEmpty) ...[
              const SizedBox(height: 10),
              GestureDetector(
                onTap: onImageTap,
                child: FeedImageGrid(assets: post.assets),
              ),
            ],
            const SizedBox(height: 12),
            FeedActions(
              likeCount: post.likeCount,
              commentCount: post.commentCount,
              liked: post.liked,
              onLikeTap: onLikeTap,
              onCommentTap: onCommentTap,
            ),
          ],
        ),
      ),
    );
  }

  Widget _authorRow() {
    return Row(
      children: [
        ClipOval(
          child: Image.network(
            post.author.avatarUrl,
            width: 28,
            height: 28,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 28,
              height: 28,
              color: AppColors.candyYellow,
              child:
                  const Icon(Icons.person, size: 16, color: AppColors.inkBlack),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          post.author.name,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.inkBlack,
          ),
        ),
        const Spacer(),
        Text(
          post.createdAt,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.inkBlack.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }
}
