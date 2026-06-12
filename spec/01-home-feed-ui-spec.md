# 01 Home Feed UI Spec

## 目标

实现 Lmm_Gallery 首页默认态 UI，视觉基准为：

- `docs/design-assets/neo-brutalism-ui/home-feed-v2.png`

首页必须直接展示家庭动态 Feed，同时在首屏明确提供“发布动态”和“上传照片”两个入口。

## 功能要求

- 顶部区域包含：
  - 应用名 `Lmm Gallery`
  - 绿色贴纸徽章 `仅家人可见`
  - 问候 Banner：`早上好，家人们！`
  - 辅助文案：`记录宝宝成长的每一个美好瞬间`
- 快捷操作区包含两个并排大按钮：
  - `发布动态`
  - `上传照片`
- Feed 首卡包含：
  - 作者：`奶奶`
  - 时间：`今天 10:28`
  - 文案：`第一次自己扶着站起来啦`
  - 图片布局：1 张大图 + 2 张小图
  - 互动按钮：`喜欢 12`、`评论 3`
- 第二张卡片可露出一部分，用于证明列表可继续滚动。
- 底部 4 Tab：
  - `首页`
  - `相册`
  - `大事记`
  - `我的`
- 右下角保留 Candy Pink `+` FAB。

## 开发约束

- 默认首页必须保留“发布动态”和“上传照片”两个清晰入口；不要只放一个隐藏 FAB。
- 首页首屏可以有快捷操作区，这是新设计确认后的要求，优先级高于旧文档中“不插入功能宫格”的描述。
- Feed 图片可使用本地占位图片、网络 mock 图片或 Flutter 渐变占位，但最终布局必须保持真实照片区域比例。
- 不要在首页引入真实上传、相册选择、动态发布表单；入口只需要可点击并有占位反馈。
- 组件必须适配手机窄屏，不允许横向滚动。

## 建议文件

新增：

- `lib/features/home/presentation/pages/home_page.dart`
- `lib/features/home/presentation/widgets/home_top_bar.dart`
- `lib/features/home/presentation/widgets/greeting_banner.dart`
- `lib/features/home/presentation/widgets/quick_action_tile.dart`
- `lib/features/home/presentation/widgets/feed_card.dart`
- `lib/features/home/presentation/widgets/feed_image_grid.dart`
- `lib/features/home/presentation/widgets/feed_actions.dart`
- `lib/features/home/presentation/widgets/home_bottom_nav.dart`

如当前仓库缺少 Flutter 应用入口，允许新增最小入口：

- `pubspec.yaml`
- `lib/main.dart`

## 模块交互预期

- `HomePage` 组合顶部、快捷操作、Feed、FAB、底部 Tab。
- `QuickActionTile` 使用 `BrutalButton` 或同等设计系统组件。
- `FeedCard` 不负责页面导航，只暴露图片点击、点赞点击、评论点击回调。
- `FeedImageGrid` 根据图片数量选择布局：
  - 1 张：大图
  - 2-3 张：高密度混排
  - 4-9 张：九宫格
- `HomeBottomNav` 仅维护当前选中项，不接真实路由。

## 接口测试预期

本阶段使用本地 mock 数据：

- `HomeFeedMockData.posts`
- `PostAuthor`
- `FeedPost`
- `FeedAsset`

点击行为：

- 点击 `发布动态`：显示占位反馈，文本包含 `发布动态`。
- 点击 `上传照片`：显示占位反馈，文本包含 `上传照片`。
- 点击 `+` FAB：进入或展示 FAB 展开态。
- 点击 `喜欢 12`：本地计数可变为 `喜欢 13`，再次点击回到 `喜欢 12`。

## 测试

Widget test 至少覆盖：

- 首页渲染 `Lmm Gallery`、`仅家人可见`、`发布动态`、`上传照片`。
- 底部 Tab 四个中文标签均存在。
- 点击点赞按钮后文案变化。
- Feed 首卡包含作者、时间、正文和互动按钮。
- 小屏宽度下 `发布动态` 和 `上传照片` 不重叠。

## 验收标准

- 与 `home-feed-v2.png` 在布局层级和视觉语言上保持一致。
- “发布动态”和“上传照片”在首屏可见且明显。
- 首页可滚动，底部 Tab 固定或视觉上稳定。
- FAB 不遮挡底部 Tab 的核心文字。
- 所有中文标签完整可读。

