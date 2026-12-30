---
name: record
description: Keep a project's record - RFCs (docs/rfc/), the CHANGELOG, pending items as GitHub issues and a board, and hand work over across sessions. Use when a decision changes direction, or the user asks for history, an RFC, a handoff, issues or a board.
---

Project history lives in `CHANGELOG.md` (what shipped, per release) and
`docs/rfc/` (why a direction changed). No `docs/log.md` (it repeated the
CHANGELOG) and no parallel SPEC/DESIGN/.spec/.mem copies of the same state
(a UI's `DESIGN.md` from the `web` skill is separate). `TODO.md` stays the list
of what is left for projects without a repo.

Use an RFC before a change of direction in large or complex projects, or at any
size when asked. If the repo already has its own record format, use it instead
of adding a second one.

## RFC: `docs/rfc/NNNN-short-title.md`

One file per change of direction, written before the work, numbered from `0001`.

```markdown
# 0003: Videos play from a light copy

- Status: draft | accepted | rejected | superseded by NNNN
- Date: 2026-12-19

## Context
What hurts now, with numbers.

## Proposal
What changes, where, and what it costs.

## Alternatives
Each one considered, and why not.

## Consequences
What gets better, what gets worse, what must be watched.
```

- Show the draft to the user; `accepted` or `rejected` is their call, never
  yours.
- Never rewrite an accepted RFC to mean something else: write a new one and mark
  the old `superseded by NNNN`.
- Keep rejected RFCs so the same debate does not reopen.

## Pending work on GitHub

Once a project has a GitHub repo, GitHub issues and the single central GitHub
Project managed via `fleet board` (`~/projects/fleet`) are the source of truth.
`TODO.md` is only for unstarted projects without a repo.

- Open one issue per real pending item: unfinished work, bugs with an unknown
  cause, manual checks not yet done. Short title; body with context and a
  checklist. Use existing repo labels (`bug`, `enhancement`, `documentation`);
  create none.
- Use a milestone for a phased plan, with one issue per phase pointing to its
  RFC.
- `fleet board --project <number>` adds open issues across repos (requires the
  `project` scope via `gh auth refresh -s project`, which only the user runs).
- Derive pending items from project records (`TODO.md`, RFCs, open PRs); invent
  none. Never put private data or secrets in an issue on a public repo. Close
  obsolete issues as not planned with the reason.

## Handoff

When work stops unfinished, record what remains and the next useful action in
`TODO.md` or the GitHub issue. Do not create a separate handoff file.

## Never

Secrets, tokens, private data, raw transcripts, large command output, or guesses
written as facts.
