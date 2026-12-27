---
name: record
description: Keep a project's record - RFCs (docs/rfc/), the CHANGELOG, pending items as GitHub issues and a board, and hand work over across sessions. Use when a decision changes direction, or the user asks for history, an RFC, a handoff, issues or a board.
---

A project's history lives in `CHANGELOG.md` (what shipped, per release) and
`docs/rfc/` (why a direction changed). No `docs/log.md`: the log repeated the
CHANGELOG. Nothing else: no SPEC/DESIGN/.spec/.mem copies of the same state (the
`DESIGN.md` of a UI, `web` skill, is not one). `TODO.md` stays the list of what
is left.

When: large or complex → RFC before a change of direction. Any size when asked.
Repo already has its own record → use that, do not add a second.

## RFC: `docs/rfc/NNNN-short-title.md`

One per change of direction, written before the work. Numbered from 0001.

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

- Draft → show the user → `accepted` or `rejected` is their call, never yours.
- An accepted RFC is not edited to mean something else: write a new one, mark
  the old `superseded by`.
- Rejected ones stay: they stop the same debate from reopening.

## Pending work on GitHub

Every project with a GitHub repo whose work has started. `TODO.md` stays the list;
issues and a board mirror it, so closing an item changes both in the same change.
A project that is only a `TODO.md` (an idea, not started) stays that way: no issues,
no board. When the work starts, mirror the file then.

- One issue per real pending item: what is left, bugs whose cause is not found,
  manual checks never done. Short title; body with the context and a checklist.
  Labels the repo already has (`bug`, `enhancement`, `documentation`); make none.
- A milestone per plan in phases, one issue per phase pointing to its RFC.
- A board named like the project, linked to the repo, issues in `Todo`:

  ```bash
  gh project create --owner <owner> --title <name>
  gh project link <number> --owner <owner> --repo <repo>
  gh project item-add <number> --owner <owner> --url <issue-url>
  gh project field-list <number> --owner <owner>    # the Status ids
  gh project item-edit --id <item> --project-id <project> --field-id <status> --single-select-option-id <option>
  ```

  Needs the `project` scope: `gh auth refresh -s project`, which only the user
  runs. The board starts private, as a table; the Board (columns) view is made
  on the page, because the API cannot create views.
- List what is pending from what the project records (`TODO.md`, RFCs, open
  PRs); invent no item. No private data or secret in an issue of a public repo.
  An issue that no longer makes sense is closed as not planned, with the reason.

## Handoff

Work stops unfinished → `TODO.md` (or the GitHub issue) carries what is left
with the next useful action. No separate handoff file.

## Never

Secrets, tokens, private data, raw transcripts, large command output, guesses
written as facts.
