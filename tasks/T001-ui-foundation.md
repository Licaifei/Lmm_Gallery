# T001 Neo-Brutalism UI Foundation

## 目标

按 `spec/00-neo-brutalism-ui-foundation-spec.md` 扩展 Flutter 设计系统，建立 Neo-Brutalism token 和基础组件。

## 读取上下文

进入后台 worktree 后，必须先运行：

```powershell
git merge --ff-only work
Test-Path tasks/T001-ui-foundation.md
Test-Path spec/00-neo-brutalism-ui-foundation-spec.md
```

如果不能快进到 `work` 或任务/spec 文件不存在，停止并写入 `.handoff/T001.done.json`，状态为 `blocked`。

必须先读：

- `spec/00-neo-brutalism-ui-foundation-spec.md`
- `docs/agents/neo_brutalism_ui_designer_agent.md`
- `docs/design-assets/neo-brutalism-ui/home-feed-v2.png`
- `docs/design-assets/neo-brutalism-ui/home-fab-expanded-v2.png`
- `docs/design-assets/neo-brutalism-ui/photo-preview-v1.png`

## 允许修改文件

- `pubspec.yaml`
- `pubspec.lock`
- `lib/main.dart`
- `lib/design_system/tokens/app_colors.dart`
- `lib/design_system/tokens/app_radius.dart`
- `lib/design_system/tokens/app_spacing.dart`
- `lib/design_system/tokens/app_typography.dart`
- `lib/design_system/tokens/app_borders.dart`
- `lib/design_system/tokens/app_shadows.dart`
- `lib/design_system/theme/app_theme_light.dart`
- `lib/design_system/theme/app_theme_dark.dart`
- `lib/design_system/components/brutal_card.dart`
- `lib/design_system/components/brutal_button.dart`
- `lib/design_system/components/sticker_badge.dart`
- `test/design_system/brutal_components_test.dart`
- `.handoff/T001.done.json`

## 禁止范围

- 不要实现真实后端、登录、上传、缓存、权限接口。
- 不要修改首页 Feed、FAB 展开、预览页业务页面文件；这些由后续任务处理。
- 不要删除现有 token。
- 不要提交 `.codex/`、构建产物、IDE 文件。
- 不要 push。

## 功能要求

- 在 `AppColors` 中追加：
  - `paperWhite = Color(0xFFFFF8E8)`
  - `inkBlack = Color(0xFF111111)`
  - `candyGreen = Color(0xFF8CFF9A)`
  - `candyYellow = Color(0xFFFFE66D)`
  - `candyPink = Color(0xFFFF7AB6)`
  - `candyBlue = Color(0xFF65B8FF)`
- 增加可复用粗黑边框 token。
- 增加可复用硬阴影 token，例如 `Offset(4, 4)` / `Offset(5, 5)` 的黑色实体阴影。
- 实现 `BrutalCard`：粗黑描边、硬阴影、可配置 child、padding、backgroundColor。
- 实现 `BrutalButton`：图标+文字、Candy 色块、按下态、最小点击热区 44x44。
- 实现 `StickerBadge`：用于 `仅家人可见`、`Live Photo`、月龄贴纸。
- 如果仓库缺少 Flutter 应用入口，补齐最小 `pubspec.yaml` 和 `lib/main.dart`，保证后续页面可挂载。

## 验收测试

运行可用命令：

```powershell
flutter pub get
dart format --set-exit-if-changed lib test
flutter analyze
flutter test
```

如果当前机器缺少 Flutter 或依赖下载失败，必须在 `.handoff/T001.done.json` 的 `risks` 中记录命令、错误摘要和未验证范围。

## 完成后输出

写入 `.handoff/T001.done.json`，字段必须包含：

- `task_id`: `T001`
- `status`: `done` 或 `blocked`
- `worktree`
- `branch`
- `changed_files`
- `commands`
- `tests`
- `risks`
- `notes`

不要 push。完成后保持 worktree 可供 Codex 审查。
