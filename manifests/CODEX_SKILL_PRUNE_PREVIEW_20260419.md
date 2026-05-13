# Historical Skill Prune Preview

Date: 2026-05-12

This file records an earlier duplicate-pruning pass. The live `.codex` skill
surface has since been normalized into Codex-native names and the `sp-*`
workflow chain.

## Current Takeaway

- Body-identical duplicate families should remain collapsed to one live copy.
- Reference-only skill bodies should stay out of the active runtime surface.
- Skill-level naming should match the current bridge docs and registry entries.

## What Matters Now

- `codex-md-improve` and `claude-md-improver` split markdown improvement duties.
- `sp-*` handles the brainstorm / plan / execute / review / debug / TDD chain.
- Current active skills should be checked against the live registry, not this
  historical preview.
