# Lmm_Gallery

一个面向家庭共享场景的 NAS 宝宝相册 App 项目。

## 当前状态

目前仓库以产品与工程设计文档为主，已完成：
- 产品功能方案（上传原图、动态、点赞评论、大事记、相册、家庭可见权限）
- 架构与存储方案（Flutter + NestJS + PostgreSQL + Redis + NAS）
- 本地环境准备与调试建议
- UI/视觉规范（淡绿色田园主题）
- 多 Agent 串行开发测试治理方案
- 完整测试计划与逐功能测试点

详见：`baby_album_app_design.md`

## 关键约束（已冻结）

- 图片必须原图上传并长期保留，不允许破坏 EXIF/动态信息。
- Live Photo 需保留成对文件（如 HEIC/JPG + MOV）。
- 所有业务数据按 `family_id` 做强鉴权，仅家庭成员可见。
- 功能点必须串行：开发完成后立即测试，通过后才能进入下一个功能点。

## Design System（Flutter）

已提供前端设计系统基础文件：
- `lib/design_system/tokens/app_colors.dart`
- `lib/design_system/tokens/app_radius.dart`
- `lib/design_system/tokens/app_spacing.dart`
- `lib/design_system/tokens/app_typography.dart`
- `lib/design_system/theme/app_theme_light.dart`
- `lib/design_system/theme/app_theme_dark.dart`

## 下一步建议

1. 先从 `F-001 上传原图` 功能点进入开发与测试闭环。
2. 严格执行文档中的 QA Gate 与发布门禁。
3. 每个功能点完成后沉淀测试证据再推进下一个功能点。


## Release Note 模板

已提供标准化 GitHub Release Note 模板：`.github/RELEASE_NOTE_TEMPLATE.md`。
可在每次版本发布前复制并填写，确保前后端、测试、升级与回滚信息完整。


## 合并冲突处理建议（README）

如果你在本地应用补丁时 `README.md` 冲突，建议保留当前版本，并确保包含以下关键信息：
- 项目当前状态与冻结约束
- Design System 文件清单
- Release Note 模板路径：`.github/RELEASE_NOTE_TEMPLATE.md`
