# agents

How I work, written once. Claude reads it; `claude/` holds the tool's own
configuration. Linked into `~/.agents/`.

## Structure

```text
agents/.agents/
├── CONTRACT.md          scope, verification, reporting, git safety
├── models/
│   ├── models.yaml      single model routing file (providers, tiers, roles, modes)
│   └── discover.sh      check live offered model ids against models.yaml
├── rules/
│   ├── preferences.md   the way, sessions, rigor by project size, versions, docs, shell, stack pointers
│   └── ecc/             code-review, coding-style, security
└── skills/              one folder each, one SKILL.md

claude/.claude/          CLAUDE.md, settings, hooks, agents/, links to the above
```

## Who reads what

| Piece         | Claude                                           |
| ------------- | ------------------------------------------------ |
| `CONTRACT.md` | imported by `CLAUDE.md`                          |
| `models/`     | referenced by `CLAUDE.md` and `preferences.md`   |
| `rules/`      | links in `~/.claude/rules/`                      |
| `skills/`     | links in `~/.claude/skills/`                     |

## Skills

Each opens only when its subject comes up, and holds what is mine, not general
knowledge.

| Skill               | Holds                                                                                  |
| ------------------- | -------------------------------------------------------------------------------------- |
| `python`            | Stack, starting `pyproject.toml`, `task check`, CI (lint, test, publish), library, API |
| `web`               | What to reach for, components, shadcn style, `DESIGN.md` and tokens                    |
| `docker`            | `docker/`, `compose.yml`, `.dockerignore`, `.env`, Caddy, the image workflow           |
| `labs`              | The test labs in `vms/`: which one, how to start, share and stop it                    |
| `record`            | `CHANGELOG.md`, `docs/rfc/`, issues and a board for the pending items                  |
| `library-docs`      | A library's docs site: Zensical with zensical-folio, pages, navbar, home page          |
| `release`           | README badges and Windows signing of a published package                               |
| `no-ai-slop`        | Editing a draft into plain writing                                                     |
| `voice`             | How I speak and write: phrasing, words, what I reject                                  |
| `backlog`           | `/backlog`: every pending item, one after another: commit, push, CI, next              |
| `safe-commit`       | A reviewed commit without pushing; PR checklist                                        |
| `tests`             | Tests for a behavior, with the repository's setup                                      |
| `verify`            | Independent PASS/FAIL/BLOCKED check with evidence                                      |
| `docs`              | Documentation from verified code                                                       |
| `project-bootstrap` | A project foundation from a brief                                                      |
| `standardize`       | Audit against my standards; lists differences and asks whether to standardize          |

## Outside skills (`npx skills`)

Third-party skills live in `agents/.agents/skills/` (gitignored via
`agents/.gitignore`), pinned in `agents/skills-lock.json` (excluded from Stow
by `agents/.stow-local-ignore`). Restore them on a new machine:

```bash
cd ~/dotfiles/agents && npx -y skills@1.13.1 install --frozen-lockfile
```

Managed skills: `caveman`, `caveman-commit`, `caveman-compress`,
`caveman-help`, `caveman-review`, `emil-design-eng`, `web-design-guidelines`,
`accessibility-engineering`, `shadcn`, `remotion-best-practices`, `grill-me`,
`grilling`, `user-qa`, `cro`, `copywriting`, `seo-audit`, `security-audit`.

| Skill            | Holds                                                                                          |
| ---------------- | ---------------------------------------------------------------------------------------------- |
| `grill-me`       | Design/plan interview command; delegates to `grilling`                                         |
| `grilling`       | Relentless design-tree interview in rounds to sharpen a plan, decision, or idea                |
| `user-qa`        | Manual QA of a PR or branch as a real user, with repeatable JSON scenarios and a shareable guide |
| `cro`            | Conversion rate optimization analysis for pages and forms                                      |
| `copywriting`    | Writing or rewriting landing, homepage, pricing, or feature page copy                          |
| `seo-audit`      | Technical, on-page, title, international, and local SEO diagnosis                              |
| `security-audit` | Source-first vulnerability review and security audits for codebases, APIs, services, and diffs |

All 17 are symlinked from `claude/.claude/skills/`. `content-outliers` and
`slide-video` have no upstream source and stay local in `claude/.claude/skills/`.

## Agents

Defined in `claude/.claude/agents/`. Same names and roles:

| Agent      | For                                             | Edits |
| ---------- | ----------------------------------------------- | ----- |
| `fast`     | Small bounded edits, docs, mechanical changes   | yes   |
| `deep`     | Difficult, cross-cutting work and migrations    | yes   |
| `debugger` | Root cause of a failure; the fix when asked     | yes   |
| `frontend` | UI with the impeccable playbooks                | yes   |
| `shape`    | Product scope, requirements, briefs             | docs  |
| `reviewer` | Review of the diff, callers and tests           | no    |
| `security` | Reachable attack paths                          | no    |
| `verifier` | PASS, FAIL or BLOCKED, with evidence            | no    |

The strongest model plans and checks; the cheapest that does the piece well
does it (`rules/preferences.md`, routing in `models/models.yaml`).

## Adding

New file here → `stow --restow agents`. Claude must see it → a link in
`claude/.claude/rules/` or `claude/.claude/skills/`, and one in `~/.claude/`.

More: [docs/07-ai.md](../docs/07-ai.md).
