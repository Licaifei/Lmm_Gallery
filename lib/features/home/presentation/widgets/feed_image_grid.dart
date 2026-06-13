import 'package:flutter/material.dart';

import '../../../../design_system/tokens/app_colors.dart';
import '../../domain/feed_models.dart';

class FeedImageGrid extends StatelessWidget {
  const FeedImageGrid({super.key, required this.assets});

  final List<FeedAsset> assets;

  @override
  Widget build(BuildContext context) {
    if (assets.isEmpty) return const SizedBox.shrink();

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: _buildLayout(context),
    );
  }

  Widget _buildLayout(BuildContext context) {
    final count = assets.length;

    if (count == 1) {
      return AspectRatio(
        aspectRatio: 3 / 2,
        child: _imageTile(assets[0]),
      );
    }

    if (count == 2 || count == 3) {
      return Column(
        children: [
          AspectRatio(
            aspectRatio: 3 / 2,
            child: _imageTile(assets[0]),
          ),
          const SizedBox(height: 4),
          SizedBox(
            height: 120,
            child: Row(
              children: List.generate(
                count - 1,
                (i) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: i == 0 ? 0 : 4),
                    child: _imageTile(assets[i + 1]),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return Wrap(
      spacing: 4,
      runSpacing: 4,
      children: assets
          .map((asset) => SizedBox(
                width: (MediaQuery.of(context).size.width - 56) / 3,
                height: (MediaQuery.of(context).size.width - 56) / 3,
                child: _imageTile(asset),
              ))
          .toList(),
    );
  }

  Widget _imageTile(FeedAsset asset) {
    return Image.network(
      asset.thumbnailUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, __, ___) => Container(
        color: AppColors.candyYellow.withValues(alpha: 0.3),
        child: const Center(
          child: Icon(Icons.image, color: AppColors.inkBlack),
        ),
      ),
      loadingBuilder: (_, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          color: AppColors.candyYellow.withValues(alpha: 0.15),
          child: const Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.inkBlack,
              ),
            ),
          ),
        );
      },
    );
  }
}
