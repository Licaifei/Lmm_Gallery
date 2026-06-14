import 'package:flutter/material.dart';

import '../../../interactions/domain/interaction_models.dart';
import '../../../interactions/domain/interaction_reducer.dart';
import '../../../post/presentation/pages/create_post_page.dart';
import '../../../upload/presentation/pages/upload_original_page.dart';
import '../../data/home_feed_mock_data.dart';
import '../../domain/feed_models.dart';
import '../widgets/feed_card.dart';
import '../widgets/greeting_banner.dart';
import '../widgets/home_bottom_nav.dart';
import '../widgets/home_fab_menu.dart';
import '../widgets/home_top_bar.dart';
import '../widgets/quick_action_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final InteractionReducer _interactionReducer = const InteractionReducer();
  HomeTab _currentTab = HomeTab.home;
  late List<FeedPost> _posts;
  bool _isFabOpen = false;

  @override
  void initState() {
    super.initState();
    _posts = List.of(HomeFeedMockData.posts);
  }

  void _onLikeTap(int index) {
    setState(() {
      final post = _posts[index];
      final next = _interactionReducer.toggleLikeOptimistic(
        PostInteractionState(
          postId: post.id,
          liked: post.liked,
          likeCount: post.likeCount,
          commentCount: post.commentCount,
        ),
      );
      _posts[index] = post.copyWith(
        liked: next.liked,
        likeCount: next.likeCount,
      );
    });
  }

  void _onCommentTap(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('评论 - 功能开发中 (${_posts[index].id})')),
    );
  }

  void _toggleFab() {
    setState(() => _isFabOpen = !_isFabOpen);
  }

  void _onUploadPhoto() {
    setState(() => _isFabOpen = false);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const UploadOriginalPage()),
    );
  }

  void _onCreatePost() {
    setState(() => _isFabOpen = false);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreatePostPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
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
          bottomNavigationBar: HomeBottomNav(
            currentTab: _currentTab,
            onTabChanged: (tab) => setState(() => _currentTab = tab),
          ),
        ),
        HomeFabMenu(
          isOpen: _isFabOpen,
          onToggle: _toggleFab,
          onUploadPhoto: _onUploadPhoto,
          onCreatePost: _onCreatePost,
        ),
      ],
    );
  }
}
