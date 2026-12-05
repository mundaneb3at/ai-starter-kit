# Learning Harness — public workflow

A study loop that makes you commit to an answer before you see one. Built from the study skills in [ai-starter-kit](https://github.com/mundaneb3at/ai-starter-kit) ([SKILLS.md](SKILLS.md)) and the offline simulators in [sim-maker-kit](https://github.com/mundaneb3at/sim-maker-kit). Part of the [Kits Hub](KITS-HUB.md).

## 1. The predict-first loop

| Step | You do | The harness does |
|---|---|---|
| 1. Predict | Write your answer or sketch the result cold | Waits; shows nothing yet |
| 2. Run | Open the simulator or the worked check | Shows the real outcome |
| 3. Compare | Mark match / partial / miss | Asks *why* before *how* for any miss |
| 4. Rep | Redo the problem from scratch | Grades the redo, not the first try |

Skills used: `tutor` (full session), `quiz-me` (one concept, cold), `primary-source` (check a claim against its source).

## 2. The blind-check pattern

The grader compares your answer to a key **you cannot see** while you work.

- The key lives in a separate file the study session never opens.
- A small script reads both, prints only match / miss per item, and never prints the key itself.
- You see the key only after the attempt is graded.

Status: the pattern is described here; a public reference script (`blind_check.py`) is **not yet published**.

## 3. Offline HTML explainers — standard

Every explainer page ships as a single self-contained HTML file:

- No CSS framework CDN (no Tailwind CDN); styles are inline.
- No `localhost` or LAN calls; no analytics or tracking scripts.
- No web-font links; system font stack only.
- Opens from disk with networking off and still works.

Pages that do not yet meet this are fixed before publishing, not after.

## 4. What stays private

Public: the loop, the skills, the simulators, generic example problems.
Not public: personal study notes, course answer keys, graded attempts, schedules, or anything tied to a specific person or course enrolment.
