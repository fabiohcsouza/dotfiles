# Claude

@~/.agents/CONTRACT.md

## Subagents

`deep` for difficult cross-cutting work, `debugger` for root cause, `fast` for small
bounded edits, `reviewer` and `security` for read-only audits, `verifier` for
PASS/FAIL/BLOCKED evidence, `frontend` for impeccable UI work, `shape` for product
definition. `Explore` and `Plan` are built in — do not duplicate them.

### Model routing

**Big models plan, cheap models execute.** Routing (providers, tiers, roles, modes,
how to call) lives only in `~/.agents/models/models.yaml`; read it before dispatching
subagents or models. A model the user names wins over the list. `discover.sh` beside
it shows what each provider offers now. Every brief says which model does the work.

## Efficiency stack

- **rtk** rewrites shell commands to their token-compressed form through a PreToolUse
  hook. It is transparent. `rtk gain` shows the savings; `rtk proxy <cmd>` runs a
  command unfiltered.
- **ai-memory** (plugin and a local server) captures each session through hooks and
  hands it to the next one, in any agent. Its MCP tools search what earlier sessions
  did; `ai-memory doctor` shows what it captured.
- **caveman** compresses prose. `/caveman` for one session, or the `Caveman` output
  style in `/config` to make it the default. Code, commits and error text stay verbatim.
- **ccusage** (mise) reports the tokens used from the local logs of Claude Code and
  Codex: `cu`, `cu blocks --live` for the 5-hour window, `dots usage`.
- **ponytail** (plugin) cuts unnecessary *code*: YAGNI, reuse, stdlib first.
- **impeccable** is the UI design and critique playbook set.
- **emil-design-eng** (on trial) covers interaction and animation polish.
- **web-design-guidelines** (on trial) audits UI code against Vercel's rules.
