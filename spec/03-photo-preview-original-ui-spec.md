# 03 Photo Preview Original UI Spec

## 目标

实现图片全屏预览与“查看原图”状态，视觉基准为：

- `docs/design-assets/neo-brutalism-ui/photo-preview-v1.png`

全屏预览使用沉浸黑底，但保留 Neo-Brutalism 风格的关键按钮和贴纸角标。

## 功能要求

- 页面背景为 Ink Black `#111111`。
- 顶部包含：
  - 返回按钮
  - 标题 `预览`
  - 更多按钮
- 顶部或照片附近显示 Candy Yellow `Live Photo` 贴纸。
- 显示绿色 `仅家人可见` 贴纸。
- 中央显示大图，照片本身不使用重滤镜。
- 底部包含：
  - 元信息：`今天 10:28 · 奶奶上传`
  - 主按钮：`查看原图`
  - 文件信息：`原图 12.4 MB`
- 点击 `查看原图` 后模拟原图加载：
  - 状态 1：按钮文案变为 `正在加载原图`
  - 状态 2：加载完成后显示 `已缓存，可离线查看`
  - 失败状态可显示 `加载失败，点按重试`

## 开发约束

- 全屏预览必须保持黑底沉浸，不要复用首页 Paper White 背景。
- 装饰贴纸不能遮挡宝宝脸部或照片核心内容。
- 不要实现真实原图下载、磁盘缓存、签名 URL；只做 UI 状态模拟。
- `查看原图` 必须是页面主要 CTA。
- Live Photo 只是视觉提示，不实现动态播放。

## 建议文件

新增：

- `lib/features/media/presentation/pages/photo_preview_page.dart`
- `lib/features/media/presentation/widgets/original_photo_button.dart`
- `lib/features/media/presentation/widgets/live_photo_badge.dart`
- `lib/features/media/presentation/widgets/privacy_sticker.dart`

可复用：

- `lib/design_system/components/brutal_button.dart`
- `lib/design_system/components/sticker_badge.dart`

## 模块交互预期

- `PhotoPreviewPage` 持有 `OriginalPhotoState`：
  - `notLoaded`
  - `loading`
  - `ready`
  - `failed`
- `OriginalPhotoButton` 根据状态渲染不同文案和 loading 指示。
- `LivePhotoBadge` 只负责展示，不处理播放逻辑。
- 页面可由首页图片点击进入；如果暂未接路由，允许通过 `main.dart` 暂时展示或提供 demo switch。

## 接口测试预期

本阶段没有真实接口。

模拟行为：

- 点击 `查看原图` 后进入 loading。
- 使用短延迟模拟加载完成。
- 可通过测试注入状态验证 failed 文案。

## 测试

Widget test 至少覆盖：

- 页面渲染 `预览`、`Live Photo`、`仅家人可见`、`查看原图`。
- 点击 `查看原图` 后显示 `正在加载原图`。
- 加载完成后显示 `已缓存，可离线查看`。
- 黑色背景存在，且主按钮仍可读。

## 验收标准

- 与 `photo-preview-v1.png` 的沉浸黑底和按钮风格一致。
- `查看原图` 状态流清晰。
- 页面控件不遮挡照片主体。
- 中文文案完整可读。

