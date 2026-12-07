# AI Starter Kit

Setting up a fresh Windows workspace for AI coding tools usually means reinventing folder boundaries and rules from scratch, so this AI-agnostic kit lays down `work/`, `private/`, 21 skills, and 3 tool configs in one script without overwriting your edits.

![AI Starter Kit — Windows workspace layout and setup overview](assets/readme/hero.png)

- **What:** An AI-agnostic Windows starter kit (`mundaneb3at/ai-starter-kit`) for Claude Code, Codex, and OpenCode, paired with the [Learning Harness](https://github.com/mundaneb3at/sim-maker-kit).
- **How:** `setup.ps1` builds `work/` and sibling `private/`, places rules, 21 skills, and tool configs without overwriting edits; `update-kit.ps1` merges newer releases safely.
- **Run:** `powershell -NoProfile -File ./setup.ps1 -Tool none -Base ./smoke-base` (expects exit `0`; re-run after editing a file to confirm edits stay intact).

Interactive 3D view: [mundaneb3at.github.io/showroom](https://mundaneb3at.github.io/showroom/)

## Pilot Architecture

![One folder, 3-layer OS — architecture mental model](docs/diagrams/one-folder-3-layer-os.svg)

- **Scope & boundary:** Windows PowerShell 5.1+ scaffold and three-way updater; deterministic non-overwriting file placement with an explicit, probe-verified security boundary ([Security Model](docs/SECURITY-MODEL.md)).
- **Verification contract:** Fresh-account idempotency check plus `setup-tutor` boundary probes; see [Pilot Architecture](docs/PILOT-ARCHITECTURE.md).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/diagrams/system-architecture-dark.svg">
  <img alt="System architecture diagram" src="docs/diagrams/system-architecture-light.svg">
</picture>

## Deep Docs

- [Deep Research Protocol Lite](docs/DEEP-RESEARCH-PROTOCOL-LITE.md)
- [Kits Hub (`sim-maker-kit`, `panel-kit`, Learning Harness)](docs/KITS-HUB.md)
- [Learning Harness — Public Predict-First Study Loop](docs/LEARNING-HARNESS-PUBLIC.md)
- [Full Reference, Setup & Phase Ladder](docs/REFERENCE.md)
- [21-Skill Catalog & Learning Harness (`sim-maker-kit`)](docs/SKILLS.md)
- [Security Model ("The Honest Wall")](docs/SECURITY-MODEL.md)
- [Active AI-Walker & Receipt Playbooks](docs/PLAYBOOKS.md)
- [Verification & Provenance](docs/VERIFICATION.md#ai-starter-kit)
