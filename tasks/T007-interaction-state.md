# T007 Interaction State

## 目标

按 `spec/06-interaction-state-spec.md` 实现点赞/评论乐观更新纯 Dart 状态逻辑。

## 读取上下文

进入后台 worktree 后，必须先运行：

```powershell
git merge --ff-only work
Test-Path tasks/T007-interaction-state.md
Test-Path spec/06-interaction-state-spec.md
```

如果不能快进到 `work` 或任务/spec 文件不存在，停止并写入 `.handoff/T007.done.json`，状态为 `blocked`。

必须先读：

- `spec/06-interaction-state-spec.md`
- `baby_album_app_design.md` 中 `4.5 点赞与评论`、`13.7 交互一致性约束`、`18.5 D. 点赞与评论`

## 允许修改文件

- `lib/features/interactions/domain/interaction_models.dart`
- `lib/features/interactions/domain/interaction_reducer.dart`
- `test/features/interactions/interaction_reducer_test.dart`
- `.handoff/T007.done.json`

## 禁止范围

- 不改 `lib/features/home/**`。
- 不改 `lib/features/upload/**` 或 `lib/features/post/**`。
- 不引入第三方依赖。
- 不实现真实 API、缓存或通知。
- 不 push，不提交。

## 验收测试

运行可用命令：

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/interactions/interaction_reducer_test.dart
```

## 完成后输出

写入 `.handoff/T007.done.json`，字段必须包含：

- `task_id`: `T007`
- `status`: `done` 或 `blocked`
- `worktree`
- `branch`
- `changed_files`
- `commands`
- `tests`
- `risks`
- `notes`

