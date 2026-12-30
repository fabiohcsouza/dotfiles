---
name: library-docs
description: My standard for a library's documentation site - Zensical with the zensical-folio theme, the required pages and their names, navbar, menu groups, home page with icon buttons. Use when creating, restructuring or reviewing the docs site of a library or app.
---

# Library docs site

Source of truth: `docs/standard-pages.md` in zensical-folio
(`~/projects/zensical-folio`, or
<https://fabiohcsouza.github.io/zensical-folio/standard-pages/>). Read it first.
Each page has a model under Examples on the same site.

## Steps

1. Run `uv add --dev zensical-folio`, pinned to the latest on PyPI, and set
   `theme.name = "folio"`. Omit `features` and `markdown_extensions`: setting
   either replaces the defaults.
2. Use the standard page names. Link `changelog.md` to `../CHANGELOG.md`. Ask
   before renaming any published page (it changes the URL).
3. Menu groups: Home, Get started, Guides, Components, Reference, Project.
4. Navbar: `github` and `pypi` as icons; links Docs, Components (if any), API,
   About (always last).
5. Home (`template: home.html`): buttons Get started (`lucide/rocket`), API
   (`lucide/code`), GitHub (`fontawesome/brands/github`). Show the library
   working via `terminal` (typed commands), `code: true` (first code block,
   typed) or `pictures` (slideshow). Never copy theme templates for something a
   key already handles. Keep pictures in `docs/assets/images/` (or root
   `assets/images/` when the build gathers them) and build scripts in
   `scripts/`; `docs/` holds pages only.
6. Add no borders around content, make no third-party requests, serve Mermaid
   from your own copy, and use generic examples.
7. Run `uv run zensical build --strict` with zero warnings and inspect on
   desktop and phone.

If the theme is missing something, ask the session that owns zensical-folio or
open an issue there. Do not patch it in the project.

Publishing the site requires the owner's go-ahead.
