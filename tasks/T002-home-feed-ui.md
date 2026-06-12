# T002 Home Feed UI

## 目标

按 `spec/01-home-feed-ui-spec.md` 实现首页默认态 UI。

## 读取上下文

进入后台 worktree 后，必须先运行：

```powershell
git merge --ff-only work
Test-Path tasks/T002-home-feed-ui.md
Test-Path spec/01-home-feed-ui-spec.md
```

如果不能快进到 `work` 或任务/spec 文件不存在，停止并写入 `.handoff/T002.done.json`，状态为 `blocked`。

必须先读：

- `spec/00-neo-brutalism-ui-foundation-spec.md`
- `spec/01-home-feed-ui-spec.md`
- `docs/design-assets/neo-brutalism-ui/home-feed-v2.png`

## 允许修改文件

- `lib/main.dart`
- `lib/features/home/data/home_feed_mock_data.dart`
- `lib/features/home/domain/feed_models.dart`
- `lib/features/home/presentation/pages/home_page.dart`
- `lib/features/home/presentation/widgets/home_top_bar.dart`
- `lib/features/home/presentation/widgets/greeting_banner.dart`
- `lib/features/home/presentation/widgets/quick_action_tile.dart`
- `lib/features/home/presentation/widgets/feed_card.dart`
- `lib/features/home/presentation/widgets/feed_image_grid.dart`
- `lib/features/home/presentation/widgets/feed_actions.dart`
- `lib/features/home/presentation/widgets/home_bottom_nav.dart`
- `test/features/home/home_page_test.dart`
- `.handoff/T002.done.json`

## 禁止范围

- 不要修改真实后端或 API。
- 不要实现真实上传、相册选择、发布表单。
- 不要修改全屏预览页。
- 不要修改设计系统 token，除非当前 worktree 缺失 T001 产物导致无法编译；如必须修改，记录在 `risks`。
- 不要 push。

## 功能要求

- 首页首屏必须包含 `Lmm Gallery`、`仅家人可见`、`早上好，家人们！`。
- 快捷操作区必须包含 `发布动态` 和 `上传照片` 两个大按钮。
- Feed 首卡必须包含 `奶奶`、`今天 10:28`、`第一次自己扶着站起来啦`、`喜欢 12`、`评论 3`。
- Feed 图片区域实现 1 大图 + 2 小图布局。
- 底部 Tab 必须包含 `首页`、`相册`、`大事记`、`我的`。
- 右下角保留 Candy Pink `+` FAB。
- 点赞按钮允许本地状态切换：`喜欢 12` 到 `喜欢 13`。

## 验收测试

运行可用命令：

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/home/home_page_test.dart
```

## 完成后输出

写入 `.handoff/T002.done.json`，字段必须包含：

- `task_id`: `T002`
- `status`: `done` 或 `blocked`
- `worktree`
- `branch`
- `changed_files`
- `commands`
- `tests`
- `risks`
- `notes`
