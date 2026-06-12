# T000 Claude Background Smoke Test

## 目标

验证本地 Claude Code 后台任务流程能正常读取任务文件、在隔离 worktree 中运行、输出 handoff 文件，并且不修改业务代码。

## 允许修改文件

- `.handoff/T000.done.json`

## 禁止范围

- 不要修改 `lib/`
- 不要修改 `spec/`
- 不要修改 `tasks/`
- 不要修改 `docs/`
- 不要提交代码
- 不要启动 Flutter 构建或下载依赖

## 执行步骤

1. 先运行 `git merge --ff-only work`，确保后台 worktree 基线包含当前本地 `work` 分支最新任务文件。
2. 运行 `Test-Path tasks/T000-claude-bg-smoke.md` 和 `Test-Path spec/claude-code-ui-handoff.md`；如果任一不存在，停止并写入 blocked handoff。
3. 读取本文件。
4. 读取 `spec/claude-code-ui-handoff.md`，只确认能访问，不要实施。
5. 运行：

```powershell
git status --short --branch
git log --oneline -n 3
```

6. 写入 `.handoff/T000.done.json`。

## `.handoff/T000.done.json` 格式

```json
{
  "task_id": "T000",
  "status": "done",
  "worktree": "<current working directory>",
  "branch": "<current git branch>",
  "changed_files": [".handoff/T000.done.json"],
  "commands": [
    {
      "command": "git merge --ff-only work",
      "result": "<summary>"
    },
    {
      "command": "git status --short --branch",
      "result": "<summary>"
    },
    {
      "command": "git log --oneline -n 3",
      "result": "<summary>"
    }
  ],
  "tests": [],
  "risks": [],
  "notes": "Smoke test only. No product code changed."
}
```

## 验收标准

- Claude 后台会话能被 `claude agents` 或 `claude logs <id>` 观察到。
- `.handoff/T000.done.json` 被创建。
- 除 `.handoff/T000.done.json` 外没有任何文件变更。
- `git log --oneline -n 3` 必须包含 `docs: add claude background task queue` 或更新的任务队列提交。
