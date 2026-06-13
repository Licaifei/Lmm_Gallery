import 'package:flutter_test/flutter_test.dart';
import 'package:lmm_gallery/features/interactions/domain/interaction_models.dart';
import 'package:lmm_gallery/features/interactions/domain/interaction_reducer.dart';

void main() {
  const reducer = InteractionReducer();

  test('optimistically likes a post', () {
    const current = PostInteractionState(
      postId: 'post-1',
      liked: false,
      likeCount: 2,
      commentCount: 1,
    );

    final next = reducer.toggleLikeOptimistic(current);

    expect(next.liked, isTrue);
    expect(next.likeCount, 3);
    expect(next.isSyncing, isTrue);
  });

  test('unlike never creates a negative count', () {
    const current = PostInteractionState(
      postId: 'post-1',
      liked: true,
      likeCount: 0,
      commentCount: 1,
    );

    final next = reducer.toggleLikeOptimistic(current);

    expect(next.liked, isFalse);
    expect(next.likeCount, 0);
  });

  test('sync success clears error and syncing flag', () {
    const current = PostInteractionState(
      postId: 'post-1',
      liked: true,
      likeCount: 3,
      commentCount: 1,
      isSyncing: true,
      lastError: '网络错误',
    );

    final next = reducer.syncSucceeded(current);

    expect(next.isSyncing, isFalse);
    expect(next.lastError, isNull);
  });

  test('sync failure rolls back and records error', () {
    const previous = PostInteractionState(
      postId: 'post-1',
      liked: false,
      likeCount: 2,
      commentCount: 1,
    );

    final next = reducer.syncFailed(
      previous: previous,
      error: '点赞失败，已回滚',
    );

    expect(next.liked, isFalse);
    expect(next.likeCount, 2);
    expect(next.isSyncing, isFalse);
    expect(next.lastError, '点赞失败，已回滚');
  });

  test('local comment increments comment count', () {
    const current = PostInteractionState(
      postId: 'post-1',
      liked: false,
      likeCount: 2,
      commentCount: 1,
    );

    final next = reducer.addCommentLocal(current);

    expect(next.commentCount, 2);
  });
}
