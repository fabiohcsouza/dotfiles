---
name: release
description: My standard for a published package - README badges (version, downloads, CI, license, where it is published), Windows code signing with SignPath Foundation and its "Code signing policy" section. Use when publishing or releasing a package or app (PyPI, GitHub release, winget, AUR), writing its README, or signing an installer.
---

# Published packages

Applies to a public project that ships something: library, CLI, desktop app.
Versions, tags and notes: `rules/preferences.md`. PyPI workflow: `python` skill.

## README badges

Required: a published package's README without a badge that applies is
incomplete. Check them at every release and README change.

Under the title, in this order. Only for what the project really has: a badge
that shows "not found" is worse than none. `OWNER/REPO`, `PKG` and the winget id
change.

```markdown
[![lint](https://img.shields.io/github/actions/workflow/status/OWNER/REPO/lint.yml?branch=master&label=lint)](https://github.com/OWNER/REPO/actions/workflows/lint.yml)
[![test](https://img.shields.io/github/actions/workflow/status/OWNER/REPO/test.yml?branch=master&label=test)](https://github.com/OWNER/REPO/actions/workflows/test.yml)
[![release](https://img.shields.io/github/v/release/OWNER/REPO)](https://github.com/OWNER/REPO/releases/latest)
[![PyPI](https://img.shields.io/pypi/v/PKG)](https://pypi.org/project/PKG/)
[![Python](https://img.shields.io/pypi/pyversions/PKG)](https://pypi.org/project/PKG/)
[![PyPI downloads](https://img.shields.io/pypi/dm/PKG)](https://pypistats.org/packages/PKG)
[![GitHub downloads](https://img.shields.io/github/downloads/OWNER/REPO/total)](https://github.com/OWNER/REPO/releases)
[![winget](https://img.shields.io/winget/v/Publisher.App)](https://github.com/microsoft/winget-pkgs/tree/master/manifests/p/Publisher/App)
[![AUR](https://img.shields.io/aur/version/PKG)](https://aur.archlinux.org/packages/PKG)
[![license](https://img.shields.io/github/license/OWNER/REPO)](LICENSE)
```

| Published on    | Badges                                   |
| --------------- | ---------------------------------------- |
| any             | lint, test, release, license             |
| PyPI            | PyPI, Python, PyPI downloads             |
| GitHub release  | GitHub downloads (when it has files)     |
| winget, AUR     | one each, after the package is accepted  |
| ghcr.io         | none: GitHub gives no download count     |

The Python badge reads the `Programming Language :: Python :: 3.x` classifiers
of `pyproject.toml`; without them it shows "missing".

Below the badges, an **Install** section with one command per channel.

License: the default in `rules/preferences.md`.

## AUR: the release updates the PKGBUILD

A project with `packaging/aur/PKGBUILD` keeps version and `sha256sums` pinned:
never `releases/latest`, never `SKIP`. CI updates them, not a person.

- `packaging/aur/update.sh VERSION TARBALL` (`icmpx` is the model): sets
  `pkgver`, resets `pkgrel` to 1, rewrites `sha256sums`. Sources that are not
  release assets are read from tag `vVERSION` with `git show`.
- Last step of the release job: check out `dev` (`path: dev`, `fetch-depth: 0`),
  run the script, commit as `github-actions[bot]`, `pull --rebase`, push.
- Pre-release tags (with `-`) are skipped: not a valid `pkgver`.
- Needs `dev` to accept the bot's push; the README installs the PKGBUILD from
  `dev`.

## Windows signing: SignPath Foundation

Free certificate for open source. Apply at <https://signpath.org/apply>: a form
with personal data, so **I** send it, never an agent. Current rules:
<https://signpath.org/terms>.

Before applying, the project needs:

- OSI license, no commercial dual license, no proprietary parts.
- A release already published in the form to be signed, described on its page.
- Maintained. No hacking tools (scanning for vulnerabilities counts).
- Multi-factor login on GitHub and SignPath for everyone.
- Installer: says what it changes on the system and can be uninstalled.
- The section below on the README (also linked from the release page).

The publisher shown by Windows is "SignPath Foundation". Every release is
approved by hand on SignPath.

### README section

The heading and the first sentence are fixed by SignPath. The privacy sentence
goes only if it is true; otherwise link a privacy policy.

```markdown
## Code signing policy

Free code signing provided by [SignPath.io](https://about.signpath.io/),
certificate by [SignPath Foundation](https://signpath.org/).

- Committers and reviewers: [@OWNER](https://github.com/OWNER)
- Approvers: [@OWNER](https://github.com/OWNER)
- Privacy: this program will not transfer any information to other networked
  systems unless specifically requested by the user or the person installing or
  operating it.
```

### In `build.yml`

After approval. Signing sits between the build and the GitHub release, on a
GitHub-hosted runner. Install the SignPath GitHub App on the repository.

```yaml
    permissions:
      actions: read
      contents: write          # when this job also creates the release
    timeout-minutes: 90          # waits for my approval
    steps:
      # ... build the .msi into dist/
      - id: unsigned
        uses: actions/upload-artifact@v7
        with:
          name: unsigned
          path: dist/*.msi
      - uses: SignPath/github-action-submit-signing-request@v3
        with:
          api-token: ${{ secrets.SIGNPATH_API_TOKEN }}
          organization-id: ${{ vars.SIGNPATH_ORGANIZATION_ID }}
          project-slug: PKG
          signing-policy-slug: release-signing
          github-artifact-id: ${{ steps.unsigned.outputs.artifact-id }}
          wait-for-completion-timeout-in-seconds: 3600
          output-artifact-directory: signed
```

Release the files of `signed/`, never `dist/`. `SHA256SUMS` and the winget
manifest hash come from the signed file.

File metadata (product name and version) must be set in the build and equal in
every binary: SignPath refuses the file otherwise.
