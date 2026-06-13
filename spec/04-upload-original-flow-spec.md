# Upload Original Flow Spec

## 目标

实现上传原图入口的 Flutter 静态交互页，为后续真实文件选择、上传队列和 NAS 后端对接预留清晰边界。

本阶段只做本地 UI 和状态样例，不接入文件选择器、网络上传、后端 API、NAS 或真实权限。

## 设计上下文

- 延续 `spec/00-neo-brutalism-ui-foundation-spec.md` 的 Neo-Brutalism 风格。
- 上传能力必须强化“原图保留”“EXIF 不破坏”“Live Photo 成对文件”的产品红线。
- 首页 FAB 的“上传照片”后续会进入本页面，但本任务不修改首页路由。

## 允许文件

- `lib/features/upload/domain/upload_models.dart`
- `lib/features/upload/presentation/pages/upload_original_page.dart`
- `lib/features/upload/presentation/widgets/upload_file_tile.dart`
- `test/features/upload/upload_original_page_test.dart`

## 禁止范围

- 不改 `lib/features/home/**`。
- 不引入第三方依赖。
- 不实现真实文件选择、相册权限、网络请求、NAS 写入。
- 不修改设计系统 token，除非无法复用现有 token；如必须修改，需记录风险。

## 功能要求

- 页面标题为 `上传照片`，展示返回按钮占位、原图保留提示、Live Photo 提示。
- 提供“添加原图”主按钮，使用 Candy 色块、粗黑描边、硬阴影。
- 展示至少 3 条 mock 队列项：
  - 普通 JPG 已就绪。
  - HEIC + MOV Live Photo 成对。
  - 上传失败可重试状态。
- 队列项必须展示文件名、大小、类型标签、状态文案。
- 展示底部提示：`原图不会被压缩，缩略图仅用于浏览`。
- 页面应适配手机宽度，文本不得溢出按钮或卡片。

## 模块交互预期

- `UploadOriginalPage` 不负责真实上传，只暴露可测试 UI。
- `UploadFileTile` 只负责渲染单个文件状态。
- `UploadAssetDraft` 等模型仅描述本地上传候选资源。
- 后续集成任务可从 Home FAB 跳转到该页面。

## 测试要求

- Widget test 覆盖：
  - 页面显示 `上传照片`、`添加原图`。
  - 原图/EXIF/Live Photo 提示存在。
  - 3 种 mock 队列状态均可见。
  - 失败项显示 `重试`。

## 验收命令

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/upload/upload_original_page_test.dart
```

