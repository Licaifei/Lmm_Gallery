import 'package:flutter/material.dart';

import '../../../../design_system/tokens/app_borders.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../data/home_feed_mock_data.dart';
import '../../domain/feed_models.dart';
import '../widgets/feed_card.dart';
import '../widgets/greeting_banner.dart';
import '../widgets/home_bottom_nav.dart';
import '../widgets/home_top_bar.dart';
import '../widgets/quick_action_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  HomeTab _currentTab = HomeTab.home;
  late List<FeedPost> _posts;

  @override
  void initState() {
    super.initState();
    _posts = List.of(HomeFeedMockData.posts);
  }

  void _onLikeTap(int index) {
    setState(() {
      final post = _posts[index];
      final wasLiked = post.liked;
      _posts[index] = post.copyWith(
        liked: !wasLiked,
        likeCount: wasLiked ? post.likeCount - 1 : post.likeCount + 1,
      );
    });
  }

  void _onCommentTap(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('评论 - 功能开发中 (${_posts[index].id})')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {},
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    const HomeTopBar(),
                    const SizedBox(height: 12),
                    const GreetingBanner(),
                    const SizedBox(height: 16),
                    const QuickActionTile(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final post = _posts[index];
                    return Padding(
                      padding: EdgeInsets.only(
                          bottom: index < _posts.length - 1 ? 12 : 0),
                      child: FeedCard(
                        post: post,
                        onLikeTap: () => _onLikeTap(index),
                        onCommentTap: () => _onCommentTap(index),
                      ),
                    );
                  },
                  childCount: _posts.length,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 80)),
            ],
          ),
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('展开快捷操作')),
          );
        },
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.candyPink,
            border: AppBorders.brutal,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: AppColors.inkBlack,
                offset: Offset(3, 3),
                blurRadius: 0,
              ),
            ],
          ),
          child: const Icon(Icons.add, color: AppColors.inkBlack, size: 28),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: HomeBottomNav(
        currentTab: _currentTab,
        onTabChanged: (tab) => setState(() => _currentTab = tab),
      ),
    );
  }
}
