# T006 Create Post Editor

## 目标

按 `spec/05-create-post-editor-spec.md` 实现发布动态编辑页。

## 读取上下文

进入后台 worktree 后，必须先运行：

```powershell
git merge --ff-only work
Test-Path tasks/T006-create-post-editor.md
Test-Path spec/05-create-post-editor-spec.md
```

如果不能快进到 `work` 或任务/spec 文件不存在，停止并写入 `.handoff/T006.done.json`，状态为 `blocked`。

必须先读：

- `spec/00-neo-brutalism-ui-foundation-spec.md`
- `spec/05-create-post-editor-spec.md`
- `baby_album_app_design.md` 中 `4.4 动态发布`、`18.5 C. 动态发布`

## 允许修改文件

- `lib/features/post/domain/post_editor_state.dart`
- `lib/features/post/presentation/pages/create_post_page.dart`
- `lib/features/post/presentation/widgets/post_asset_strip.dart`
- `test/features/post/create_post_page_test.dart`
- `.handoff/T006.done.json`

## 禁止范围

- 不改 `lib/features/home/**`。
- 不改 `lib/features/upload/**` 或 `lib/features/interactions/**`。
- 不引入第三方依赖。
- 不实现真实图片选择、上传、发布 API。
- 不 push，不提交。

## 验收测试

运行可用命令：

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/post/create_post_page_test.dart
```

## 完成后输出

写入 `.handoff/T006.done.json`，字段必须包含：

- `task_id`: `T006`
- `status`: `done` 或 `blocked`
- `worktree`
- `branch`
- `changed_files`
- `commands`
- `tests`
- `risks`
- `notes`

