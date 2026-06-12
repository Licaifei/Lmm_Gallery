# 00 Neo-Brutalism UI Foundation Spec

## 适用对象

本文件用于交给 Claude Code 或其他开发 Agent，作为 Lmm_Gallery 首页 UI 重设计的共享上下文。所有后续页面实现必须先满足本文件，再执行具体功能 spec。

## 设计上下文

- 项目：Lmm_Gallery，面向家庭成员共享的 NAS 宝宝相册 App。
- 核心场景：上传原图、发布家庭动态、点赞评论、全屏预览、按需查看原图、Live Photo 提示、大事记记录。
- 核心隐私约束：所有内容仅家庭成员可见，UI 必须持续传达私密家庭空间感。
- 视觉定稿：采用 Neo-Brutalism 风格，而不是旧文档中的淡绿色田园风格。
- 设计基准图：
  - `docs/design-assets/neo-brutalism-ui/home-feed-v2.png`
  - `docs/design-assets/neo-brutalism-ui/home-fab-expanded-v2.png`
  - `docs/design-assets/neo-brutalism-ui/photo-preview-v1.png`
- 设计师 Agent：`docs/agents/neo_brutalism_ui_designer_agent.md`

当 `baby_album_app_design.md` 与上述三张 PNG 冲突时，以三张 PNG 和 Neo-Brutalism 设计师 Agent 为准。

## 功能要求

- Flutter 设计系统必须支持 Neo-Brutalism 基础 token：
  - Paper White：`#FFF8E8`
  - Ink Black：`#111111`
  - Candy Green：`#8CFF9A`
  - Candy Yellow：`#FFE66D`
  - Candy Pink：`#FF7AB6`
  - Candy Blue：`#65B8FF`
- 组件应统一使用粗黑描边、实心色块、短平移硬阴影。
- 照片内容必须真实、温暖、不过度滤镜化；装饰不能遮挡宝宝照片主体。
- 首页、FAB、全屏预览必须共享同一套 token 和基础组件。

## 开发约束

- 不要引入玻璃拟态、大面积渐变、模糊发光背景或淡绿色旧主题作为主风格。
- 不要让 UI 变成儿童游戏界面；必须保留家庭相册产品的可信赖感。
- 不要实现真实后端、登录、上传、缓存、权限接口；本阶段只做可运行 UI 静态样机与本地状态交互。
- 不要破坏现有 token 文件的兼容性；允许追加 Neo-Brutalism token。
- 不要提交 `.codex/`、生成缓存、IDE 本地文件。

## 建议文件范围

优先修改：

- `lib/design_system/tokens/app_colors.dart`
- `lib/design_system/tokens/app_radius.dart`
- `lib/design_system/tokens/app_spacing.dart`
- `lib/design_system/tokens/app_typography.dart`
- `lib/design_system/theme/app_theme_light.dart`
- `lib/design_system/theme/app_theme_dark.dart`

建议新增：

- `lib/design_system/tokens/app_borders.dart`
- `lib/design_system/tokens/app_shadows.dart`
- `lib/design_system/components/brutal_card.dart`
- `lib/design_system/components/brutal_button.dart`
- `lib/design_system/components/sticker_badge.dart`

## 模块交互预期

- 页面组件不得直接硬编码颜色、描边、阴影；必须优先使用设计系统 token。
- `BrutalCard` 负责卡片容器、粗描边和硬阴影。
- `BrutalButton` 负责可点击色块按钮、按下态和图标+文字布局。
- `StickerBadge` 负责 Live Photo、仅家人可见、月龄等贴纸角标。
- 页面层只负责组合组件和本地状态，不负责底层样式规则。

## 接口测试预期

本阶段没有真实网络接口。实现时必须使用本地 mock 数据：

- 家庭名、头像、动态、图片、点赞数、评论数均来自本地常量或 fake repository。
- 点击点赞可做本地乐观状态变化，但不得调用真实 API。
- 点击上传照片、发布动态可进入占位页面、弹出 SnackBar，或保留可测试回调。
- 点击查看原图可模拟 `loading -> ready` 状态。

## 测试

必须补充或准备以下验证：

- `BrutalButton` 渲染 Candy 色块、黑色描边和硬阴影。
- `BrutalCard` 在浅色背景上显示 3px 左右黑色描边和 offset shadow。
- 关键按钮点击热区不小于 44x44。
- 中文标签不截断、不重叠。
- 页面在 iPhone 15 Pro 等窄屏比例下不横向溢出。

建议命令：

```powershell
flutter pub get
dart format --set-exit-if-changed lib test integration_test
flutter analyze
flutter test
```

如果仓库尚未补齐 `pubspec.yaml` 或测试目录，Claude Code 必须先说明缺失项，并在不扩大业务范围的前提下补齐最小 Flutter 工程结构。

## 验收标准

- 三个页面的视觉方向与 PNG 基准一致。
- 所有主 CTA 使用 Candy 色块 + Ink Black 描边 + 明确平移阴影。
- 页面无明显文字重叠、按钮溢出、图片被贴纸遮挡。
- 设计系统 token 可复用，不在每个组件中重复散落魔法颜色。
- `flutter analyze` 通过；如因环境缺失无法运行，必须记录具体原因。

