# 家人共享宝宝相册 APP 方案设计（基于多端统一代码）

## 1. 目标与范围

### 1.1 核心目标
- 面向家庭成员（父母、爷爷奶奶、外公外婆）共享宝宝成长照片与动态。
- 支持：上传照片、发布动态、点赞评论、按相册浏览。
- 所有内容仅家庭成员可见（私有圈）。
- 底层原图存储使用家庭 NAS 磁盘，不依赖公有云对象存储。

### 1.2 非目标（首版先不做）
- 面向陌生人的公开社区。
- 短视频复杂编辑。
- AI 自动修图（可后续迭代）。

---

## 2. 技术选型（流行且多端统一）

## 2.1 前端（推荐）
**Flutter + Dart**
- 一套代码覆盖 iOS / Android / Web / 桌面（可选）。
- 社区成熟，图库、上传、状态管理、推送等生态丰富。
- UI 一致性高，适合“家庭产品”长线维护。

> 可选备选：React Native + Expo（iOS/Android 强，Web 能做但一致性与性能调优成本略高）。

## 2.2 后端
**NestJS（Node.js + TypeScript）**
- 结构化工程能力强，适合中长期迭代。
- 易做权限、审计、模块化（用户/家庭/相册/动态/互动）。

## 2.3 数据与存储
- **PostgreSQL**：业务数据（用户、家庭、相册、帖子、点赞、评论、成员关系）。
- **Redis**：会话、热点计数、缓存（动态流、点赞数）。
- **NAS 文件系统**：原图/缩略图物理存储（通过挂载目录访问）。

## 2.4 部署
- Docker Compose（家庭部署最实用）
  - `app-api`
  - `postgres`
  - `redis`
  - `worker`（异步压缩/缩略图）
  - `reverse-proxy`（Nginx/Caddy，HTTPS）

---

## 3. 总体架构

```text
Flutter App (iOS/Android/Web)
        |
    HTTPS + JWT
        |
  API Gateway / NestJS
   |        |         |
Postgres   Redis    File Worker
                    |
                NAS Mounted Disk
```

### 3.1 文件流
1. App 请求上传凭证（后端签发短时 token + 上传路径）。
2. App 直传到后端上传接口（或分片上传接口）。
3. 后端写入 NAS 原图路径并落库。
4. 异步 worker 生成缩略图（小图、中图）到 NAS。
5. 客户端列表页默认拉缩略图，详情页再拉原图。

---

## 4. 功能设计

## 4.1 家庭与成员
- 家庭创建人默认为管理员。
- 通过邀请码/二维码邀请成员。
- 角色：`admin`（管理成员）/ `member`（上传、评论、点赞）。
- 退群、移除成员后，立即失去数据访问权限。

## 4.2 宝宝档案
- 支持多宝宝（例如两个孩子）。
- 每个动态/照片可关联宝宝与年龄标签（月龄/年龄）。

## 4.3 上传照片
- 支持单张/多张上传。
- 自动读取 EXIF 拍摄时间、地点（可手动关闭位置）。
- **必须原图上传并长期保留原文件**（含 EXIF、色彩配置、动态照片元信息等）。
- 列表加载使用服务端生成的缩略图，但缩略图仅用于浏览，不替代原图。
- 对动态照片（如 iPhone Live Photo）采用“成对文件”存储策略（例如 HEIC + MOV），禁止破坏动态信息。
- 失败重试、断点续传（大图时建议）。

## 4.4 动态发布（朋友圈式）
- 文本 + 多图。
- 可选择关联到某本相册。
- 按时间线展示，支持按“宝宝/月份/相册”筛选。

## 4.5 点赞与评论
- 点赞可取消。
- 评论支持删除（本人或管理员）。
- 评论通知（站内 + 可选推送）。

## 4.6 大事记
- 支持手动创建大事记：如“出生”“第一次抬头”“第一次叫爸爸妈妈”“入园第一天”。
- 大事记可绑定动态、照片、视频（后续）与日期，自动在时间轴高亮。
- 支持按宝宝维度查看大事记，并可一键生成成长回顾页。

## 4.7 相册查看
- 系统相册：按年月自动归档。
- 自定义相册：如“百天照”“第一次走路”。
- 瀑布流/网格查看 + 大图预览 + 滑动切换。

## 4.8 仅家庭可见（核心）
- 每条内容强制绑定 `family_id`。
- 任何读写接口先校验“当前用户是否属于该 family”。
- 图片访问采用短时签名 URL（例如 5 分钟），防止外链泄露。

---

## 5. 数据模型（简化）

- `users(id, phone/email, nickname, avatar, status, created_at)`
- `families(id, name, owner_id, created_at)`
- `family_members(id, family_id, user_id, role, joined_at, status)`
- `babies(id, family_id, name, birthday, gender, avatar)`
- `albums(id, family_id, title, cover_asset_id, created_by, created_at)`
- `posts(id, family_id, baby_id, album_id, content, visibility, created_by, created_at)`
- `assets(id, family_id, post_id, kind, path_original, path_thumb_s, path_thumb_m, exif_json, taken_at, is_live_photo, live_video_path, checksum_sha256)`
- `milestones(id, family_id, baby_id, title, happened_at, post_id, cover_asset_id, description, created_by, created_at)`
- `post_likes(id, post_id, user_id, created_at, unique(post_id,user_id))`
- `comments(id, post_id, user_id, content, parent_id, created_at, deleted_at)`
- `notifications(id, user_id, type, payload_json, read_at, created_at)`

---

## 6. NAS 存储规范

## 6.1 目录建议
```text
/mnt/nas/baby-gallery/
  families/
    {family_id}/
      originals/YYYY/MM/{asset_id}.jpg
      originals/YYYY/MM/{asset_id}.mov  # Live Photo 配套动态文件
      thumbs/s/{asset_id}.jpg
      thumbs/m/{asset_id}.jpg
```

## 6.2 关键策略
- 原图永不覆盖，使用 `asset_id` 命名避免冲突。
- 原图与动态配套文件均做 SHA-256 校验并落库，确保上传前后内容一致。
- 禁止在上传链路对原图做有损重编码；所有压缩仅用于独立缩略图。
- 后端数据库只存相对路径，不存绝对路径（便于迁移）。
- 每日增量备份 + 每周全量备份到另一块盘。

---

## 7. 安全与隐私

- 登录：手机号验证码或邮箱 + 密码（建议再加设备校验）。
- 认证：JWT（短 token）+ Refresh Token（长 token）。
- 全链路 HTTPS。
- 上传文件白名单（jpg/png/heic），并校验 MIME。
- 防越权：所有接口做 `family_id` 级别鉴权。
- 审计日志：记录登录、上传、删除、邀请、踢人等关键操作。
- 隐私设置：位置默认关闭分享；导出功能需二次确认。

---

## 8. API 设计（示例）

- `POST /auth/login`
- `POST /families`
- `POST /families/{id}/invite`
- `POST /assets/upload-url`（申请上传令牌）
- `POST /posts`（发布动态）
- `GET /feed?family_id=...&cursor=...`
- `POST /posts/{id}/like`
- `DELETE /posts/{id}/like`
- `POST /posts/{id}/comments`
- `GET /posts/{id}/interactions`（点赞/评论聚合）
- `POST /milestones`
- `GET /milestones?family_id=...&baby_id=...`
- `GET /albums/{id}/assets`
- `GET /assets/{id}/signed-url`

---

## 9. 迭代路线图

## 9.1 MVP（4~6 周）
- 登录注册、家庭邀请。
- 照片上传、动态发布。
- 点赞评论（含聚合互动查询）。
- 大事记（创建、列表、关联动态）。
- 相册浏览。
- NAS 挂载存储 + 缩略图生成。

## 9.2 V1.1
- 消息通知。
- 上传队列与断点续传优化。
- Web 端管理页（成员与相册管理）。

## 9.3 V1.2
- 人脸聚类（本地推理可选）。
- 时间轴自动故事集。
- 数据导出（家庭包下载）。

---

## 10. 关键实现建议（落地经验）

1. **先做“私密性正确”再做“体验华丽”**：家庭产品最怕越权泄露。
2. **缩略图优先**：NAS 在家庭网络环境下吞吐有限，列表尽量只拉小图。
3. **异步化**：上传成功即返回，压缩/转码/EXIF 解析走队列。
4. **离线可用**：客户端缓存最近 30 天缩略图与动态元数据。
5. **备份策略要前置**：家庭数据不可重来，备份比功能更重要。

---

## 11. 推荐技术栈清单（可直接开工）

- 客户端：Flutter（Riverpod + go_router + dio + freezed）
- 后端：NestJS（Prisma + PostgreSQL + Redis + BullMQ）
- 图片处理：Sharp/libvips
- 网关：Caddy（自动 HTTPS）
- 监控：Prometheus + Grafana（可后续）
- 部署：Docker Compose（NAS 或家庭小主机）

> 如果你愿意，我可以在下一步直接给你：
> 1) **数据库建表 SQL**，
> 2) **NestJS 模块骨架**，
> 3) **Flutter 页面与接口目录结构**，
> 让项目可以按这个方案直接启动开发。


---

## 12. 本地调试环境准备（你现在可以按这个装）

### 12.1 最小可用环境（MVP 开发必备）
- 操作系统：macOS / Linux / Windows（推荐 WSL2）。
- Docker Desktop 或 Docker Engine + Docker Compose v2。
- Node.js 22 LTS（后端 NestJS）。
- pnpm 9（或 npm/yarn，建议固定一种包管理器）。
- Flutter 3.24+（建议通过 FVM 管理版本）。
- JDK 17（Android 构建）。
- Android Studio（Android SDK、模拟器）。
- Xcode 16+（仅 macOS，iOS 真机/模拟器调试）。
- PostgreSQL 客户端工具（psql / TablePlus / DBeaver 三选一）。
- Redis CLI（可选，排查缓存时有用）。

### 12.2 本地 NAS 模拟方案（开发期）
- 生产是 NAS 挂载盘；本地调试可先用本机目录模拟：
  - Linux/macOS：`/tmp/baby-gallery-nas`
  - Windows：`D:\baby-gallery-nas`
- Docker Compose 把该目录挂载到容器内 `/mnt/nas/baby-gallery`，确保与生产路径一致。
- 首次启动前先创建目录并给写权限，避免上传报错。

### 12.3 推荐本地服务编排
- `postgres`：端口 `5432`
- `redis`：端口 `6379`
- `api`（NestJS）：端口 `3000`
- `worker`（缩略图/元数据任务）：与 API 共用同一代码仓，独立进程
- `minio`：**本项目不必需**（因为底层已采用 NAS 路径挂载）

### 12.4 环境变量清单（建议先准备）
- `DATABASE_URL=postgresql://postgres:postgres@localhost:5432/baby_gallery`
- `REDIS_URL=redis://localhost:6379`
- `JWT_SECRET=replace-with-long-random-string`
- `JWT_REFRESH_SECRET=replace-with-another-long-random-string`
- `NAS_ROOT=/mnt/nas/baby-gallery`
- `SIGNED_URL_EXPIRES_SECONDS=300`
- `UPLOAD_MAX_MB=50`
- `IMAGE_THUMB_S_WIDTH=320`
- `IMAGE_THUMB_M_WIDTH=1280`

### 12.5 首次启动顺序（本地）
1. 启动 `postgres` / `redis` 容器。
2. 执行数据库迁移与种子数据（管理员账号、示例家庭）。
3. 启动 `api` 与 `worker`。
4. 启动 Flutter App（先 Android 模拟器，再 iOS）。
5. 用真机拍摄一组 Live Photo 验证“原图 + 动态文件”都已入 NAS 目录。

### 12.6 本地验收检查点（强烈建议）
- 上传后，NAS 目录下同时存在原图与缩略图，且原图未被重编码。
- Live Photo 上传后，`.heic/.jpg` 与 `.mov` 配套文件均存在。
- 点赞/评论刷新后计数一致，且家庭外成员无法访问资源 URL。
- 删除评论仅软删除，审计日志可追溯。

### 12.7 硬件建议（流畅开发）
- 内存：16GB 起步（推荐 32GB，移动端模拟器 + Docker 同开更稳）。
- CPU：4 核起步（推荐 Apple M 系列 / Intel i7 同级）。
- 磁盘：至少预留 40GB（镜像、模拟器、构建缓存增长很快）。


---

## 13. 主页设计定稿（参考美柚风格）

### 13.1 首页导航结构
- 首版采用 **4 Tab**：`首页` / `相册` / `大事记` / `我的`。
- `首页`默认进入家庭动态 Feed，不插入功能宫格首块，减少首屏干扰。

### 13.2 首页首屏内容
- 首屏直接展示动态流（时间倒序），不放“摘要卡片/功能入口大卡”。
- 顶部保留轻量上下文：家庭名、宝宝切换、消息入口（角标）。

### 13.3 悬浮发布按钮（FAB）
- 首页右下角固定一个悬浮按钮（圆形，高识别度淡绿色）。
- 点击后弹出二级操作面板：
  1. `上传相册`（可多选原图）
  2. `发布动态`（文本 + 图片）
- 二级面板支持点击空白关闭，支持单手拇指区操作。

### 13.4 动态卡片密度策略（按图片数量自适应）
- 1 张图：大图沉浸卡片（高宽比优先保留）。
- 2~3 张图：双列/三列混排，尽量提高信息密度。
- 4~9 张图：九宫格，优先显示更多内容，减少折叠。
- 文本策略：默认展示 4 行，超出显示“展开”。
- 卡片底部固定互动栏：点赞、评论、时间、来源设备（可选）。

### 13.5 Feed 图片预览与原图加载
- 点击 Feed 图片进入全屏预览（沉浸式黑底、支持左右滑动）。
- 预览默认先加载中图（秒开），提供“查看原图”按钮按需拉取原图。
- 原图下载后写入本地缓存，二次打开优先命中缓存。
- 对 Live Photo：全屏页支持“长按播放动态内容”。
- 弱网策略：原图加载失败时保留中图并允许重试。

### 13.6 性能与缓存建议（首页体验保障）
- Feed 列表仅加载缩略图/中图，原图绝不在列表自动拉取。
- 使用磁盘缓存 + 内存缓存双层策略，避免反复解码大图。
- 首页首屏目标：Wi-Fi 下首屏内容 1.5 秒内可交互。

### 13.7 交互一致性约束
- 悬浮按钮仅在首页显示，其它 Tab 隐藏。
- 点赞/评论本地乐观更新，失败自动回滚并提示。
- 删除评论使用软删除，列表实时同步。


---

## 14. 统一视觉规范（淡绿色田园主题）

### 14.1 主题方向
- 风格关键词：`清新`、`自由`、`田园绿意`、`高可读`、`家庭私密`。
- 视觉策略：用淡绿色作为主色，搭配低饱和草木色，体现田园自由感与家庭温度。
- 设计原则：信息优先、层级清晰、弱干扰动画、夜间浏览舒适。

### 14.2 色彩系统（Light / Dark）
- `Primary-500`: `#8FCF9A`（主品牌淡绿）
- `Primary-600`: `#76BD86`（按下态）
- `Accent-Green`: `#65B97A`（FAB 与高关注动作）
- `Accent-Mint`: `#A8DDB5`（自然感点缀/状态）
- `Bg-Light`: `#F4FBF4`
- `Surface-Light`: `#FFFFFF`
- `Text-Primary-Light`: `#1F2D22`
- `Text-Secondary-Light`: `#5F7262`
- `Bg-Dark`: `#162019`
- `Surface-Dark`: `#1F2A22`
- `Text-Primary-Dark`: `#EFF8F0`
- `Text-Secondary-Dark`: `#B9C8BB`
- 状态色：
  - 成功 `#54C58A`
  - 警告 `#F0BE5A`
  - 错误 `#E87878`

### 14.3 字体与排版
- 中文字体：`PingFang SC`（iOS）/ `Noto Sans SC`（Android）。
- 数字字体：与中文同族，避免跳字重。
- 层级建议：
  - `Display`: 32/40 Semibold
  - `H1`: 24/32 Semibold
  - `H2`: 20/28 Semibold
  - `Body`: 16/24 Regular
  - `Caption`: 13/18 Regular
  - `Meta`: 11/16 Medium

### 14.4 圆角、阴影、描边
- 全局圆角体系：`8 / 12 / 16 / 24`。
- 卡片默认圆角：`16`；图片圆角：`12`；FAB圆角：`999`。
- 阴影（Light）：`0 8 24 rgba(27,39,94,0.10)`。
- 阴影（Dark）：`0 8 24 rgba(0,0,0,0.35)`。
- 玻璃描边：`1px rgba(255,255,255,0.24)`（Dark 模式降低到 0.16）。

### 14.5 间距与栅格
- 基础间距单位：`4`。
- 常用间距：`8/12/16/20/24/32`。
- 页面左右边距：`16`。
- Feed 卡片内边距：`12~16`。
- Tab 安全区底部额外留白：`8~12`。

### 14.6 组件视觉规范（与首页方案对齐）
- **Top Bar**：半透明磨砂背景，滚动时提升不透明度。
- **Feed Card**：白/深色卡片 + 轻阴影，强调图片主体。
- **FAB**：`Accent-Green` 主色，外圈柔和发光（blur 12）。
- **互动按钮**：默认灰，激活态使用 `Primary-500` 或 `Accent-Green`。
- **大事记标签**：使用 `Primary-500` 低饱和填充 + 白字。

### 14.7 动效节奏
- 动效时长：`120ms / 180ms / 240ms` 三档。
- 曲线：`easeOutCubic`（进入）/ `easeInCubic`（退出）。
- FAB 展开：`180ms` 缩放 + 位移动画。
- 点赞反馈：`120ms` 微缩放（1.0 -> 1.12 -> 1.0）。
- 页面切换避免复杂转场，优先流畅度。

### 14.8 图标与插画
- 图标风格：圆角线性 + 少量面性填充（2px 线宽）。
- 图标主色：`#8FCF9A`，次色 `#65B97A`。
- 空状态插画采用浅绿到薄荷绿渐变，不使用过度卡通化素材。

### 14.9 无障碍与可读性
- 正文最小字号不低于 `14`。
- 文本对比度：普通文本不少于 `4.5:1`。
- 点击热区最小 `44x44`。
- 夜间模式降低高亮纯度，防止刺眼。

### 14.10 Flutter 主题落地建议
- 使用 `ThemeData` + `ColorScheme` 双主题（light/dark）。
- 组件 Token 化：`AppColors`、`AppRadius`、`AppSpacing`、`AppTextStyles`。
- 将 FAB、FeedCard、TabBar 样式抽到共享 Design System 包，防止页面漂移。


---

## 15. image2 出图 Prompt v2（统一淡绿色田园主题）

### 15.1 首页默认态（4 Tab + Feed）
```text
设计一款中文宝宝家庭相册APP首页高保真UI，iPhone 15 Pro 比例，淡绿色田园主题（淡绿主色+草木色强调），圆角卡片与轻玻璃质感。
要求：
- 底部4个Tab：首页、相册、大事记、我的
- 首屏不放功能宫格，直接展示动态Feed（时间倒序）
- 顶部仅保留：家庭名称、宝宝切换、消息角标
- 右下角显示淡绿色圆形FAB（未展开）
- Feed卡片包含：头像昵称、发布时间、文本、图片网格、点赞评论
- 卡片密度高但不拥挤，中文文案真实可读
- 视觉风格统一：清新、清透、温暖、可读性强
输出：真实移动端APP设计稿风格，不要线框图
```

### 15.2 FAB 展开态（上传相册 / 发布动态）
```text
在同一套视觉系统下，生成宝宝家庭相册APP首页“FAB展开态”高保真UI。
要求：
- 背景是首页Feed并加半透明遮罩
- 右下角FAB展开为两个二级动作：
  1) 上传相册（图标：照片堆叠）
  2) 发布动态（图标：编辑）
- 二级动作中文标签清晰，支持单手拇指区操作
- 颜色使用淡绿色主色+草木绿强调，阴影克制，圆角统一
- 保留底部4 Tab但弱化
输出：真实可落地的移动端界面mockup
```

### 15.3 全屏预览态（查看原图 + 缓存）
```text
设计宝宝家庭相册APP图片全屏预览页高保真UI，沉浸式深色背景。
要求：
- 从Feed点击图片进入全屏预览，支持左右滑动
- 顶部显示当前索引（如 2/9）
- 底部有“查看原图”按钮
- 点击后显示加载状态：进度圈 + 文案“正在加载原图”
- 加载完成提示：“已缓存，可离线查看”
- 支持Live Photo提示：“长按播放动态内容”
- 保留点赞、评论、保存按钮（弱化样式）
输出：高保真移动端界面，中文文案
```

### 15.4 出图参数建议
- 比例：`9:19.5`
- 每张先出 `2~4` 个变体
- 关键词：`high fidelity mobile ui, chinese parenting app, fresh pastoral green ui, soft nature minimalism`

---

## 16. Flutter Design Token（可直接落地）

### 16.1 目录建议
```text
lib/design_system/
  tokens/
    app_colors.dart
    app_radius.dart
    app_spacing.dart
    app_typography.dart
  theme/
    app_theme_light.dart
    app_theme_dark.dart
```

### 16.2 AppColors（示例）
```dart
class AppColors {
  static const primary500 = Color(0xFF8FCF9A);
  static const primary600 = Color(0xFF76BD86);
  static const accentGreen = Color(0xFF65B97A);
  static const accentMint = Color(0xFFA8DDB5);

  static const bgLight = Color(0xFFF4FBF4);
  static const surfaceLight = Color(0xFFFFFFFF);
  static const textPrimaryLight = Color(0xFF1F2D22);
  static const textSecondaryLight = Color(0xFF5F7262);

  static const bgDark = Color(0xFF162019);
  static const surfaceDark = Color(0xFF1F2A22);
  static const textPrimaryDark = Color(0xFFEFF8F0);
  static const textSecondaryDark = Color(0xFFB9C8BB);
}
```

### 16.3 AppRadius / AppSpacing（示例）
```dart
class AppRadius {
  static const r8 = 8.0;
  static const r12 = 12.0;
  static const r16 = 16.0;
  static const r24 = 24.0;
  static const pill = 999.0;
}

class AppSpacing {
  static const x1 = 4.0;
  static const x2 = 8.0;
  static const x3 = 12.0;
  static const x4 = 16.0;
  static const x5 = 20.0;
  static const x6 = 24.0;
  static const x8 = 32.0;
}
```

### 16.4 AppTypography（示例）
```dart
class AppTypography {
  static const h1 = TextStyle(fontSize: 24, height: 32 / 24, fontWeight: FontWeight.w600);
  static const h2 = TextStyle(fontSize: 20, height: 28 / 20, fontWeight: FontWeight.w600);
  static const body = TextStyle(fontSize: 16, height: 24 / 16, fontWeight: FontWeight.w400);
  static const caption = TextStyle(fontSize: 13, height: 18 / 13, fontWeight: FontWeight.w400);
  static const meta = TextStyle(fontSize: 11, height: 16 / 11, fontWeight: FontWeight.w500);
}
```

### 16.5 ThemeData（示例）
```dart
ThemeData buildLightTheme() {
  final scheme = ColorScheme.light(
    primary: AppColors.primary500,
    secondary: AppColors.accentGreen,
    surface: AppColors.surfaceLight,
    onSurface: AppColors.textPrimaryLight,
  );
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.bgLight,
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.accentGreen,
      foregroundColor: Colors.white,
    ),
  );
}
```

---

## 17. 首页组件拆分清单（开发任务化）

### 17.1 页面与组件树
```text
HomePage
 ├─ HomeTopBar
 ├─ FeedList
 │   ├─ DayDivider
 │   ├─ FeedCard
 │   │   ├─ FeedHeader
 │   │   ├─ FeedText
 │   │   ├─ FeedImageGrid
 │   │   └─ FeedActions
 ├─ HomeFabMenu
 └─ BottomTabScaffold
```

### 17.2 关键状态机
- `HomePageState`：`loading / ready / empty / error`
- `FabMenuState`：`closed / opening / opened / closing`
- `FeedCardLikeState`：`idle / optimistic / synced / rollback`
- `ImageViewerState`：`thumb_ready / original_loading / original_ready / original_failed`

### 17.3 接口依赖
- `GET /feed?family_id=...&cursor=...`
- `POST /posts/{id}/like`
- `DELETE /posts/{id}/like`
- `POST /posts/{id}/comments`
- `GET /assets/{id}/signed-url`

### 17.4 组件职责边界
- `HomeTopBar`：家庭切换、宝宝筛选、消息入口。
- `FeedList`：分页加载、下拉刷新、骨架屏。
- `FeedCard`：内容渲染 + 点赞评论交互，不负责导航。
- `HomeFabMenu`：仅处理展开与路由分发（上传/发布）。
- `ImageViewer`：全屏预览、原图拉取、缓存状态展示。

### 17.5 验收标准（DoD）
- 首页首屏可交互时间：Wi-Fi 下 <= 1.5s。
- FAB 单手可达，展开关闭动画不掉帧。
- 9 图动态可流畅滚动，内存不爆涨。
- 原图按需加载，二次打开命中缓存。
- 点赞评论失败可回滚且提示明确。

---

## 18. 测试方案（Test Plan）与功能测试点清单

### 18.1 测试目标
- 验证所有核心功能满足产品需求与权限约束。
- 验证“原图不破坏、动态信息不丢失、仅家庭可见”三条红线。
- 在上线前提供可量化的发布门禁（Go/No-Go）。

### 18.2 测试分层与责任
- **单元测试（开发负责）**：核心业务函数、数据转换、权限判断函数。
- **集成测试（后端负责）**：API + DB + Redis + NAS 挂载链路。
- **端到端测试 E2E（客户端/测试负责）**：从登录到上传、互动、预览全流程。
- **性能测试（后端/客户端协同）**：Feed 首屏、图片加载、并发上传。
- **安全测试（后端/测试负责）**：越权访问、签名 URL 时效、鉴权绕过。

### 18.3 环境与数据基线
- 环境：`dev`、`staging`、`pre-prod`。
- 测试家庭：
  - Family-A（3 成员：管理员 + 2 普通成员）
  - Family-B（2 成员：用于越权对照）
- 资源样本：
  - 普通 JPG：2MB、8MB、20MB
  - HEIC + MOV（Live Photo）
  - 异常文件：错误 MIME、超大文件、损坏文件
- 网络条件：Wi-Fi、4G、弱网（200ms RTT + 10% 丢包）

### 18.4 发布门禁（Go/No-Go）
- P0 用例通过率 = 100%。
- P1 用例通过率 >= 95%。
- 不允许出现 P0/P1 级别未关闭缺陷。
- 安全用例（越权/签名 URL）通过率 = 100%。
- 首屏性能满足：Wi-Fi 首屏可交互 <= 1.5s。

---

## 18.5 功能测试点（逐功能）

### A. 账号登录与家庭成员
**功能点**：登录、创建家庭、邀请成员、成员角色权限

- 正常路径
  - 手机号/邮箱登录成功，Token 下发与刷新成功。
  - 创建家庭后，创建者自动成为 `admin`。
  - 邀请码加入家庭成功，成员列表正确显示。
- 边界条件
  - 邀请码过期、重复使用、跨家庭使用。
  - 成员被移除后，历史页面缓存刷新应失效。
- 异常路径
  - 错误验证码/密码、Token 过期、Refresh 失效。
- 安全校验
  - 非家庭成员访问家庭数据返回 403。
  - `member` 不可执行管理员动作（踢人/修改角色）。

### B. 上传照片（原图 + Live Photo）
**功能点**：原图上传、缩略图生成、动态信息保留

- 正常路径
  - 单图/多图上传成功，返回资产 ID。
  - 原图写入 `originals`，缩略图写入 `thumbs`。
  - Live Photo 的 `.heic/.jpg + .mov` 成对入库。
- 边界条件
  - 大文件（20MB+）分片上传、断点续传。
  - 同时上传 20 张图，队列与回调顺序正确。
- 异常路径
  - 上传中断后重试；重复提交幂等处理。
  - 错误 MIME、超限文件返回明确错误码。
- 数据完整性
  - 原图 SHA-256 校验一致。
  - EXIF 时间、方向、色彩配置未丢失。
  - 禁止原图有损重编码（像素/质量抽检）。

### C. 动态发布（Feed）
**功能点**：发布文本+图片、时间线展示、筛选

- 正常路径
  - 发布动态成功并出现在家庭 Feed 顶部。
  - 关联宝宝、相册后筛选结果正确。
- 边界条件
  - 长文本折叠/展开；0 图（纯文本）与 9 图动态。
  - 跨天数据在 DayDivider 展示正确。
- 异常路径
  - 发布中断、重复点击发布防抖。
- 一致性
  - 客户端本地缓存与服务端最终一致。

### D. 点赞与评论
**功能点**：点赞/取消赞、评论、删除评论、聚合查询

- 正常路径
  - 点赞后计数 +1；取消赞后计数 -1。
  - 评论成功展示；本人/管理员可删除评论。
  - `GET /posts/{id}/interactions` 返回聚合数据正确。
- 边界条件
  - 高频重复点击点赞，最终状态与服务端一致。
  - 长评论、特殊字符、表情符处理。
- 异常路径
  - 网络失败时乐观更新回滚并提示。
- 安全校验
  - 非成员无法点赞评论。
  - 删除他人评论仅管理员可执行。

### E. 大事记
**功能点**：创建大事记、绑定动态、时间线高亮

- 正常路径
  - 创建大事记并关联宝宝/动态成功。
  - 大事记列表按 `happened_at` 排序正确。
- 边界条件
  - 同一天多个大事记排序规则一致。
  - 缺省封面时回退默认封面策略。
- 异常路径
  - 删除被关联动态后，大事记引用处理策略正确（软失效/占位提示）。

### F. 相册查看
**功能点**：系统相册、自定义相册、网格浏览、大图预览

- 正常路径
  - 年月归档正确；自定义相册可新增与查看。
  - 点击缩略图进入全屏预览，左右滑动正常。
  - 点击“查看原图”可成功下载并缓存。
- 边界条件
  - 大量图片（1000+）分页与滚动不卡顿。
  - 首次加载与二次缓存命中时延对比符合预期。
- 异常路径
  - 原图拉取失败时回退中图并支持重试。

### G. 仅家庭可见与签名 URL
**功能点**：`family_id` 鉴权、签名 URL 有效期

- 正常路径
  - 家庭成员访问成功，非成员访问拒绝。
  - 签名 URL 在 5 分钟内可访问，过期后失效。
- 边界条件
  - 切换账号后旧 URL 不应长期可用。
- 安全攻击测试
  - 篡改 `family_id`、猜测 `asset_id`、重放旧 URL。
  - 预期均返回 401/403/404，不泄漏资源存在性。

### H. 通知与消息（如启用）
- 评论/点赞触发通知，去重正确。
- 已读未读状态切换准确。
- 同一事件多端同步一致。

### I. 主题与 UI 一致性（淡绿色田园）
- Light/Dark 主题切换后颜色 Token 生效。
- FAB、FeedCard、TopBar 样式符合 Token 约束。
- 可读性：文本对比度 >= 4.5:1；点击热区 >= 44x44。

---

## 18.6 自动化建议与用例优先级

### 优先级定义
- **P0**：核心主链路（登录、上传、Feed、权限、原图完整性）
- **P1**：高频交互（点赞评论、大事记、相册预览）
- **P2**：增强体验（通知、多端边界、弱网细节）

### 自动化落地建议
- 后端：
  - API 集成测试（Jest + Supertest）覆盖 P0/P1。
  - 契约测试（OpenAPI schema 校验）防止字段漂移。
- 客户端：
  - Widget Test：FeedCard/FABMenu/ImageViewer 状态流。
  - E2E（integration_test）覆盖上传->发布->点赞->预览链路。
- 性能：
  - 采集首屏耗时、图片加载耗时、内存峰值。

### 回归清单（每次发版）
1. 登录与家庭权限回归。
2. 原图上传与 Live Photo 完整性回归。
3. 点赞评论一致性回归。
4. 全屏预览与原图缓存回归。
5. 签名 URL 与越权安全回归。

---

## 19. 多 Agent 串行开发管理方案（开发→测试迭代）

### 19.1 目标与原则
- 目标：每个功能点必须“开发完成即测试”，测试通过后才能进入下一个功能点。
- 原则：小步快跑、强约束串行、缺陷不过夜、证据化交付。
- 门禁：任何功能点未通过指定测试，不允许进入下一功能点开发。

### 19.2 Agent 角色定义

#### 1) 前端开发 Agent（FE Dev）
- 负责：Flutter 页面/组件实现、状态管理、接口对接。
- 产出：前端代码、组件说明、变更记录、可运行演示。
- 进入条件：收到已冻结的功能点 Spec + API 契约。
- 退出条件：自测通过并提交“前端待测包”。

#### 2) 后端开发 Agent（BE Dev）
- 负责：NestJS 接口、鉴权、数据模型、NAS/队列任务。
- 产出：接口代码、迁移脚本、OpenAPI、变更记录。
- 进入条件：收到已冻结的功能点 Spec + 数据契约。
- 退出条件：单测+集成自测通过并提交“后端待测包”。

#### 3) 前端测试 Agent（FE Test）
- 负责：UI 交互、状态流、弱网与兼容性、可用性检查。
- 产出：测试报告、缺陷清单、复测结论。
- 进入条件：FE Dev 提交待测包。
- 退出条件：P0/P1 缺陷清零，回归通过。

#### 4) 后端测试 Agent（BE Test）
- 负责：API 功能、权限、安全、数据一致性与性能基线。
- 产出：接口测试报告、性能数据、缺陷清单。
- 进入条件：BE Dev 提交待测包。
- 退出条件：关键接口与安全用例通过。

#### 5) 集成测试 Agent（Integration Test）
- 负责：前后端联调、端到端场景、跨端一致性。
- 产出：联调报告、E2E 结果、集成缺陷清单。
- 进入条件：FE/BE 均达到待集成状态。
- 退出条件：端到端 P0 全通过。

#### 6) QA Agent（质量总控）
- 负责：测试计划裁定、发布门禁执行、风险评估、版本放行。
- 产出：Go/No-Go 决策、版本质量报告。
- 进入条件：收到各测试 Agent 报告。
- 退出条件：门禁满足后批准进入下一功能点。

---

## 19.3 串行工作流（强制）

### 单个功能点生命周期
1. **Spec 冻结**（产品/架构确认）
2. **BE Dev 开发 + 自测**
3. **BE Test 执行并出报告**
4. **FE Dev 对接开发 + 自测**
5. **FE Test 执行并出报告**
6. **Integration Test 端到端验证**
7. **QA Gate 决策（通过/打回）**
8. **通过后才能开始下一个功能点**

> 任一步骤失败：必须回到对应开发 Agent 修复，再回原测试 Agent 复测。

### 缺陷状态机
- `Open -> Assigned -> Fixed -> Retest -> Closed`
- 若复测失败：`Retest -> Reopen -> Assigned`
- SLA 建议：
  - P0：24h 内修复并复测
  - P1：48h 内修复并复测
  - P2：排期修复

---

## 19.4 开发方案拆解（按功能点迭代）

### 迭代顺序（建议）
- **Sprint 1（P0）**：登录/家庭权限 + 上传原图 + Feed 发布/读取
- **Sprint 2（P1）**：点赞评论 + 大事记 + 全屏预览/原图缓存
- **Sprint 3（P1/P2）**：相册管理优化 + 通知 + 性能与稳定性

### 每个功能点的 DoR / DoD
- **DoR（Ready）**：
  - Spec 完整（业务规则、异常规则、验收标准）
  - API 契约冻结
  - 测试用例已评审
- **DoD（Done）**：
  - 代码完成 + 自测通过
  - 对应 FE/BE 测试通过
  - 集成测试通过
  - QA 门禁通过并归档证据

### 功能点交付包模板
- `spec.md`：功能说明与约束
- `api.yaml`：接口契约（如涉及）
- `testcases.xlsx/json`：测试用例
- `report.md`：测试报告
- `known_issues.md`：已知问题（必须无 P0/P1）

---

## 19.5 测试方案细化（按 Agent 维度）

### FE Test 执行清单
- 页面渲染与主题一致性（Light/Dark）
- 交互链路：FAB 展开、发布、点赞评论、全屏预览
- 异常链路：弱网、断网、超时、重试、乐观回滚
- 兼容性：主流分辨率、字体缩放、深色模式

### BE Test 执行清单
- API 正常/异常/边界
- 鉴权与越权（family_id 强校验）
- 数据一致性（事务、幂等、重试）
- 文件完整性（SHA-256、EXIF、Live Photo 成对）
- 性能基线（接口时延、并发上传、队列吞吐）

### Integration Test 执行清单
- 端到端链路：登录→上传→发动态→点赞评论→预览原图
- 数据一致性：前端展示与后端真实状态一致
- 权限链路：跨家庭访问必须拒绝
- 缓存链路：原图按需下载并二次命中缓存

### QA Gate 核查项
- P0/P1 缺陷是否清零
- 用例通过率是否达到门禁
- 回归范围是否完整
- 发布风险是否可接受

---

## 19.6 管理看板与节奏

### 看板泳道
- `Backlog` → `Spec Ready` → `BE Dev` → `BE Test` → `FE Dev` → `FE Test` → `Integration` → `QA Gate` → `Done`

### 例会节奏
- 每日站会：同步阻塞与缺陷 SLA
- 每功能点评审：进入 `Spec Ready` 前必须评审
- 每功能点复盘：进入 `Done` 后复盘一次

### 度量指标（建议）
- 一次通过率（First Pass Yield）
- 缺陷密度（每功能点）
- 平均修复时长（MTTR）
- 回归耗时与自动化覆盖率

---

## 19.7 建议的执行约束（可直接落地）
- 未完成 BE Test，不允许 FE 对该功能点进行正式联调。
- 未完成 FE/BE 测试，不允许进入 Integration。
- 未通过 QA Gate，不允许切下一个功能点。
- 每个功能点必须有唯一编号（如 `F-001 上传原图`）并绑定测试证据。
- 所有测试报告必须可追溯到 commit 与接口版本。
