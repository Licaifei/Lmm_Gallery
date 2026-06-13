import 'package:flutter/material.dart';

import '../../../../design_system/components/brutal_button.dart';
import '../../../../design_system/components/brutal_card.dart';
import '../../../../design_system/tokens/app_borders.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../domain/post_editor_state.dart';
import '../widgets/post_asset_strip.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}
class _CreatePostPageState extends State<CreatePostPage> {
  final TextEditingController _controller = TextEditingController();
  PostEditorState _state = const PostEditorState();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _setContent(String value) {
    setState(() => _state = _state.copyWith(content: value));
  }

  void _addMockPhotos() {
    setState(
      () => _state = _state.copyWith(
        assetIds: const ['照片 1', '照片 2', '照片 3'],
      ),
    );
  }

  void _publish() {
    if (!_state.canPublish) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('动态发布功能开发中')),
    );
  }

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
                    icon: const Icon(Icons.close, color: AppColors.inkBlack),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    '发布动态',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: AppColors.inkBlack,
                    ),
                  ),
                  const Spacer(),
                  _PublishButton(
                    enabled: _state.canPublish,
                    onTap: _publish,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  _ChoiceChip(label: '小满', icon: Icons.child_care),
                  _ChoiceChip(label: '成长日常', icon: Icons.photo_album_outlined),
                ],
              ),
              const SizedBox(height: 16),
              BrutalCard(
                backgroundColor: AppColors.surfaceLight,
                child: TextField(
                  controller: _controller,
                  minLines: 5,
                  maxLines: 8,
                  onChanged: _setContent,
                  decoration: const InputDecoration(
                    hintText: '记录这一刻...',
                    border: InputBorder.none,
                  ),
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.45,
                    fontWeight: FontWeight.w600,
                    color: AppColors.inkBlack,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  const Text(
                    '照片',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: AppColors.inkBlack,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '已选 ${_state.assetIds.length}/9',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.inkBlack.withValues(alpha: 0.58),
                    ),
                  ),
                  const Spacer(),
                  BrutalButton(
                    label: '添加照片',
                    icon: const Icon(Icons.add_photo_alternate_outlined, size: 18),
                    color: AppColors.candyBlue,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    onTap: _addMockPhotos,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              PostAssetStrip(assetLabels: _state.assetIds),
            ],
          ),
        ),
      ),
    );
  }
}

class _PublishButton extends StatelessWidget {
  const _PublishButton({
    required this.enabled,
    required this.onTap,
  });

  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Opacity(
        opacity: enabled ? 1 : 0.45,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.candyPink,
            border: AppBorders.brutal,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Text(
              '发布',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: AppColors.inkBlack,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  const _ChoiceChip({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.candyGreen,
        border: AppBorders.brutal,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.inkBlack),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: AppColors.inkBlack,
            ),
          ),
        ],
      ),
    );
  }
}
