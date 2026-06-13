# Feed Interaction Reducer Integration Spec

## 目标

把 `InteractionReducer` 接入首页 Feed 点赞逻辑，移除 `HomePage` 内部手写点赞计数加减逻辑。

本任务只做本地状态接入，不接入后端 API、失败回滚提示或评论面板。

## 设计上下文

- `lib/features/interactions/domain/interaction_reducer.dart` 已提供点赞乐观切换逻辑。
- `FeedPost` 已有 `liked`、`likeCount`、`commentCount` 字段。
- 当前 `HomePage._onLikeTap` 直接手写 `wasLiked ? post.likeCount - 1 : post.likeCount + 1`。
- 产品要求点赞/评论后续要走可测试的乐观更新 reducer。

## 允许文件

- `lib/features/home/presentation/pages/home_page.dart`
- `test/features/home/home_page_test.dart`
- `.handoff/T009.done.json`

## 禁止范围

- 不改 `lib/features/interactions/**`。
- 不改 `lib/features/home/domain/feed_models.dart`。
- 不改上传、发布、预览页面。
- 不引入第三方依赖。
- 不实现真实 API、异步失败回滚、评论列表。
- 不 push，不提交。

## 功能要求

- `HomePage` 持有或使用 `InteractionReducer`。
- `_onLikeTap` 必须通过 `InteractionReducer.toggleLikeOptimistic` 计算下一状态。
- 将 reducer 输出同步回当前 `FeedPost` 的 `liked` 和 `likeCount`。
- 现有点赞 UI 行为保持不变：
  - 初始 `喜欢 12`。
  - 点击后变 `喜欢 13`。
  - 再点击回到 `喜欢 12`。
- 点赞计数不得因为取消点赞低于 0；如当前页面无法构造该场景，至少不要引入会导致负数的本地逻辑。

## 模块交互预期

- `HomePage` 负责把 `FeedPost` 转成 `PostInteractionState`，调用 reducer，再写回 `FeedPost.copyWith`。
- reducer 不依赖 widget，不被修改。
- `FeedActions` API 不变。

## 测试要求

- 保留并通过现有 `Like button toggles count from 12 to 13` 测试。
- 如需要，可在 `home_page_test.dart` 增加一条断言，证明点击两次能回到原计数。

## 验收命令

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/home/home_page_test.dart
```
