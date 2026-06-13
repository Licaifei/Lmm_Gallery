import 'package:flutter/material.dart';

import '../../../../design_system/tokens/app_borders.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_shadows.dart';

class PostAssetStrip extends StatelessWidget {
  const PostAssetStrip({
    super.key,
    required this.assetLabels,
  });

  final List<String> assetLabels;

  @override
  Widget build(BuildContext context) {
    final labels = assetLabels.isEmpty
        ? const ['候选照片 1', '候选照片 2', '候选照片 3']
        : assetLabels;

    return SizedBox(
      height: 92,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: labels.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final color = switch (index % 3) {
            0 => AppColors.candyBlue,
            1 => AppColors.candyPink,
            _ => AppColors.candyYellow,
          };
          return Container(
            width: 92,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color,
              border: AppBorders.brutal,
              borderRadius: BorderRadius.circular(10),
              boxShadow: AppShadows.brutal,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.image_outlined, color: AppColors.inkBlack),
                const SizedBox(height: 6),
                Text(
                  labels[index],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: AppColors.inkBlack,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
