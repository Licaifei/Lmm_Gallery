# T008 Home FAB Navigation

## 目标

按 `spec/07-home-fab-navigation-spec.md` 把首页 FAB 菜单接入上传原图页和发布动态页。

## 读取上下文

进入后台 worktree 后，必须先运行：

```powershell
git merge --ff-only work
Test-Path tasks/T008-home-fab-navigation.md
Test-Path spec/07-home-fab-navigation-spec.md
Test-Path lib/features/upload/presentation/pages/upload_original_page.dart
Test-Path lib/features/post/presentation/pages/create_post_page.dart
```

如果不能快进到 `work` 或任一文件不存在，停止并写入 `.handoff/T008.done.json`，状态为 `blocked`。

必须先读：

- `spec/07-home-fab-navigation-spec.md`
- `lib/features/home/presentation/pages/home_page.dart`
- `lib/features/home/presentation/widgets/home_fab_menu.dart`
- `lib/features/upload/presentation/pages/upload_original_page.dart`
- `lib/features/post/presentation/pages/create_post_page.dart`

## 允许修改文件

- `lib/features/home/presentation/pages/home_page.dart`
- `lib/features/upload/presentation/pages/upload_original_page.dart`
- `lib/features/post/presentation/pages/create_post_page.dart`
- `test/features/home/home_fab_navigation_test.dart`
- `.handoff/T008.done.json`

## 禁止范围

- 不改 `lib/features/interactions/**`。
- 不改上传/发布页面的业务内容，除返回按钮外不要扩展功能。
- 不引入第三方路由库。
- 不实现真实上传、真实发布、后端 API。
- 不 push，不提交。

## 验收测试

运行可用命令：

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/home/home_fab_navigation_test.dart
```

如果 Dart/Flutter 命令卡住或不可用，写入 handoff 的 `risks`，但仍需完成代码和测试文件。

## 完成后输出

写入 `.handoff/T008.done.json`，字段必须包含：

- `task_id`: `T008`
- `status`: `done` 或 `blocked`
- `worktree`
- `branch`
- `head_commit`
- `changed_files`
- `commands`
- `tests`
- `risks`
- `notes`
