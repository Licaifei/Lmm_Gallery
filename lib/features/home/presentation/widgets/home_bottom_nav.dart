import 'package:flutter/material.dart';

import '../../../../design_system/tokens/app_borders.dart';
import '../../../../design_system/tokens/app_colors.dart';

enum HomeTab { home, album, milestones, profile }

class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({
    super.key,
    required this.currentTab,
    required this.onTabChanged,
  });

  final HomeTab currentTab;
  final ValueChanged<HomeTab> onTabChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.paperWhite,
        border: Border(top: AppBorders.brutalBlackThin),
      ),
      padding: const EdgeInsets.only(bottom: 4, top: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _tabItem(HomeTab.home, '首页', Icons.home_filled),
          _tabItem(HomeTab.album, '相册', Icons.photo_library_outlined),
          _tabItem(HomeTab.milestones, '大事记', Icons.auto_awesome_outlined),
          _tabItem(HomeTab.profile, '我的', Icons.person_outline),
        ],
      ),
    );
  }

  Widget _tabItem(HomeTab tab, String label, IconData icon) {
    final selected = currentTab == tab;
    return GestureDetector(
      onTap: () => onTabChanged(tab),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: selected
                  ? AppColors.inkBlack
                  : AppColors.inkBlack.withValues(alpha: 0.35),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected
                    ? AppColors.inkBlack
                    : AppColors.inkBlack.withValues(alpha: 0.35),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
