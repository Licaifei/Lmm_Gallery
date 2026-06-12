# T004 Photo Preview Original UI

## 目标

按 `spec/03-photo-preview-original-ui-spec.md` 实现全屏图片预览与“查看原图”状态。

## 读取上下文

进入后台 worktree 后，必须先运行：

```powershell
git merge --ff-only work
Test-Path tasks/T004-photo-preview-original-ui.md
Test-Path spec/03-photo-preview-original-ui-spec.md
```

如果不能快进到 `work` 或任务/spec 文件不存在，停止并写入 `.handoff/T004.done.json`，状态为 `blocked`。

必须先读：

- `spec/00-neo-brutalism-ui-foundation-spec.md`
- `spec/03-photo-preview-original-ui-spec.md`
- `docs/design-assets/neo-brutalism-ui/photo-preview-v1.png`

## 允许修改文件

- `lib/features/media/presentation/pages/photo_preview_page.dart`
- `lib/features/media/presentation/widgets/original_photo_button.dart`
- `lib/features/media/presentation/widgets/live_photo_badge.dart`
- `lib/features/media/presentation/widgets/privacy_sticker.dart`
- `test/features/media/photo_preview_page_test.dart`
- `.handoff/T004.done.json`

## 禁止范围

- 不要实现真实原图下载。
- 不要实现真实磁盘缓存。
- 不要实现签名 URL 或后端鉴权。
- 不要修改首页 Feed 或 FAB 菜单。
- 不要修改设计系统 token，除非当前 worktree 缺失 T001 产物导致无法编译；如必须修改，记录在 `risks`。
- 不要 push。

## 功能要求

- 黑色沉浸背景。
- 顶部显示返回按钮、`预览`、更多按钮。
- 显示 `Live Photo` 和 `仅家人可见` 贴纸。
- 底部显示 `今天 10:28 · 奶奶上传`。
- 主按钮显示 `查看原图`。
- 点击后模拟 `正在加载原图`，完成后显示 `已缓存，可离线查看`。
- 显示 `原图 12.4 MB`。

## 验收测试

运行可用命令：

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/media/photo_preview_page_test.dart
```

## 完成后输出

写入 `.handoff/T004.done.json`，字段必须包含：

- `task_id`: `T004`
- `status`: `done` 或 `blocked`
- `worktree`
- `branch`
- `changed_files`
- `commands`
- `tests`
- `risks`
- `notes`
