import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../widgets/live_photo_badge.dart';
import '../widgets/original_photo_button.dart';
import '../widgets/privacy_sticker.dart';

class PhotoPreviewPage extends StatefulWidget {
  const PhotoPreviewPage({super.key});

  @override
  State<PhotoPreviewPage> createState() => _PhotoPreviewPageState();
}

class _PhotoPreviewPageState extends State<PhotoPreviewPage> {
  OriginalPhotoState _originalState = OriginalPhotoState.notLoaded;

  void _onViewOriginal() {
    if (_originalState != OriginalPhotoState.notLoaded &&
        _originalState != OriginalPhotoState.failed) {
      return;
    }

    setState(() => _originalState = OriginalPhotoState.loading);

    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() => _originalState = OriginalPhotoState.ready);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.inkBlack,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Center photo placeholder
            Center(
              child: Container(
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.55,
                margin: const EdgeInsets.symmetric(horizontal: AppSpacing.x4),
                decoration: BoxDecoration(
                  color: const Color(0xFF2A2A2A),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Icon(
                    Icons.photo_outlined,
                    size: 64,
                    color: Color(0xFF555555),
                  ),
                ),
              ),
            ),

            // Top bar
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.x2,
                  vertical: AppSpacing.x2,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    const Expanded(
                      child: Text(
                        '预览',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.more_horiz, color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),

            // Live Photo badge - top left near photo
            const Positioned(
              top: 100,
              left: AppSpacing.x4,
              child: LivePhotoBadge(),
            ),

            // Privacy sticker - bottom area of photo
            Positioned(
              top: MediaQuery.of(context).size.height * 0.45,
              right: AppSpacing.x4,
              child: const PrivacySticker(),
            ),

            // Bottom section
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.x4,
                  AppSpacing.x3,
                  AppSpacing.x4,
                  AppSpacing.x6,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      '今天 10:28 · 奶奶上传',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFFAAAAAA),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.x4),
                    OriginalPhotoButton(
                      state: _originalState,
                      onTap: _onViewOriginal,
                    ),
                    const SizedBox(height: AppSpacing.x2),
                    const Text(
                      '原图 12.4 MB',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF888888),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
