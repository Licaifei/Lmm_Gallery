import 'package:flutter/material.dart';

import '../tokens/app_borders.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_shadows.dart';

class BrutalButton extends StatefulWidget {
  const BrutalButton({
    super.key,
    required this.label,
    this.icon,
    this.color = AppColors.candyYellow,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  });

  final String label;
  final Widget? icon;
  final Color color;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  State<BrutalButton> createState() => _BrutalButtonState();
}

class _BrutalButtonState extends State<BrutalButton> {
  bool _pressed = false;

  void _onTapDown(TapDownDetails details) => setState(() => _pressed = true);

  void _onTapUp(TapUpDetails details) {
    setState(() => _pressed = false);
    widget.onTap?.call();
  }

  void _onTapCancel() => setState(() => _pressed = false);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
        padding: widget.padding,
        transform: _pressed
            ? (Matrix4.identity()..translateByDouble(2.0, 2.0, 0.0, 0.0))
            : Matrix4.identity(),
        decoration: BoxDecoration(
          color: widget.color,
          border: AppBorders.brutal,
          borderRadius: BorderRadius.circular(8),
          boxShadow: _pressed ? null : AppShadows.brutal,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.icon != null) ...[
              widget.icon!,
              const SizedBox(width: 6),
            ],
            Text(
              widget.label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.inkBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
