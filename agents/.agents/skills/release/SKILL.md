---
name: release
description: My standard for a published package - README badges (version, downloads, CI, license, where it is published), Windows code signing with SignPath Foundation and its "Code signing policy" section. Use when publishing or releasing a package or app (PyPI, GitHub release, winget, AUR), writing its README, or signing an installer.
---

# Published packages

Applies to public projects that ship a library, CLI or desktop app. Versions,
tags and release notes: `rules/preferences.md`. PyPI workflow: `python` skill.

## README badges

Required: a published package's README is incomplete without every badge that
applies. Check them on every release and README edit.

Place them under the title in this order, keeping only badges the project
actually backs (a "not found" badge is worse than none). Replace `OWNER/REPO`,
`PKG` and the winget id:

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

| Published on   | Badges                                  |
| -------------- | --------------------------------------- |
| any            | lint, test, release, license            |
| PyPI           | PyPI, Python, PyPI downloads            |
| GitHub release | GitHub downloads (when it has files)    |
| winget, AUR    | one each, after the package is accepted |
| ghcr.io        | none: GitHub gives no download count    |

The Python badge reads `Programming Language :: Python :: 3.x` classifiers from
`pyproject.toml`; without them it shows "missing".

Add an **Install** section right below the badges with one command per channel.

License: default from `rules/preferences.md`.

## AUR: the release updates the PKGBUILD

Projects with `packaging/aur/PKGBUILD` keep version and `sha256sums` pinned:
never `releases/latest`, never `SKIP`. CI updates them, not a person.

- `packaging/aur/update.sh VERSION TARBALL` (`icmpx` is the model): sets
  `pkgver`, resets `pkgrel` to 1, and rewrites `sha256sums`. Sources that are
  not release assets are read from tag `vVERSION` with `git show`.
- Last step of the release job: check out `dev` (`path: dev`, `fetch-depth: 0`),
  run the script, commit as `github-actions[bot]`, `pull --rebase`, and push.
- Skip pre-release tags (containing `-`): not a valid `pkgver`.
- Requires `dev` to accept the bot's push; the README installs the PKGBUILD from
  `dev`.

## Windows signing: SignPath Foundation

Free certificate for open source. Apply at <https://signpath.org/apply> (the
form holds personal data, so **I** submit it, never an agent). Current rules:
<https://signpath.org/terms>.

Prerequisites before applying:

- OSI license, no commercial dual license, no proprietary parts.
- An existing release in the format to be signed, described on its page.
- Maintained project; no hacking tools (vulnerability scanners count).
- MFA enabled on GitHub and SignPath for everyone.
- Installer explains what it changes on the system and can be uninstalled.
- The section below in the README (also linked from the release page).

Windows shows the publisher as "SignPath Foundation". Every release is approved
manually in SignPath.

### README section

SignPath fixes the heading and first sentence. Include the privacy line only if
true; otherwise link a privacy policy.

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

After approval, signing runs between the build and the GitHub release on a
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

Release files from `signed/`, never `dist/`. Compute `SHA256SUMS` and the winget
manifest hash from the signed file.

Set product name and version metadata identically in every binary during the
build; SignPath rejects mismatches.
