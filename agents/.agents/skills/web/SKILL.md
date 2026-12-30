---
name: web
description: How I build web UI - what to reach for (Jinja2, plain JavaScript, Preact, React, Alpine, HTMX), components, shadcn style, Tailwind, and the states every screen needs. Use for any page, component, form or frontend work.
---

Existing project stack wins.

## What to reach for, in this order

1. **Jinja2, rendered on the server.** Default for every page.
2. **Plain JavaScript**, small and direct, for light interaction (a toggle, a
   fetch, a filter). No library for what ten lines do.
3. **Preact, built by Vite** (`Vite+` in a new project, not another bundler),
   mounted on the page for a real interface (state, many interactions, live
   data). Keep the rest of the page server-rendered.
4. **React** only when Preact truly cannot do it (a library that needs it), not
   by default.
5. **Alpine or HTMX** where one clearly fits; **Datastar** rarely; do not reach
   for them by default.

No full SPA without a real need.

## Components

- Organized and reusable: markup written twice becomes a component.
- Jinja: one macro or include per component, in `components/`; pages compose
  them.
- Preact: one component per file, typed props, no logic in markup.
- Each component owns its states and variants; pages do not restyle it from
  outside.

## Style

- shadcn is the style: use its library where it runs (Preact), and follow it as
  reference elsewhere.
- Jinja: Basecoat UI (shadcn's look without React).
- Tailwind CSS. Keep design tokens (color, radius, spacing) in one place, light
  and dark.
- Patterns: <https://component.gallery/components/>.
  `basicmachines-co/basic-components`: reference only, unmaintained, never a
  dependency.

## Design system, written down

A project with UI records its design as files before the first screen and
follows them after. Use shadcn's theming as reference for names and scale.

- `DESIGN.md` at the root: what the product should feel like, type scale,
  spacing rules, each component with its variants and states, do and don't.
- `design/tokens.json`: token values in the W3C design tokens format. Generate
  or copy CSS variables from it; never invent them inside a component.

```json
{
  "color": {
    "background": { "$type": "color", "$value": "oklch(1 0 0)" },
    "foreground": { "$type": "color", "$value": "oklch(0.145 0 0)" },
    "primary": { "$type": "color", "$value": "oklch(0.205 0 0)" },
    "muted": { "$type": "color", "$value": "oklch(0.97 0 0)" },
    "border": { "$type": "color", "$value": "oklch(0.922 0 0)" },
    "destructive": { "$type": "color", "$value": "oklch(0.577 0.245 27.325)" }
  },
  "radius": { "md": { "$type": "dimension", "$value": "0.5rem" } },
  "space": { "unit": { "$type": "dimension", "$value": "0.25rem" } }
}
```

- Colors by role (`background`, `foreground`, `primary`, `muted`, `border`,
  `destructive`, each with its `-foreground`), light and dark. No raw hex in
  markup.
- Spacing on the 4 px scale using Tailwind steps: 1, 2, 3, 4, 6, 8, 12, 16.
  Padding inside a component, gap between siblings, margin almost never.
- One base radius, others derived from it. Few type sizes, each with its line
  height.
- Need a new value → add the token first, then use it.

## Every screen

- Design four states together: loading, empty, error (with a retry path),
  success.
- Forms: label every field, show errors next to the field, disable submit while
  sending, keep input intact on a failed submit.
- Accessibility: semantic elements (`button`, `nav`, `label`), full keyboard
  reach and operation, visible focus, readable contrast, `alt` on images.
- Server owns validation and authorization; the client only assists.
