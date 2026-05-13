# Historical Agents, Commands, Hooks, and Style Compare

Date: 2026-05-12

This snapshot is preserved for provenance. The live `.codex` runtime now uses
Codex-native names, bridges, and workflow skills.

## Current Summary

- Active agents and commands are normalized in the live surface.
- Workflow routing now uses `sp-*` skills plus the current bridge docs.
- Reference-only hook and style material remains available for adaptation but is
  not active runtime behavior.

## Current Guidance

- Use `ecosystem-dev` for the active ecosystem engineering agent.
- Use `sp-brainstorming`, `sp-writing-plans`, and `sp-executing-plans` for the
  main workflow chain.
- Use `codex-md-improve` for live `.codex` docs and registry drift.
- Keep high-side-effect command wrappers and historical hook systems as
  reference until they are explicitly translated.
