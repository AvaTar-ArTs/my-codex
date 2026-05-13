# Historical Skills, Rules, Scripts, and Docs Compare

Date: 2026-05-12

This is a preserved integration snapshot. The live `.codex` surface now uses
Codex-native names and the `sp-*` workflow chain.

## Current Summary

- Keep active runtime behavior in `.codex/skills`, `.codex/agents`,
  `.codex/commands`, `.codex/hooks`, `.codex/plugins`, and `.codex/docs`.
- Keep source/provenance trees as reference only.
- Keep session transcripts, credentials, and generated export data out of active
  capability surfaces.

## Current Guidance

- Use `claude-md-improver` for Claude memory docs.
- Use `codex-md-improve` for live `.codex` guidance.
- Use `sp-brainstorming` → `sp-writing-plans` → `sp-executing-plans` for the
  standard workflow entry chain.
- Preserve the upstream `superpowers` and reference documents as historical
  context only.
