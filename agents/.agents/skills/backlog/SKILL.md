---
name: backlog
description: Work through all pending items (GitHub issues, else TODO.md) one after another without stopping to ask - analyze, plan, implement, test, commit, push, wait for CI, next. User-invoked only.
disable-model-invocation: true
---

# Backlog

Invoking this skill authorizes committing and pushing each item to the work
branch (`dev`) for the whole run. It authorizes nothing else: no merge to
`master`, no tag, release or deploy, and no force-push.

Arguments narrow the list (`/backlog label:bug`, `/backlog 12 14`).

## Start

1. List open items: `gh issue list --state open --limit 200`, else `TODO.md`.
2. Drop items already finished on the work branch (`Closes #N` in
   `git log origin/master..dev`): they stay open until `master` merges them.
3. Keep the remaining items in the session task list, blockers and bugs first.
4. State the order in a few lines and begin without waiting for a reply.

## Each item

1. Analyze: read the issue and the code it touches.
2. Plan: write a few lines in chat. No approval needed.
3. Implement, including docs.
4. Verify with the project's check command.
5. Commit that item alone (`Closes #N`), then push.
6. Wait for CI (`gh run watch --exit-status`, in the background). On red: fix
   and push again; after three failed tries, park it.
7. Start the next item in the same turn.

## Never ask "shall I continue?"

Do not end the turn, report progress and wait, or offer to continue while an
item remains. A finished item, a long run or a full context is no reason to
stop. Make routine choices from the repository and note them in the commit body.

## Park, do not stop

Park any item that needs my decision (product choice, credential, cost,
destructive or irreversible step): comment on the issue with what is needed,
then move on.

## Stop only when

- nothing remains except parked items,
- the work branch itself is broken and every remaining item depends on it, or
- a denied permission blocks every remaining item.

Finish with `done:` (commit per item), `missing:`, `need you:` (parked items).

After context compaction, run Start again and continue.
