# T003 Home FAB Menu UI

## 目标

按 `spec/02-home-fab-menu-ui-spec.md` 实现首页 FAB 展开态。

## 读取上下文

进入后台 worktree 后，必须先运行：

```powershell
git merge --ff-only work
Test-Path tasks/T003-home-fab-menu-ui.md
Test-Path spec/02-home-fab-menu-ui-spec.md
```

如果不能快进到 `work` 或任务/spec 文件不存在，停止并写入 `.handoff/T003.done.json`，状态为 `blocked`。

必须先读：

- `spec/00-neo-brutalism-ui-foundation-spec.md`
- `spec/02-home-fab-menu-ui-spec.md`
- `docs/design-assets/neo-brutalism-ui/home-fab-expanded-v2.png`

## 允许修改文件

- `lib/features/home/presentation/pages/home_page.dart`
- `lib/features/home/presentation/widgets/home_fab_menu.dart`
- `test/features/home/home_fab_menu_test.dart`
- `.handoff/T003.done.json`

## 禁止范围

- 不要实现真实上传或发布表单。
- 不要修改全屏预览页。
- 不要修改设计系统 token，除非当前 worktree 缺失 T001 产物导致无法编译；如必须修改，记录在 `risks`。
- 不要 push。

## 功能要求

- 默认态显示 Candy Pink `+` FAB。
- 点击 FAB 后显示：
  - `上传照片`
  - `原图保留`
  - `发布动态`
  - `写下这一刻`
- 展开后 FAB 显示 `X` 或等价关闭图标。
- 点击遮罩或关闭按钮后菜单消失。
- 两个菜单项使用粗黑描边、Candy 色块、硬阴影。

## 验收测试

运行可用命令：

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/home/home_fab_menu_test.dart
```

## 完成后输出

写入 `.handoff/T003.done.json`，字段必须包含：

- `task_id`: `T003`
- `status`: `done` 或 `blocked`
- `worktree`
- `branch`
- `changed_files`
- `commands`
- `tests`
- `risks`
- `notes`
