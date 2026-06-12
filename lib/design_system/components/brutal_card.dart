import 'package:flutter/material.dart';

import '../tokens/app_borders.dart';
import '../tokens/app_shadows.dart';

class BrutalCard extends StatelessWidget {
  const BrutalCard({
    super.key,
    required this.child,
    this.padding,
    this.backgroundColor,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor ?? Theme.of(context).colorScheme.surface,
        border: AppBorders.brutal,
        borderRadius: BorderRadius.circular(12),
        boxShadow: AppShadows.brutal,
      ),
      child: child,
    );
  }
}
