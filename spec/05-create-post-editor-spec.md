# Create Post Editor Spec

## 目标

实现发布动态编辑页的 Flutter 静态交互样机，为后续 Feed 发布 API 和图片选择流程预留边界。

本阶段只做本地 UI、输入状态和按钮可用性，不接入真实上传、后端发布或路由。

## 设计上下文

- 延续 `spec/00-neo-brutalism-ui-foundation-spec.md` 的 Neo-Brutalism 风格。
- 发布动态入口来自首页 FAB 的 `发布动态`，但本任务不修改首页路由。
- 页面要支持“纯文本动态”和“文本 + 图片动态”的产品方向。

## 允许文件

- `lib/features/post/domain/post_editor_state.dart`
- `lib/features/post/presentation/pages/create_post_page.dart`
- `lib/features/post/presentation/widgets/post_asset_strip.dart`
- `test/features/post/create_post_page_test.dart`

## 禁止范围

- 不改 `lib/features/home/**`。
- 不改上传页任务文件。
- 不引入第三方依赖。
- 不实现真实图片选择、上传、发布 API。

## 功能要求

- 页面标题为 `发布动态`。
- 包含多行文本输入，hint 为 `记录这一刻...`。
- 展示宝宝/相册选择 chip，占位文案分别为 `小满`、`成长日常`。
- 展示图片横向预览条，至少包含 3 个 mock 图片占位。
- 展示 `添加照片` 按钮。
- 发布按钮在无文本且无图片时禁用；有文本或有 mock 图片时可用。
- 点击发布按钮后仅显示本地提示，不做真实网络提交。
- 使用粗黑描边、Candy 色块、硬阴影，保持与首页一致。

## 模块交互预期

- `PostEditorState` 是纯 Dart 状态模型，提供 `canPublish`。
- `CreatePostPage` 负责本地输入状态和 UI。
- `PostAssetStrip` 只负责图片占位横向列表。
- 后续集成任务可从 Home FAB 跳转到该页面，并接入真实 asset drafts。

## 测试要求

- Unit/widget test 覆盖：
  - 空状态下发布按钮禁用。
  - 输入文本后发布按钮可用。
  - 页面显示宝宝/相册 chip。
  - mock 图片预览条和 `添加照片` 存在。
  - 点击可用发布按钮出现提示。

## 验收命令

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/post/create_post_page_test.dart
```

