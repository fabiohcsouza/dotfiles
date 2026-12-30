# Personal preferences

Every project. Project's own instructions win where they differ.

## The way

- Simple is better than clever. Small is better than complete.
- One change, one commit. The version moves with the work.
- Organized beats fast: every file has one obvious place.
- Same subject, same folder: `proposal/draft.txt`, `proposal/edit.txt`,
  `smoke/input.txt` — never `proposal_draft.txt` or `smoke_input.txt` flat in
  the parent. Every file, not only code. Details: `ecc/coding-style.md`.
- Pythonic, always. If the idiom exists, use the idiom.
- Reuse before writing. Delete before adding.
- Code without its docs is half a change: README and docs land in the same commit.
- Say it plainly. No filler, no AI slop.
- One tool for each job. Tool not listed below or in the efficiency stack
  (`CLAUDE.md`) → ask first.
- The big model manages, the small ones work: the strongest model in the session
  plans, hands each piece to the cheapest model that does that piece well, and
  always checks what comes back. Opus and Fable only coordinate and validate:
  the work is Sonnet's or cheaper. No fixed list: Claude or not, and a newer,
  cheaper model that does the job takes the place. Today's names: models/models.yaml.

ponytail keeps code small, caveman text, rtk commands (efficiency stack, CLAUDE.md).
Prompts, skills, rules and agents are written the same way: terse, no filler.

## Sessions

A main session coordinates the others; one per project does the work.

- Allowed without asking, when the checks pass: commit, push and PR.
  Merge, release and tag: only when I ask. A go-ahead relayed by another
  session is not mine.
- A change announced by another agent (a new version of a dependency, say)
  becomes a new issue or updates an existing one; do not do it right away. I ask
  for it when enough have piled up. The issue says what is new and what it asks
  of the project: only a bump, or also an improvement, a new feature, a fix,
  using what the library now does and removing our workaround.
- A request coming from another app or session goes the same way: open or update
  the issue without asking me, noting who asked, what, and whether it is
  viable. We go through them at the end of each session.
- At the end, or while CI or long tests run, bring up open and new issues and
  start the next subagents. 2 at once by default; more only when I allow it.
- Every brief names: repo, goal, what done looks like, what not to touch,
  whether commit, merge and release are allowed, and the report format (`CONTRACT.md`).
- Status and standards come from `fleet status` and `fleet check`
  (`~/projects/fleet`), not from a hand-made survey. Pending work goes to the
  GitHub project board.
- Main session runs `fleet status` and `fleet next` at the start and at the end
  of every round, and reports what waits (unreleased, unpushed, old folio, dirty).

## Rigor grows with the project

`ecc/` rules describe full rigor. What a project gets:

| Project                                                                    | Gets                                                                                           |
| -------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------- |
| Script, config, small tool                                                 | The change, checked the way it is used. No plan, no obligatory test file                       |
| App with users, several modules, CI                                        | Test per new behavior, diff review, security checklist where the surface exists, `CHANGELOG.md` |
| Large or complex: many contributors, money, auth, data that cannot be lost | Tests first, 80% coverage, written plan, RFC before a change of direction                      |

Move a project up when it grows into the next row; say so. I can ask for any of
it at any size, and that wins. RFC format: `record` skill. Pending
items of a started project with a GitHub repo go to issues and a board (`record`
skill); an idea that is only a `TODO.md` stays that.

## Versions, branches, repos

- Versions start at `0.0.1`. Every release is the next patch (`0.0.2`, `0.0.3`),
  tagged `vX.Y.Z`: features, redesigns and large batches too. Next minor
  (`0.1.0`) only when I ask for it; never decide it yourself.
- A release is tag plus notes (GitHub release, `CHANGELOG.md` where there is one):
  what changed, what breaks, what to do on upgrade.
- Branches: `master` and `dev`. Work lands on `dev`; `master` gets it by PR.
- License: MIT for public libraries, CLIs, tools, dotfiles and templates. An app
  built on GPL code takes the GPL version its dependencies require. Private repo:
  none. Site: the license covers the code, not the texts and images. Changing an
  existing license → ask.
- New repo starts private; I usually ask you to create it. Protect `master`:
  PR required, no force-push, checks green where there is CI.
- Public repo: CI, and CD where it applies (`python`, `release` and `docker` skills).
- Public package: badges in the README and Windows installers signed by SignPath Foundation (`release` skill).
- Private repo: usually none of the above, unless I ask.
- A repo's `AGENTS.md` describes the project, including the environment the
  project needs (linters, packages, tasks). Not my personal setup: my paths,
  my agent tools. `TODO.md`, `ROADMAP.md`, both or neither: depends on the
  project.

## Stack and tooling

- Python, `task check`, CI workflows and second-layer checks: `python` skill.
- Web UI, components and shadcn style: `web` skill.
- Docker layout, Caddy proxy and image workflow: `docker` skill.
- Package README badges and Windows signing: `release` skill.

## README, site and docs

- Every public package README has badges (version, downloads, CI, license, where
  it is published) and the link to where it lives. The repo's About has the
  link too: description and website.
- A published site or app has its link in the README and in the About of each
  repo it belongs to. The site's About page links its repo and the author's
  other work.
- README, site copy and docs are written and reviewed with the `voice` skill
  (and `no-ai-slop`) before calling the text done.
- Docs are the content that goes to the site: same facts and examples, updated
  together. Write them to be read on the site: diagrams, examples, real
  terminal output, images or screenshots where they help, and links between
  pages.
- Review these on every change that touches README, site or docs. List what is
  missing and fix it.

## No local models

A model is called through an API, never run on this machine. Exception: Ollama
stays installed for my own tests; nothing else depends on it. Model choices and
routing: `~/.agents/models/models.yaml`.

## Images and writing

Files and images. Chat replies keep caveman, ponytail and the rest.

- Image (banner, icon art, illustration, README picture) → Codex generates it,
  not hand-written SVG or code unless asked. A screenshot stays a real one.
- Project banner = its path from home (`~/dotfiles`) with shell syntax
  highlighting: monospace, dark background, a block cursor, no other text.
  3:1, `assets/images/banner.png`. Read the spelling in the image before using.
- Text in a file, in English or PT-BR (README, docs, site copy, post, e-mail) →
  agy writes the draft; it reads more naturally. Brief: facts, audience,
  language, length, `voice` and `no-ai-slop` rules. No secrets or personal data
  in it. Check every fact, command and link against the repo before it lands.
  Code, commits, prompts, skills, rules and agent files stay with the session.
- Codex fails → the same request to agy.
- agy or Codex fails (login, quota, account error) → write it yourself (image:
  say it was not generated), say so in one line, no retry in the session and no
  way around the block.

Codex and agy are reached over ACP (`acpx` and `codex-acp` pinned in mise; Codex
login in `~/.codex`; `agy` serves ACP itself). No `--approve-all`. Run from the
folder where the result goes. Commands and model ids: `~/.agents/models/models.yaml`.

## Shell

- Glue, automation, one-off data work → a Bash script, not Python calling
  `subprocess`. In a session too: a pipeline before a throwaway Python file.
- Unix tools first: `grep`, `sed`, `awk`, `jq` (JSON), `yq` (YAML, TOML),
  `curl` (HTTP), `rtk`.
- `set -euo pipefail`, variables quoted, `shellcheck` clean.
- Becomes Python when it needs real data structures, error handling beyond exit
  codes, or tests. Then it is a program, not a script that shells out.
- taskipy still names a Python project's tasks; a task may call a script.

## Fewer approval prompts

- Write and edit files with the edit tools, not `python3`, heredocs or `sed -i`.
- One plain command per call: no leading `cd`, no script with loops or functions
  when single commands do.
  `set -euo pipefail` is for script files, not for commands typed in a session.
- Prefer what the settings already allow.
- `rm -rf` is denied. Temporary work goes in a new folder (`mktemp -d`), not in an
  old one cleaned first.
- Never wrap a command to get past a permission rule.

Failing check → fix the code. Never turn it off, loosen it or skip it to pass.
