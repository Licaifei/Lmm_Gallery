# T009 Feed Interaction Reducer Integration

## 目标

按 `spec/08-feed-interaction-reducer-integration-spec.md` 把 `InteractionReducer` 接入首页点赞逻辑。

## 读取上下文

进入后台 worktree 后，必须先运行：

```powershell
git merge --ff-only work
Test-Path tasks/T009-feed-interaction-reducer-integration.md
Test-Path spec/08-feed-interaction-reducer-integration-spec.md
Test-Path lib/features/interactions/domain/interaction_reducer.dart
```

如果不能快进到 `work` 或任一文件不存在，停止并写入 `.handoff/T009.done.json`，状态为 `blocked`。

必须先读：

- `spec/08-feed-interaction-reducer-integration-spec.md`
- `lib/features/home/presentation/pages/home_page.dart`
- `lib/features/interactions/domain/interaction_models.dart`
- `lib/features/interactions/domain/interaction_reducer.dart`
- `test/features/home/home_page_test.dart`

## 允许修改文件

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

## 验收测试

运行可用命令：

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/home/home_page_test.dart
```

如果 Dart/Flutter 命令卡住或不可用，写入 handoff 的 `risks`，但仍需完成代码和测试文件。

## 完成后输出

写入 `.handoff/T009.done.json`，字段必须包含：

- `task_id`: `T009`
- `status`: `done` 或 `blocked`
- `worktree`
- `branch`
- `head_commit`
- `changed_files`
- `commands`
- `tests`
- `risks`
- `notes`
