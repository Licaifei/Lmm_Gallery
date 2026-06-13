# Interaction State Spec

## 目标

实现点赞/评论的本地状态模型和乐观更新 reducer，为后续 FeedCard 真实交互接入做准备。

本任务只做纯 Dart 领域逻辑和测试，不改 UI 页面，不接入后端 API。

## 设计上下文

- 产品要求点赞/评论本地乐观更新，失败自动回滚并提示。
- 当前 `FeedPost` 已有 `liked`、`likeCount`、`commentCount` 字段，但缺少独立可测试的交互状态逻辑。
- 后续集成任务可把 reducer 接入 `FeedCard`。

## 允许文件

- `lib/features/interactions/domain/interaction_models.dart`
- `lib/features/interactions/domain/interaction_reducer.dart`
- `test/features/interactions/interaction_reducer_test.dart`

## 禁止范围

- 不改 `lib/features/home/**`。
- 不改上传或发布动态任务文件。
- 不引入第三方依赖。
- 不实现真实 API、缓存或通知。

## 功能要求

- 定义 `PostInteractionState`，字段至少包括：
  - `postId`
  - `liked`
  - `likeCount`
  - `commentCount`
  - `isSyncing`
  - `lastError`
- 提供点赞乐观切换：
  - 未点赞 -> 点赞，计数 +1，`isSyncing=true`。
  - 已点赞 -> 取消点赞，计数 -1，但不得低于 0，`isSyncing=true`。
- 提供同步成功处理：清空 `lastError`，`isSyncing=false`。
- 提供同步失败回滚：恢复到传入的前一状态，写入错误文案，`isSyncing=false`。
- 提供本地评论新增：评论计数 +1。
- 所有模型应不可变，提供 `copyWith` 或等价方式。

## 模块交互预期

- reducer 不依赖 Flutter widget。
- reducer 不知道 SnackBar/Toast，由 UI 层根据 `lastError` 提示。
- reducer 不直接引用 `FeedPost`，避免和首页 UI 并行任务冲突。

## 测试要求

- Unit test 覆盖：
  - 点赞乐观更新。
  - 取消点赞不产生负数。
  - 同步成功清空错误。
  - 同步失败回滚前一状态并记录错误。
  - 新增评论计数 +1。

## 验收命令

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/interactions/interaction_reducer_test.dart
```

