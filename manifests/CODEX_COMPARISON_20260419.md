# Historical Codex Comparison

Date: 2026-05-12

This comparison is a preserved snapshot of an earlier `.codex` audit. The live
runtime has since been simplified and renamed.

## Current Reading

The useful current split is:

- active runtime state: config, hooks, history, sessions, logs
- active capability surface: skills, agents, commands, plugins, docs
- reference-only material: archives, the historical integration tree,
  superpowers-reference,
  vendor_imports, `.tmp`

## Current Guidance

- Treat `.codex` as the live Codex surface.
- Keep historical Qwen import details only in provenance docs.
- Use `codex-md-improve` for live `.codex` doc drift.
- Use `claude-md-improver` only for `CLAUDE.md` maintenance.

## Notes Worth Keeping

- Archive and cache trees are still the biggest cleanup targets.
- Generated inventory files should remain out of active skill bodies.
- Runtime logs and session state should be preserved unless explicitly reset.
