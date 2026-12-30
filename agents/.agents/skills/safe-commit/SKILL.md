---
name: safe-commit
description: Create a reviewed Conventional Commit from the intended changes, without pushing.
argument-hint: [what the commit covers]
disable-model-invocation: true
allowed-tools: Bash(git status:*), Bash(git diff:*), Bash(git log:*), Bash(git add:*), Bash(git commit:*), Read, Grep, Glob
---

Create a safe commit for: $ARGUMENTS

1. Inspect `git status`, the full intended diff, and recent commit style.
2. Leave unrelated or generated changes unstaged.
3. Scan the intended diff for secrets, credentials, tokens, private keys and
   sensitive personal data. Stop if any appear.
4. Run focused checks if the diff lacks evidence they passed.
5. Stage explicit intended paths only. Never `git add .`, `git add -A`, or
   force.
6. Review the staged diff.
7. Commit in the repo's style; otherwise `<type>: <description>` (optional
   body). Types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `perf`,
   `ci`. No `Co-Authored-By`.
8. Show final status and the commit hash.

## Pull request (when opening one)

1. Read the whole branch history, not only the last commit:
   `git diff <base>...HEAD`.
2. Summarize what changed, why, and the test plan.
3. Run `git push -u` on a new branch in a call of its own.
4. Before asking for review: CI green, conflicts resolved, branch up to date.

Never amend, bypass hooks, reset unrelated work, or push during commit.
