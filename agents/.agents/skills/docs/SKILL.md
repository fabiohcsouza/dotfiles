---
name: docs
description: Update documentation from verified code and configuration, never from assumptions.
argument-hint: [doc or area]
---

Update documentation for: $ARGUMENTS

- Read the code and configuration the docs describe; document what is true now.
- Never invent commands, flags, paths or outputs. Run a command before
  documenting it.
- Keep one source of truth per subject and cross-reference the rest.
- Mark unknowns as `TBD` instead of guessing.
