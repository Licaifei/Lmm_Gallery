class FeedAsset {
  final String id;
  final String assetUrl;
  final String thumbnailUrl;
  final String type;
  final double? width;
  final double? height;

  const FeedAsset({
    required this.id,
    required this.assetUrl,
    required this.thumbnailUrl,
    this.type = 'image',
    this.width,
    this.height,
  });
}

class PostAuthor {
  final String id;
  final String name;
  final String avatarUrl;

  const PostAuthor({
    required this.id,
    required this.name,
    required this.avatarUrl,
  });
}

class FeedPost {
  final String id;
  final PostAuthor author;
  final String createdAt;
  final String content;
  final List<FeedAsset> assets;
  final int likeCount;
  final int commentCount;
  final bool liked;

  const FeedPost({
    required this.id,
    required this.author,
    required this.createdAt,
    required this.content,
    this.assets = const [],
    this.likeCount = 0,
    this.commentCount = 0,
    this.liked = false,
  });

  FeedPost copyWith({bool? liked, int? likeCount}) {
    return FeedPost(
      id: id,
      author: author,
      createdAt: createdAt,
      content: content,
      assets: assets,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount,
      liked: liked ?? this.liked,
    );
  }
}
