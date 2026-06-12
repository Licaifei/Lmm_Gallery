# Claude Code UI Handoff

## 任务目的

请按 `spec/00-neo-brutalism-ui-foundation-spec.md` 到 `spec/03-photo-preview-original-ui-spec.md` 实现 Lmm_Gallery Flutter UI 静态样机。

本阶段目标不是完整 App 后端联调，而是把已确认的 Neo-Brutalism UI 风格落到可运行 Flutter 代码中。

## 读取顺序

1. `spec/00-neo-brutalism-ui-foundation-spec.md`
2. `spec/01-home-feed-ui-spec.md`
3. `spec/02-home-fab-menu-ui-spec.md`
4. `spec/03-photo-preview-original-ui-spec.md`
5. `docs/agents/neo_brutalism_ui_designer_agent.md`
6. 三张效果图：
   - `docs/design-assets/neo-brutalism-ui/home-feed-v2.png`
   - `docs/design-assets/neo-brutalism-ui/home-fab-expanded-v2.png`
   - `docs/design-assets/neo-brutalism-ui/photo-preview-v1.png`

## 开发边界

- 只做 Flutter UI、mock 数据、本地交互状态。
- 不做真实登录、上传、缓存、后端 API、NAS、数据库。
- 不改动 Git 历史，不删除用户已有文件。
- 不提交 `.codex/` 或本地工具缓存。
- 每个功能点完成后运行格式化、静态检查和可用测试。

## 建议 Claude Code 启动命令

在仓库根目录 `D:\code\LMMGallery` 执行：

```powershell
claude -p --permission-mode acceptEdits --effort high --name "lmm-neo-brutalism-ui" "Read spec/claude-code-ui-handoff.md, then implement the Flutter UI mockup exactly within that scope. Use the specs as acceptance criteria. Commit nothing unless explicitly asked."
```

如果希望 Claude Code 先只输出实施计划，不改文件：

```powershell
claude -p --permission-mode plan --effort high --name "lmm-neo-brutalism-ui-plan" "Read spec/claude-code-ui-handoff.md and produce an implementation plan. Do not edit files."
```

## 完成后交付

Claude Code 完成后必须报告：

- 修改/新增文件列表。
- 已实现的 spec 条目。
- 未实现或降级处理的条目。
- 运行过的命令及结果。
- 当前 `git status --short --branch`。

完成后应回到 Codex 做审计和测试，不直接视为最终通过。

