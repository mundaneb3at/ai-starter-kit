# Kits Hub — ai-starter-kit

`ai-starter-kit` is the front door for every kit. This page is an **index**: each sub-kit keeps its own repo and URL. Nothing is moved or renamed.

## 1. The Dual-Layer Conveyor Contract

Every kit repo is read by two audiences, so it ships two layers.

| Layer | Audience | Contract |
|---|---|---|
| **Layer 1 — README** | A human scanning for 5 seconds | At most 45 lines. One-sentence problem, one picture, What / How / Run bullets, one runnable check with its expected exit code, links down to Layer 2. No walls of text. |
| **Layer 2 — `docs/` + `AGENTS.md`** | AI agents and downloaders | `docs/*.md` hold the reference detail (architecture, usage, verification, security model). `AGENTS.md` stays under 150 lines: folder map, commands, boundaries, done-checks. Machine-readable: stable headings, tables, exact commands. |

Rules that hold across both layers:

- A claim in Layer 1 must have a check in Layer 2 that proves it.
- No metric appears unless a recorded run produced it.
- Links between repos use absolute `https://github.com/mundaneb3at/<repo>` URLs, so a downloaded copy still resolves.

These are the contract, the target each kit is brought to. They are not a claim that every repo already meets them.

## 2. Sub-kits

| Sub-kit | Repo | What it gives you | Layer 2 entry |
|---|---|---|---|
| Starter workspace | [ai-starter-kit](https://github.com/mundaneb3at/ai-starter-kit) | `setup.ps1` scaffold, 21 skills, 3 tool configs, safe updater | [REFERENCE.md](REFERENCE.md), [SKILLS.md](SKILLS.md), [SECURITY-MODEL.md](SECURITY-MODEL.md) |
| Learning Harness (profile pin 2) | learning-harness-public + study skills | Predict first, then check your answer blind; keys stored as salted SHA-256 only | [LEARNING-HARNESS-PUBLIC.md](LEARNING-HARNESS-PUBLIC.md) |
| Simulators (profile pin 3) | [sim-maker-kit](https://github.com/mundaneb3at/sim-maker-kit) | Offline one-file STEM simulators with Learn, Explore and Practice modes | That repo's README |
| Agent Harness child | [ai-courier](https://github.com/mundaneb3at/ai-courier) | Gate that checks every manifest and SHA-256 digest before an agent hand-off lands. Folded under the Agent Harness tree; URL unchanged | That repo's README |
| Agent Harness child | [codex-token-tracker](https://github.com/mundaneb3at/codex-token-tracker) | Terminal report of quota use per model, totals reconciled. Folded under the Agent Harness tree; URL unchanged | That repo's README |
| Agent Harness child | panel-kit (switchboard) | Dependency-free PowerShell status board: describe checks in a markdown table, print a cockpit view on demand | That repo's README |

Profile pin order (Roster C): AI-Starter-Kit, learning-harness-public (includes sim-maker-kit), session-backbone, brain-index, coach-cue-engine. Each links the [3D showroom](https://mundaneb3at.github.io/showroom/).

## 3. Pick a kit in one step

- New machine, want rules and skills in place → **ai-starter-kit**
- Studying a STEM topic and want to test yourself, not just read → **Learning Harness**
- Want one terminal view of file ages, counts and live gauges → **panel-kit**
- Want to see where your agent quota went → **codex-token-tracker** (Agent Harness tree)

## 4. For agents

Read order: this file → the sub-kit README → its `AGENTS.md` → the `docs/` file the task needs. Each kit's done-check is the command in its README's **Run** line; treat a non-zero exit as not done.
