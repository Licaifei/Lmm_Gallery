# Claude Code Handoff

Claude Code background tasks should write completion summaries here.

Expected generated files are ignored by git:

- `.handoff/T000.done.json`
- `.handoff/T001.done.json`
- `.handoff/T002.done.json`
- `.handoff/T003.done.json`
- `.handoff/T004.done.json`

Each JSON file should include:

- `task_id`
- `status`
- `worktree`
- `branch`
- `changed_files`
- `commands`
- `tests`
- `risks`
- `notes`

