# AI Starter Kit

Setting up a fresh Windows workspace for AI coding tools usually means reinventing folder boundaries and rules from scratch, so this AI-agnostic kit lays down `work/`, `private/`, 21 skills, and 3 tool configs in one script without overwriting your edits.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/diagrams/system-architecture-dark.svg">
  <img alt="System architecture diagram" src="docs/diagrams/system-architecture-light.svg">
</picture>

![AI Starter Kit — Windows workspace layout and setup overview](assets/readme/hero.png)

For Claude Code, Codex and OpenCode. Study side: [Learning Harness](docs/LEARNING-HARNESS-PUBLIC.md) (`learning-harness-public`).

<!-- proof-strip:365j -->
| Proof | Number | Check it yourself |
|---|---|---|
| Setup smoke | **exit 0**, 43 files | `setup.ps1 -Tool none -Base .\smoke-base` |
| Hand edits kept on re-run | **yes** | edit a created file, run setup again |
| Skills | **21** | `skills/` |
| Hook tests | **16 passed**, 0 failed | `powershell -NoProfile -File tests\hooks.tests.ps1` |

Interactive 3D view: [mundaneb3at.github.io/showroom](https://mundaneb3at.github.io/showroom/)

## Start in 5 minutes

From the kit folder, in PowerShell:

```powershell
# Try it in a throwaway folder (expects exit 0)
powershell -NoProfile -ExecutionPolicy Bypass -File .\setup.ps1 -Tool none -Base .\smoke-base

# From a newer kit copy: plan an update (changes nothing without -Apply)
powershell -NoProfile -ExecutionPolicy Bypass -File .\update-kit.ps1 -Work .\smoke-base\work
```

Edit a file under `smoke-base\work`, run setup again, and your edit is still there.

## Architecture and mechanisms

| Mechanism | What it does | Where |
|---|---|---|
| Workspace boundary | `work\` and a sibling `private\`, plus per-tool configs. How far reads are fenced differs by tool, so probe it | [Security Model](docs/SECURITY-MODEL.md) |
| Multi-agent control plane | A brief is validated, staged, run in a CLI agent and answered with a receipt (documented pattern) | [Protocol](docs/DEEP-RESEARCH-PROTOCOL-LITE.md) |
| Deep Research Protocol Lite | Gather, slice, synthesize, verify | [Protocol](docs/DEEP-RESEARCH-PROTOCOL-LITE.md) |
| ntfy phone ask | An idle lane pushes a go/hold question; no content goes in the push (pattern, needs your own service) | `advanced/tmux-lanes/ARCHITECTURE.md` |
| panel-kit switchboard | Terminal status board driven by a markdown table (separate kit) | [Kits Hub](docs/KITS-HUB.md) |

## Why these rules exist

| Rule | The failure it stops |
|---|---|
| Three-way update that never overwrites your edits | An upgrade silently replacing the rules you tuned |
| Worker slices under 15 KB | Context overflow that drops evidence without saying so |
| No automatic push, send, delete or unbudgeted spend | An agent doing something you cannot take back |
| A different engine checks the result | A well-written answer being accepted as evidence |

## How this was built

Written with AI coding agents under my direction: I chose what to build, and nothing is published without my review. Don't take this README's word for a result: rerun the checks above, and see [Verification & Provenance](docs/VERIFICATION.md#ai-starter-kit) for what is verified, what is pending and the known limits.

## Deep Docs

- [Deep Research Protocol Lite](docs/DEEP-RESEARCH-PROTOCOL-LITE.md)
- [Kits Hub (`sim-maker-kit`, `panel-kit`, Learning Harness)](docs/KITS-HUB.md)
- [Learning Harness — Public Predict-First Study Loop](docs/LEARNING-HARNESS-PUBLIC.md)
- [Full Reference, Setup & Phase Ladder](docs/REFERENCE.md)
- [21-Skill Catalog & Learning Harness (`sim-maker-kit`)](docs/SKILLS.md)
- [Security Model ("The Honest Wall")](docs/SECURITY-MODEL.md)
- [Active AI-Walker & Receipt Playbooks](docs/PLAYBOOKS.md)
- [Verification & Provenance](docs/VERIFICATION.md#ai-starter-kit)
- [Scope and verification boundary](docs/PILOT-ARCHITECTURE.md)
