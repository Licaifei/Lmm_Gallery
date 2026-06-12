# 02 Home FAB Menu UI Spec

## 目标

实现首页 FAB 展开态 UI，视觉基准为：

- `docs/design-assets/neo-brutalism-ui/home-fab-expanded-v2.png`

展开态必须明确提供两个创建动作：`上传照片` 和 `发布动态`。

## 功能要求

- 默认态右下角显示 Candy Pink `+` FAB。
- 点击 FAB 后进入展开态：
  - FAB 图标变成 `X`
  - 出现 Candy Blue 菜单项：`上传照片`，辅助文案 `原图保留`
  - 出现 Candy Yellow 菜单项：`发布动态`，辅助文案 `写下这一刻`
- 菜单项为粗黑描边、短平移硬阴影、积木块式弹出。
- 展开态背景仍能看到 Feed，但菜单优先级最高。
- 点击背景或 X 可关闭菜单。

## 开发约束

- 不要使用复杂长动画；展开/关闭动画控制在 120ms 到 200ms。
- 不要使用模糊玻璃遮罩；如需压暗背景，只用低透明度纯色遮罩。
- 菜单项不得被底部导航遮挡。
- 菜单展开时，按钮文字必须完整显示。
- 不要接真实上传或发布表单。

## 建议文件

新增或修改：

- `lib/features/home/presentation/widgets/home_fab_menu.dart`
- `lib/features/home/presentation/pages/home_page.dart`
- `lib/design_system/components/brutal_button.dart`
- `lib/design_system/components/sticker_badge.dart`

## 模块交互预期

- `HomeFabMenu` 接收：
  - `isOpen`
  - `onToggle`
  - `onUploadPhoto`
  - `onCreatePost`
- `HomePage` 持有 `isFabOpen` 本地状态。
- `HomeFabMenu` 只负责展示和回调，不直接导航。
- 展开态按钮使用设计系统 token，不单独硬编码阴影和颜色。

## 接口测试预期

本阶段没有真实接口。

点击行为：

- 点击 FAB：展示 `上传照片` 和 `发布动态`。
- 点击 X 或遮罩：两个菜单项消失。
- 点击 `上传照片`：触发回调并显示占位反馈。
- 点击 `发布动态`：触发回调并显示占位反馈。

## 测试

Widget test 至少覆盖：

- 默认态不显示展开菜单项。
- 点击 FAB 后显示 `上传照片` 和 `发布动态`。
- 点击关闭后菜单项消失。
- 两个菜单项的点击回调分别被触发。
- 展开态下底部 Tab 标签仍存在。

## 验收标准

- 展开态视觉与 `home-fab-expanded-v2.png` 一致。
- `上传照片` 和 `发布动态` 足够醒目，不被 Feed 内容吞没。
- 展开/关闭无布局跳动。
- 动画直接、有力，不拖泥带水。

