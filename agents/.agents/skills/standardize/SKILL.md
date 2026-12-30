---
name: standardize
description: Audit a project against my standards (layout and names, stack, tooling, branches, versions, CI, docs) and ask whether to standardize; never convert unasked. Use when a project looks different from my rules, or when you notice a difference while reviewing or working in it.
argument-hint: [repo or path; empty for the current project]
---

Audit: $ARGUMENTS (default: current repo). Read-only until the user answers.

## Compare against

Read only what the project has a surface for. The project's own documented
decisions win, except the one being questioned.

- `~/.agents/CONTRACT.md` and `~/.agents/rules/preferences.md`: `dev`/`master`,
  version `0.0.1` + patch tags `vX.Y.Z`, license, README badges, CHANGELOG,
  `AGENTS.md`, rigor by project size, docs layout.
- `~/.agents/rules/ecc/coding-style.md`: subject subfolders instead of
  `<subject>_<part>` names (`proposal_draft.txt` → `proposal/draft.txt`),
  `assets/`, `docs/`, `scripts/`, file limits.
- The stack skill that matches (`~/.agents/skills/`): `python`, `web`, `docker`,
  `release`, `docs` — e.g. `uv`/`ruff`/`ty`/`taskipy`, no Makefile; compose
  services instead of a supervisor script; Caddy layout.
- `fleet check <repo>`: automated findings, if any.

## List the differences

One line each: `path` — what it does vs the standard — the change in a few
words. Include layout and names, stack and tooling, repo conventions, and
public text (`voice`, `no-ai-slop`). Only real deviations, no style nits, no
items the project docs already settled as "no".

## Ask once

Show the list, grouped, and ask one question: standardize all, some, or none
(AskUserQuestion when available).

- Yes: apply only what was approved, with the project's checks.
- No: record the rejected difference in the project's docs (`AGENTS.md` or
  `docs/decisions.md`) and leave the code alone; do not ask again.
