---
name: python
description: My Python baseline - the pyproject.toml a project starts from (uv, ruff, ty, tach, vulture, xenon, semgrep, bandit, pip-audit, pytest, rumdl, taskipy), the task check order, the GitHub Actions workflows (lint, test, publish), and how I build a library or an API. Use when starting or configuring a Python project, its CI, a library release, or a FastAPI service.
---

Existing project decisions win.

## Stack

| Job                   | Tool                                                          | Not                                      |
| --------------------- | ------------------------------------------------------------- | ---------------------------------------- |
| API                   | FastAPI                                                       | Flask, Django                            |
| Models and validation | Pydantic                                                      | dataclasses at a boundary                |
| Database              | SQLModel on PostgreSQL                                        | bare SQLAlchemy models, another ORM      |
| Settings              | pydantic-settings                                             | `os.environ` scattered in code, dotenv   |
| AI agents             | Pydantic AI (slim, graph, harness)                            | LangChain and the like                   |
| HTTP client           | httpx2                                                        | requests, aiohttp                        |
| Email                 | templates, password recovery by email, Mailpit in development |                                          |
| Tests                 | pytest; Playwright end to end                                 | unittest                                 |

New web project: start from the full-stack FastAPI template (JWT auth, hashed
passwords, dark mode, generated frontend client) with the stack in this skill.

## Workflow and testing

- **Reuse first:** codebase, stdlib, installed dependencies, then a maintained
  package. For something new and non-trivial, read the library's docs.
- **As the project grows:** a change spanning several files gets a short plan
  in the conversation; test new behavior; review the diff; commit when asked.
- **Testing types:** unit (functions, components), integration (API endpoints,
  database), end to end (critical user flows).
- **Large projects (or when asked):** tests first (write, see it fail, least
  code that passes, refactor) and an 80% coverage floor.

## Baseline

Tooling choices: `uv` (not pip, poetry, pipenv, conda), `ruff` (not black,
isort, flake8, pylint), `ty` (not mypy; pyright only as the editor's LSP),
`tach` for module boundaries and import cycles, `vulture` for dead code,
`xenon` for complexity, `semgrep` for the patterns `bandit` misses, `bandit`
and `pip-audit`, `taskipy` (not Makefile, justfile, or shell scripts for
tasks), `rumdl` (not markdownlint, prettier).

Below is the full starting `pyproject.toml`. Trim it to match the project
before using it; ask when unsure:

| Project                         | Keeps                                                                                           |
| ------------------------------- | ----------------------------------------------------------------------------------------------- |
| POC, MVP, validating an idea    | `[project]`, ruff, ty. No build system, no wheel, no tests unless asked                         |
| Script or app that is only run  | The above plus bandit, taskipy, tach, vulture, xenon and semgrep. No `[build-system]`, no wheel |
| Installed package, CLI, library | All of it: `[build-system]` and the wheel target exist to build and publish                     |

Keep a tool only when its target exists: no Markdown beyond a README → drop
`rumdl` (dev group, `[tool.rumdl]`, lint task); no `src/` to scan → drop
`bandit`, `tach`, `vulture`, `xenon`, `semgrep` (dev group, `tach.toml`, `rot`,
`complexity`, `semgrep` tasks); no dependencies → drop `pip-audit`; nothing to
run in sequence → drop `taskipy`.

Tests enter when the idea is validated and the project grows
(`rules/preferences.md`, "Rigor grows with the project"). Without tests, drop
`pytest`, `[tool.pytest.ini_options]`, `PT`, and the `test` task from `check`.

Set the package name, then run `uv sync` and `uv run task check`.

```toml
[project]
name = "myapp"
version = "0.0.1"
description = ""
readme = "README.md"
requires-python = ">=3.12"
dependencies = []

[build-system]
requires = ["hatchling"]
build-backend = "hatchling.build"

[tool.hatch.build.targets.wheel]
packages = ["src/myapp"]

[dependency-groups]
dev = [
    "bandit>=1.8",
    "pip-audit>=2.7",
    "pytest>=8.0",
    "pytest-cov>=6.0",
    "ruff>=0.11",
    "rumdl>=0.4",
    "tach>=0.35.3",
    "taskipy>=1.14",
    "ty>=0.0.26",
    "vulture>=2.16",
    "xenon>=0.9.3",
]

[tool.ruff]
line-length = 100
src = ["src", "tests"]

[tool.ruff.lint]
select = [
    "E", "W", "F",  # pycodestyle, pyflakes
    "I",            # import order
    "UP",           # modern syntax
    "B", "SIM",     # likely bugs, needless branches
    "RUF", "C4",    # ruff's own, comprehensions
    "N",            # naming
    "PT",           # pytest style
    "TC", "TID",    # typing-only imports, tidy imports
    "PTH",          # pathlib over os.path
    "PERF",         # small performance wins
    "LOG", "G",     # logging
    "S",            # security, with bandit
    "C90",          # complexity (mccabe)
]

[tool.ruff.lint.mccabe]
max-complexity = 10

[tool.ruff.lint.per-file-ignores]
"tests/**/*.py" = ["S101"]    # assert is what a test is for
"**/__init__.py" = ["F401"]   # re-exports

[tool.ruff.format]
quote-style = "single"
docstring-code-format = true

[tool.ty.rules]
all = "error"

[tool.pytest.ini_options]
testpaths = ["tests"]
addopts = ["--strict-markers", "--tb=short"]

[tool.coverage.run]
source = ["src"]
branch = true

[tool.rumdl]
disable = ["MD013", "MD033"]   # line length, inline HTML

[tool.rumdl.MD060]
enabled = true
style = "aligned"              # table columns padded to line up

[tool.taskipy.tasks]
fmt = "ruff format . && ruff check . --fix && rumdl fmt ."
lint = "ruff format --check . && ruff check . && rumdl check ."
type = "ty check"
rot = "tach check --dependencies && vulture --min-confidence 100 src && task complexity && task semgrep"
semgrep = "uvx semgrep@1.190.0 scan --config p/python --metrics off --error --quiet src"
complexity = "xenon --max-absolute B src"
sec = "bandit -q -r src && pip-audit --skip-editable"
test = "pytest"
check = "task lint && task type && task rot && task sec && task test"
```

`task fmt` rewrites. `task check` only reports: lint (`ruff`, `rumdl`) → types
(`ty`) → rot (`tach` module boundaries and import cycles, `vulture
--min-confidence 100` dead code, `xenon --max-absolute B` complexity,
`semgrep` patterns and flows `bandit` misses) → security (`bandit`, `pip-audit`
for CVEs in dependencies) → tests (`pytest`). On a failing check, fix the code;
never loosen the rule.

`tach.toml`, starting with the package as one module; add layers and modules as
packages appear (`tach mod`):

```toml
source_roots = ["src"]
exact = true
forbid_circular_dependencies = true

[[modules]]
path = "myapp"
depends_on = []
```

`semgrep` runs through `uvx`, pinned, not in the dev group: installed it would
downgrade the app's dependencies.

## CI

GitHub Actions, for public repos. One file per job; the file name, workflow
`name:`, and PR check name match and stay fixed across projects:

| File          | Runs on  | Does                                                        |
| ------------- | -------- | ----------------------------------------------------------- |
| `lint.yml`    | push, PR | `task lint`, `task type`, `task sec`. Linux only            |
| `test.yml`    | push, PR | `task test`. A library: Python versions × Linux and Windows |
| `publish.yml` | tag `v*` | `uv build`, then PyPI (library only)                        |
| `image.yml`   | tag `v*` | Docker image to ghcr.io (app only: `docker` skill)          |

`lint` and `test` are required checks on `master` (locally, `task check` runs
all of them, tests included). Triggers: `push` to `master` and `dev`,
`pull_request` to `master`. Pin third-party actions to a major tag (`@v7`), or
a full tag when no major exists (`setup-uv`). Keep `permissions: contents: read`
at the top and widen only on the job that needs it. Private repos get none of
this unless asked.

`.github/workflows/lint.yml`:

```yaml
name: lint
on:
  push:
    branches: [master, dev]
  pull_request:
    branches: [master]
permissions:
  contents: read
jobs:
  lint:
    runs-on: ubuntu-latest
    timeout-minutes: 10
    steps:
      - uses: actions/checkout@v7
      - uses: astral-sh/setup-uv@v10.4.2
      - run: uv sync --locked
      - name: Format and lint
        run: uv run task lint
      - name: Types
        run: uv run task type
      - name: Boundaries, dead code, complexity
        run: uv run task rot
      - name: Security
        run: uv run task sec
```

`.github/workflows/test.yml` (for an app, drop the matrix and keep
`ubuntu-latest`):

```yaml
name: test
on:
  push:
    branches: [master, dev]
  pull_request:
    branches: [master]
permissions:
  contents: read
jobs:
  test:
    strategy:
      fail-fast: false
      matrix:
        os: [ubuntu-latest, windows-latest]
        python: ["3.12", "3.13", "3.14", "3.15"]   # `requires-python` up to the newest stable
    runs-on: ${{ matrix.os }}
    timeout-minutes: 15
    steps:
      - uses: actions/checkout@v7
      - uses: astral-sh/setup-uv@v10.4.2
      - run: uv sync --locked --python ${{ matrix.python }}
      - run: uv run task test
```

`.github/workflows/publish.yml`: trusted publishing, no stored token. Register
the project once at pypi.org (Publishing → GitHub, workflow `publish.yml`,
environment `pypi`).

```yaml
name: publish
on:
  push:
    tags: ["v*"]
permissions:
  contents: read
jobs:
  publish:
    runs-on: ubuntu-latest
    environment: pypi
    permissions:
      id-token: write          # trusted publishing
    steps:
      - uses: actions/checkout@v7
      - uses: astral-sh/setup-uv@v10.4.2
      - run: uv build
      - uses: pypa/gh-action-pypi-publish@release/v1
```

The tag must match `version` in `pyproject.toml` (`vX.Y.Z`): bump, commit, then
tag.

## Library

- Keep the public API small and explicit: `__init__.py` exports are the
  contract; everything else is private (`_module`).
- Versions and tags: `rules/preferences.md` (from `0.0.1`, tag `vX.Y.Z`).
- Public repo: CI above, with the test matrix and `publish.yml` on tags.
- Ship `py.typed`, a README showing the first use, and a changelog entry per
  release.
- README badges and signing: `release` skill.

## API

- Validate at the edge: request and response models at the route; nothing
  unvalidated passes past it.
- Keep logic out of routes: route → service → storage. Routes parse, call, and
  respond.
- Hold settings in one `Settings` class, read once; never read `os.environ`
  around the code.
- Use explicit transactions; apply schema changes through Alembic migrations,
  never by hand.
- Server owns authorization; enforce it in the service, not only in the route.
