import '../domain/feed_models.dart';

abstract final class HomeFeedMockData {
  HomeFeedMockData._();

  static final grandma = const PostAuthor(
    id: 'grandma',
    name: '奶奶',
    avatarUrl: 'https://i.pravatar.cc/150?img=32',
  );

  static final mom = const PostAuthor(
    id: 'mom',
    name: '妈妈',
    avatarUrl: 'https://i.pravatar.cc/150?img=45',
  );

  static final posts = [
    FeedPost(
      id: 'post-1',
      author: grandma,
      createdAt: '今天 10:28',
      content: '第一次自己扶着站起来啦',
      assets: [
        const FeedAsset(
          id: 'asset-1a',
          assetUrl: 'https://picsum.photos/seed/baby1/600/400',
          thumbnailUrl: 'https://picsum.photos/seed/baby1/600/400',
          type: 'image',
          width: 600,
          height: 400,
        ),
        const FeedAsset(
          id: 'asset-1b',
          assetUrl: 'https://picsum.photos/seed/baby2/300/300',
          thumbnailUrl: 'https://picsum.photos/seed/baby2/300/300',
          type: 'image',
          width: 300,
          height: 300,
        ),
        const FeedAsset(
          id: 'asset-1c',
          assetUrl: 'https://picsum.photos/seed/baby3/300/300',
          thumbnailUrl: 'https://picsum.photos/seed/baby3/300/300',
          type: 'image',
          width: 300,
          height: 300,
        ),
      ],
      likeCount: 12,
      commentCount: 3,
    ),
    FeedPost(
      id: 'post-2',
      author: mom,
      createdAt: '昨天 15:30',
      content: '今天去公园玩得特别开心，小宝贝第一次滑了滑梯！',
      assets: [
        const FeedAsset(
          id: 'asset-2a',
          assetUrl: 'https://picsum.photos/seed/park1/600/400',
          thumbnailUrl: 'https://picsum.photos/seed/park1/600/400',
          type: 'image',
          width: 600,
          height: 400,
        ),
        const FeedAsset(
          id: 'asset-2b',
          assetUrl: 'https://picsum.photos/seed/park2/300/300',
          thumbnailUrl: 'https://picsum.photos/seed/park2/300/300',
          type: 'image',
          width: 300,
          height: 300,
        ),
      ],
      likeCount: 8,
      commentCount: 5,
    ),
  ];
}
