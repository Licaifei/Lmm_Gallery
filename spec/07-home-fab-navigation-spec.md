# Home FAB Navigation Spec

## 目标

把首页 FAB 展开菜单接入已实现的上传原图页和发布动态页，让 `上传照片`、`发布动态` 不再只是 SnackBar 占位。

本任务只做 Flutter 本地页面跳转，不引入路由库，不接入真实上传或发布 API。

## 设计上下文

- `HomeFabMenu` 已提供两个回调：`onUploadPhoto`、`onCreatePost`。
- `UploadOriginalPage` 已在 `lib/features/upload/presentation/pages/upload_original_page.dart`。
- `CreatePostPage` 已在 `lib/features/post/presentation/pages/create_post_page.dart`。
- 当前上传页返回按钮、发布页关闭按钮是空操作，需要在页面被 push 后能正常返回首页。

## 允许文件

- `lib/features/home/presentation/pages/home_page.dart`
- `lib/features/upload/presentation/pages/upload_original_page.dart`
- `lib/features/post/presentation/pages/create_post_page.dart`
- `test/features/home/home_fab_navigation_test.dart`
- `.handoff/T008.done.json`

## 禁止范围

- 不改 `lib/features/home/presentation/widgets/home_fab_menu.dart`，除非现有回调无法满足需求。
- 不改 `lib/features/interactions/**`。
- 不引入第三方依赖或 go_router。
- 不实现真实上传、真实发布、后端 API。
- 不 push，不提交。

## 功能要求

- 点击首页 FAB 后，菜单展开。
- 点击 `上传照片` 后：
  - 菜单关闭。
  - 进入 `UploadOriginalPage`。
  - 页面显示 `上传照片`、`添加原图`、`原图不会被压缩，缩略图仅用于浏览`。
- 点击上传页返回按钮后返回首页。
- 点击首页 FAB 后再点击 `发布动态`：
  - 菜单关闭。
  - 进入 `CreatePostPage`。
  - 页面显示 `发布动态`、`记录这一刻...`、`添加照片`。
- 点击发布页关闭按钮后返回首页。
- 跳转使用 `Navigator.push` 或等价 Flutter SDK 内置机制。

## 模块交互预期

- `HomePage` 负责从首页分发到具体页面。
- 上传页和发布页只负责自己的返回按钮调用 `Navigator.maybePop(context)`。
- `HomeFabMenu` 继续保持无路由依赖。

## 测试要求

- Widget test 覆盖：
  - 从首页 FAB 进入上传页。
  - 上传页返回首页。
  - 从首页 FAB 进入发布页。
  - 发布页关闭返回首页。

## 验收命令

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/home/home_fab_navigation_test.dart
```
