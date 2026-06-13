import 'interaction_models.dart';

class InteractionReducer {
  const InteractionReducer();

  PostInteractionState toggleLikeOptimistic(PostInteractionState current) {
    final nextLiked = !current.liked;
    final nextCount = nextLiked
        ? current.likeCount + 1
        : (current.likeCount - 1).clamp(0, current.likeCount).toInt();

    return current.copyWith(
      liked: nextLiked,
      likeCount: nextCount,
      isSyncing: true,
      clearLastError: true,
    );
}
  PostInteractionState syncSucceeded(PostInteractionState current) {
    return current.copyWith(isSyncing: false, clearLastError: true);
  }

  PostInteractionState syncFailed({
    required PostInteractionState previous,
    required String error,
  }) {
    return previous.copyWith(isSyncing: false, lastError: error);
  }

  PostInteractionState addCommentLocal(PostInteractionState current) {
    return current.copyWith(commentCount: current.commentCount + 1);
  }
}
