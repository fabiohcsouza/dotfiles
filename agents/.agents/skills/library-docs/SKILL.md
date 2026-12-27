---
name: library-docs
description: My standard for a library's documentation site - Zensical with the zensical-folio theme, the required pages and their names, navbar, menu groups, home page with icon buttons. Use when creating, restructuring or reviewing the docs site of a library or app.
---

# Library docs site

Source of truth: `docs/standard-pages.md` of zensical-folio
(`~/projects/zensical-folio`, or
<https://fabiohcsouza.github.io/zensical-folio/standard-pages/>). Read it first. Each
page has a model in the same site under Examples.

## Steps

1. `uv add --dev zensical-folio`, pinned to the latest on PyPI. `theme.name = "folio"`.
   Leave `features` and `markdown_extensions` out: setting one replaces its defaults.
2. Pages and names from the standard. `changelog.md` is a link to `../CHANGELOG.md`.
   Renaming a published page changes its address: ask first.
3. Menu groups: Home, Get started, Guides, Components, Reference, Project.
4. Navbar: `github` and `pypi` as icons; links Docs, Components (if any), API, About.
   About is always last.
5. Home (`template: home.html`): buttons Get started (`lucide/rocket`), API
   (`lucide/code`), GitHub (`fontawesome/brands/github`). Show the library working:
   `terminal` (commands, typed), `code: true` (first code block, typed) or `pictures`
   (slideshow). Never copy the theme's templates for something a key already does.
   Pictures live in `docs/assets/images/` (or the root `assets/images/` when the
   build gathers them), build scripts in `scripts/`; `docs/` holds pages only.
6. No borders added around content, no third-party requests, Mermaid from your own copy,
   generic examples.
7. `uv run zensical build --strict` with no warnings; look at it on desktop and phone.

Missing something in the theme → ask the session that owns zensical-folio, or open an
issue there. Do not patch it in the project.

Publishing the site needs the owner's order.
