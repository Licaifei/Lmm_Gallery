class PostInteractionState {
  const PostInteractionState({
    required this.postId,
    required this.liked,
    required this.likeCount,
    required this.commentCount,
    this.isSyncing = false,
    this.lastError,
  });

  final String postId;
  final bool liked;
  final int likeCount;
  final int commentCount;
  final bool isSyncing;
  final String? lastError;

  PostInteractionState copyWith({
    bool? liked,
    int? likeCount,
    int? commentCount,
    bool? isSyncing,
    String? lastError,
    bool clearLastError = false,
  }) {
    return PostInteractionState(
      postId: postId,
      liked: liked ?? this.liked,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount ?? this.commentCount,
      isSyncing: isSyncing ?? this.isSyncing,
      lastError: clearLastError ? null : lastError ?? this.lastError,
    );
  }
}
