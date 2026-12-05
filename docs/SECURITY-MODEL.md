# AI Starter Kit — Security Model ("The Honest Wall")

## Workspace Layout

```text
<Base>\                 (default: Desktop)
  +-- work\             <-- Launch your AI tool here (read/write workspace)
  |     +-- projects\
  |     +-- _archive\   (archive-don't-delete target)
  |     +-- AGENTS.md   (loaded on every launch)
  +-- private\          <-- Outside work\. Never launch your AI tool here.
```

## What the Boundary Does and Does Not Block

`private\` is a **rule your AI follows**, not a universal OS fence. Most sandboxed coding tools confine **writes** to the launch folder, but do **not** reliably confine **reads**. Keep passwords, medical records, and financial files encrypted or in a separate Windows account—never rely on a folder convention alone for high-sensitivity data.

## Live Probe Evidence

- **Codex (`workspace-write` default):** Confines writes to the launch folder, but does not fence reads—requesting a nonexistent file inside `private\` vs. `work\` returns the same "not found" error either way.
- **Claude Code (with `setup.ps1` denylist):** `setup.ps1` writes the resolved absolute path of `private\` into `%USERPROFILE%\.claude\settings.json` at install time (relative patterns were tested live and did not reliably block access). With that rule installed, reads into `private\` return a distinct permission-denied error.
- **Re-verification (2026-09-26, Claude Code 2.1.283):** Tested with a dummy file in `private\`. With the denylist rule active, all three read paths (file-read tool, Bash `cat`, PowerShell `Get-Content`) were denied; with the rule removed, all three succeeded.
- **Self-test discipline:** Run `skills/setup-tutor/SKILL.md` after initial install and after **every** tool or kit update to confirm your active tool version still enforces the configured rules.
