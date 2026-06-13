# T005 Upload Original Flow

## 目标

按 `spec/04-upload-original-flow-spec.md` 实现上传原图静态交互页。

## 读取上下文

进入后台 worktree 后，必须先运行：

```powershell
git merge --ff-only work
Test-Path tasks/T005-upload-original-flow.md
Test-Path spec/04-upload-original-flow-spec.md
```

如果不能快进到 `work` 或任务/spec 文件不存在，停止并写入 `.handoff/T005.done.json`，状态为 `blocked`。

必须先读：

- `spec/00-neo-brutalism-ui-foundation-spec.md`
- `spec/04-upload-original-flow-spec.md`
- `baby_album_app_design.md` 中 `4.3 上传照片`、`6. NAS 存储规范`、`18.5 B. 上传照片`

## 允许修改文件

- `lib/features/upload/domain/upload_models.dart`
- `lib/features/upload/presentation/pages/upload_original_page.dart`
- `lib/features/upload/presentation/widgets/upload_file_tile.dart`
- `test/features/upload/upload_original_page_test.dart`
- `.handoff/T005.done.json`

## 禁止范围

- 不改 `lib/features/home/**`。
- 不改 `lib/features/post/**` 或 `lib/features/interactions/**`。
- 不引入第三方依赖。
- 不实现真实文件选择、网络上传、NAS 写入。
- 不 push，不提交。

## 验收测试

运行可用命令：

```powershell
dart format --set-exit-if-changed lib test
flutter analyze
flutter test test/features/upload/upload_original_page_test.dart
```

## 完成后输出

写入 `.handoff/T005.done.json`，字段必须包含：

- `task_id`: `T005`
- `status`: `done` 或 `blocked`
- `worktree`
- `branch`
- `changed_files`
- `commands`
- `tests`
- `risks`
- `notes`

