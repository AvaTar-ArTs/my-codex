# Codex Runtime

This directory is the live Codex runtime surface for Steven's local AI
ecosystem. It contains the active skills, agents, commands, hooks, scripts,
plugins, docs, and registry files that Codex sessions should use directly.

## What Lives Here

- `skills/` - active Codex skills
- `agents/` - active Codex agent definitions
- `commands/` - active slash command wrappers
- `hooks/` - active hook scripts and wrappers
- `plugins/` - installed plugin surfaces
- `scripts/` - helper scripts for Codex workflows
- `docs/` - durable Codex notes and changelogs
- `archives/` and `*-reference/` trees - reference-only material

## Current Skill Split

- `claude-md-improver` - Claude-specific `CLAUDE.md` maintenance
- `codex-md-improve` - broader Codex runtime guidance maintenance

## Operating Rules

- Treat this directory as the active Codex control plane.
- Keep reference-only imports isolated unless they are explicitly promoted.
- Do not assume `.claude/` and `.codex/` share the same registry or naming
  scheme.
- Prefer the live skill, agent, and command surfaces over archive copies.

## Home-Level Context

For the broader home directory layout:

- `~/CLAUDE.md` explains the home-level ecosystem split.
- `~/.claude/` is Claude-specific runtime and memory.
- `~/.codex/` is Codex-specific runtime and memory.

## Notes

The archived Qwen/Qodo material remains available for reference and
translation, but it should not be treated as active runtime configuration
unless explicitly promoted.

For the long-form guide set, start here:
[`Guides/README.md`](/Users/steven/.codex/Guides/README.md)
