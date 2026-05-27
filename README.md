# claude-code-hooks

PowerShell hooks for Claude Code on Windows.

## hooks/session-start.ps1

Fires on every `UserPromptSubmit` event but only acts on the **first message** of a session. Writes two files to `C:\Temp`:

- `claude_session_<project>.txt` — session start timestamp (ISO 8601)
- `claude_active_<project>.txt` — session-in-progress marker

Project name is derived from the working directory (`Split-Path (Get-Location) -Leaf`), so simultaneous sessions in different project folders don't collide.

If a session timer already exists for the same project from today (stale `/end-session` or a parallel window), Claude is notified.

### Setup

1. Copy `hooks/session-start.ps1` to `~/.claude/hooks/session-start.ps1`

2. Add to `~/.claude/settings.json`:

```json
"hooks": {
  "UserPromptSubmit": [
    {
      "hooks": [
        {
          "type": "command",
          "command": "powershell -NoProfile -File \"C:\\Users\\<you>\\.claude\\hooks\\session-start.ps1\""
        }
      ]
    }
  ]
}
```

3. Make sure `C:\Temp` exists.

### ThreatLocker

If your organisation uses ThreatLocker, allowlist `powershell.exe` launched by the Claude Code executable for this script. Suggested application name: **Claude Code Session Timer**.

### End of session

Your `/end-session` skill (or equivalent) should:

1. Derive project name: `Split-Path (Get-Location) -Leaf`
2. Read `C:\Temp\claude_session_<project>.txt` for start time
3. Calculate duration
4. Delete both `claude_session_<project>.txt` and `claude_active_<project>.txt`
