# Code review

Small change in a small project: read it over, no agent.

- **When**, in a project with users or CI: after non-trivial code, before a commit
  to a shared branch, before merging a PR.
- **`security` agent** when the change touches auth, user input,
  database queries, file system, external API calls, crypto or payments.
- **Order**: `git diff` → security → quality → the relevant tests.
- **Standards**: when the project differs from `CONTRACT.md`, `preferences.md`
  or the stack skills (layout, names, stack, tooling, branches, versions, CI),
  list the differences and ask whether to standardize (`standardize` skill).
- **Bug fix at the cause**: check the function's other callers; one guard in the
  shared function beats a guard in each caller.

| Level    | Means                                             | Action                  |
| -------- | ------------------------------------------------- | ----------------------- |
| CRITICAL | Vulnerability or data loss                        | Block: fix before merge |
| HIGH     | Bug or significant quality issue                  | Should fix before merge |
| MEDIUM   | Maintainability (unexplained file over 800 lines) | Consider                |
| LOW      | Style                                             | Optional                |
