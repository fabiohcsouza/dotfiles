# Claude

@~/.agents/CONTRACT.md

## Subagents

`deep` for difficult cross-cutting work, `debugger` for root cause, `fast` for small
bounded edits, `reviewer` and `security` for read-only audits, `verifier` for
PASS/FAIL/BLOCKED evidence, `frontend` for impeccable UI work, `shape` for product
definition. `Explore` and `Plan` are built in — do not duplicate them.

### Model routing

**Opus and Fable only coordinate and validate.** In a session on either, they plan, hand
each piece to the cheapest model that does it well, and check what comes back.
Implementation, searching, reading many files, docs and long command output go to Sonnet
(`model: sonnet`) or cheaper, never done by them. Only an edit of a few lines is done
directly. Expensive tokens are mostly the context reread on every call: keep it short,
and start a new session for a new task. Two pools:

| Piece                                           | OpenCode Go, first choice                  | Claude, fallback                                              |
| ----------------------------------------------- | ------------------------------------------ | ------------------------------------------------------------- |
| Mechanical, bounded: docs, renames, small edits | DeepSeek Flash                             | Haiku (`fast`)                                                |
| Default coding, UI, tests, a small diff         | DeepSeek Flash, Qwen                       | Sonnet (`frontend`, `general-purpose` with `model: sonnet`)   |
| Checking a claim or a diff before delivery      | none: Claude checks                        | Sonnet (`verifier`)                                           |
| The hard parts: design, root cause, security    | Kimi, DeepSeek Pro, GLM, Grok              | Opus (`deep`, `debugger`, `reviewer`, `security`)             |
| Choices and trade-offs                          | none: Claude decides                       | Opus, or the orchestrator itself                              |

Decision models (Jev, Luna Decision, Gemini Decision) and embedding models are never
subagents: they answer only through their own API, the first with typed answers, the
second with vectors. They are for a program that classifies, routes or searches.

Use the newest model that does the task well at the lowest quota cost, whatever the
family. Default today (2026-12-26): DeepSeek V4.1 Flash; a costly model only when the
default is not enough. Prices and quotas change, so none is written here: before the
first dispatch of a session to OpenCode, fetch the releases
<https://opencode.ai/inference/go/v1/models> and the prices and limits
<https://opencode.ai/docs/console/go.md>, and choose by what they say then. Gemini
goes through agy, not OpenCode; agy fails → the session takes over.

The named agents above already run on Claude, so the OpenCode limit never stops them.
OpenCode Go shares one 5-hour limit and the heavy models exhaust it: at most 2 agents
at once, short briefs, small tasks done directly. The table names families: use the
newest version the session lists. No OpenCode model listed → the Claude column.

**Limit hit** (the error says quota, rate limit or usage limit): do not ask, do not wait,
do not stop. Re-run the same brief on the Claude tier of its row, say in one line which
model took over, and keep going. Never retry the limited model in a loop; try OpenCode
again at the next dispatch after the window (5 hours) has passed.

## Efficiency stack

- **rtk** rewrites shell commands to their token-compressed form through a PreToolUse
  hook. It is transparent. `rtk gain` shows the savings; `rtk proxy <cmd>` runs a
  command unfiltered.
- **ai-memory** (plugin and a local server) captures each session through hooks and
  hands it to the next one, in any agent. Its MCP tools search what earlier sessions
  did; `ai-memory doctor` shows what it captured.
- **caveman** compresses prose. `/caveman` for one session, or the `Caveman` output
  style in `/config` to make it the default. Code, commits and error text stay verbatim.
- **ccusage** (mise) reports the tokens used from the local logs of Claude Code, Codex
  and opencode: `cu`, `cu blocks --live` for the 5-hour window, `dots usage`.
- **ponytail** (plugin) cuts unnecessary *code*: YAGNI, reuse, stdlib first.
- **impeccable** is the UI design and critique playbook set.
- **emil-design-eng** (on trial) covers interaction and animation polish.
- **web-design-guidelines** (on trial) audits UI code against Vercel's rules.
