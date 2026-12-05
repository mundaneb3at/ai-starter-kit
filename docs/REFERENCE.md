# AI Starter Kit — Full Reference

Complete file catalog, setup instructions, tool compatibility, phase ladder, sharing checklist, and update workflow moved off the main README. For the 21-skill catalog see [SKILLS.md](SKILLS.md); for boundary probes see [SECURITY-MODEL.md](SECURITY-MODEL.md); for sanitized agent-walker playbooks see [PLAYBOOKS.md](PLAYBOOKS.md).

## What's in the Kit

| File / folder | Goes where | Purpose |
|---|---|---|
| `AGENTS.md` | `work\` root | Core rules your AI reads on launch. |
| `CLAUDE.md` | `work\` root | One line (`@AGENTS.md`) so Claude Code loads the same rules. |
| `WORKFLOWS.md` | `work\` root | How the AI approaches multi-step work. |
| `WHY.md` | read in place | Design rationale, non-goals, field-review history, FAQ. |
| `CHANGELOG.md` | read in place | Date-tagged releases (`vYYYY.MM.DD`). `setup.ps1` records the installed tag in `work\KIT-VERSION.txt`. |
| `HARNESS.md` | read when scaling | 17 building blocks for unattended multi-session setups. |
| `SEATS.md` | `work\` root | Role-based assignment (Orchestrator / Builder) across tools. |
| `skills\` | `work\` root | 21 reusable prompt-file skills (see [SKILLS.md](SKILLS.md)). |
| `tools\codex\config.toml` | `%USERPROFILE%\.codex\config.toml` | Codex sandbox boundary, approval policy, secret filtering. |
| `tools\opencode\` | `work\` root | OpenCode config plus `/today` and `/close` commands. |
| `templates\` | `work\templates\` (+ blank working copies in `work\`) | Starting copies of `TASKS.md`, `TODAY.md`, `MEMORY.md`, handoff, card, `progress.md`, personal files, and fundamentals register. |
| `advanced\tmux-lanes\` | read in place (technical) | Unattended Claude Code job-card lanes using `psmux`; see its README and `scripts\selftest.ps1`. |
| `tools\claude-code\settings.json` | `%USERPROFILE%\.claude\settings.json` | Claude Code permission denylist (`private\` boundary + delete guards). `setup.ps1` writes your resolved absolute path at install time. |
| `tools\claude-code\hooks\` | optional, Claude Code only | Opt-in `ps51-command-gate.ps1` and `rules-reshow.ps1` hooks. |
| `update-kit.ps1` | run from a newer kit copy | Three-way merge planner (`-Apply` updates untouched kit files; preserves user edits). |
| `setup.ps1` | run once from PowerShell | Builds folder layout, installs chosen tool(s), drops configs without overwriting. |
| `.gitignore` | `work\` root | Keeps archives and secrets out of git. |
| `LICENSE` | stays with kit | MIT licence. |

## Setup

### 1. Run the Script

Requires PowerShell 5.1+ (Windows 11 default) or PowerShell 7+:

```powershell
powershell -ExecutionPolicy Bypass -File .\setup.ps1 -Tool both
```

`-Tool` accepts `codex`, `claude`, `both`, `opencode`, or `none` (layout and files only). `setup.ps1` builds `work\`, `work\projects\`, `work\_archive\`, `work\handoffs\`, and the sibling `private\`, copies rules/skills/templates, writes `work\KIT-VERSION.txt`, and places tool configs only where nothing already exists.

### 2. Launch and Verify

```powershell
cd "$env:USERPROFILE\Desktop\work"
codex   # or: claude, opencode
```

If scripts are disabled on your account, run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` once (undo: `Set-ExecutionPolicy -Scope CurrentUser Undefined`). Then prompt your AI: *"read skills/setup-tutor/SKILL.md and walk me through it."*

### Nested `.git` Repositories Inside `work\`

- **Codex** stops walking up for `AGENTS.md` at the first `.git` root; add a one-line `AGENTS.md` in nested repos or launch from `work\`.
- **Claude Code** walks up through `.git` boundaries and still loads `work\CLAUDE.md` (`@AGENTS.md`).

### macOS / Linux

No installer ships yet (Windows-tested only). Manually install Node.js + your AI tool, create `work\projects\`, `work\_archive\`, and sibling `private\`, copy `AGENTS.md`, `CLAUDE.md`, `WORKFLOWS.md`, `SEATS.md`, `.gitignore`, `skills\`, and `templates\`, and configure your tool per its docs.

### Known Windows 11 Build 26200 (25H2) Note

Long uptimes can slow short-lived command spawning due to a Windows kernel-object leak; restarting clears it (reference: `github.com/bentoner/windows-token-leak`).

## Tool Compatibility

- **Tested pairing:** Claude Code (Orchestrator) + Codex (Builder), tested 2026-09 on Windows 11.
- **OpenCode:** Reads `AGENTS.md` natively; installed via `setup.ps1 -Tool opencode`.
- **Other `AGENTS.md`-compatible tools:** Expected to work per their own docs (untested here).

## Phase Ladder

0. **Set up:** Run `setup.ps1`, review folder boundaries, read [SECURITY-MODEL.md](SECURITY-MODEL.md).
1. **First tool:** Launch from `work\` and run `skills/setup-tutor/SKILL.md`.
2. **First build:** Build a small project using `WORKFLOWS.md` (example: [`mundaneb3at/sim-maker-kit`](https://github.com/mundaneb3at/sim-maker-kit)).
3. **Learn while building:** Use `tutor`, `quiz-me`, `grill-me`, and `primary-source` (see [SKILLS.md](SKILLS.md)).
4. **Work like a team:** Use `SEATS.md`, `HARNESS.md`, `write-a-card`, and `companion`.
5. **Share it:** Put the project in its own clean folder, add `LICENSE` + README, audit for secrets/local paths, push, and verify from a fresh clone.

## Updating the Kit

Releases are date-tagged (`vYYYY.MM.DD`) at [`mundaneb3at/ai-starter-kit`](https://github.com/mundaneb3at/ai-starter-kit). Download the newer release next to `work\`, review `CHANGELOG.md`, and run `skills/update-kit/SKILL.md` (`update-kit.ps1` performs a three-way comparison, archives replaced files to `work\_archive\<date>-kit-update\`, and preserves user edits). Re-run `setup-tutor` boundary checks after every kit or tool update.

## Related Projects

- [**ai-courier**](https://github.com/mundaneb3at/ai-courier) — quarantined manifest + SHA-256 package gate.
- [**sim-maker-kit**](https://github.com/mundaneb3at/sim-maker-kit) — offline Learn / Explore / Practice STEM study simulators (Learning Harness companion).
- [**panel-kit**](https://github.com/mundaneb3at/panel-kit) — manifest-driven Windows terminal status board.
- [**agent-ops-playbook**](https://github.com/mundaneb3at/agent-ops-playbook) — multi-agent budgets, verification gates, and failure ledger.
- **Showroom:** [mundaneb3at.github.io/showroom](https://mundaneb3at.github.io/showroom/)
