# Codex Skill Import Changelog

Date: 2026-05-12

This note records the upstream-to-Codex promotion work carried out across the
live `.codex` runtime surface. The goal was to preserve the stronger behavior
from `my-supremepowers` while keeping the active Codex surface clean,
discoverable, and registry-aligned.

## Summary of what changed

### 1. Channel access and configuration skills were promoted

The upstream channel-management logic was adapted into live Codex skills:

- `discord-access`
- `discord-configure`
- `imessage-access`
- `imessage-configure`
- `telegram-access`
- `telegram-configure`

These skills now include:

- explicit allowlist and pairing flows
- prompt-injection guardrails for untrusted channel content
- config file handling for local `.env` and `access.json` state
- status/reporting guidance for the user
- conservative lock-down recommendations after pairing

### 2. Git AI / Cursor integration skills were deepened

The following skills were expanded from short integration summaries into
practical operating guides:

- `cursor-integration`
- `git-ai-assistant`
- `git-ai-cursor-integration`

They now emphasize:

- stable-capability translation across hosts
- attribution and checkpoint review
- hook validation and conservative trigger selection
- troubleshooting of stale paths and incomplete tracking

### 3. The math solver was upgraded

`math-olympiad-solver` was rewritten to preserve the richer adversarial
workflow from the upstream math skill. The live version now includes:

- interpretation checking
- multi-angle exploration
- clean proof presentation
- adversarial verification
- honest abstention when confidence is low

### 4. A deeper skill-authoring workflow was added

`skill-creator-advanced` was added as a more operational companion to the
basic skill authoring surface.

It adds:

- intent capture
- draft/eval/refine loops
- baseline comparisons
- durable artifacts (`evals.json`, `timing.json`, `grading.json`,
  `benchmark.json`)
- changelog discipline
- an explicit quality checklist

### 5. Registry alignment was kept current

`/Users/steven/.codex/AGENTS.md` was updated to include the new live skills so
the runtime registry matches the files on disk.

### 6. Utility skills were expanded

The remaining utility skills were also deepened to match the same operational
quality bar:

- `skill-installer`
- `playground`
- `self-assistance`
- `md-improve`

These versions now include:

- clearer purpose statements
- stronger guardrails
- more explicit output shapes
- practical quality checks
- better descriptions of what not to do

## Practical impact

The live Codex surface now has:

- stronger channel-policy management
- richer Git AI provenance guidance
- better Cursor/Codex translation guidance
- a more rigorous competition-math workflow
- a more complete skill-authoring process
- a cleaner utility layer for install, interactive demos, and context shaping
- a renamed CLAUDE.md audit skill with a cleaner live identifier
- tighter coverage focused on CLAUDE.md files and local variants

### 7. `codex-md-improve` scope was widened

`codex-md-improve` was expanded again to cover the broader Codex runtime surface:

- root `CLAUDE.md`
- local `CLAUDE.md` variants
- nested/package `CLAUDE.md` files
- related repo instructions
- adjacent project-memory docs that affect the same workflow

This keeps the skill useful in repos where memory is split across several
layers instead of living in one file.

### 8. CLAUDE.md-specific skill restored

`claude-md-improver` was recreated as the narrower companion skill for
`CLAUDE.md` maintenance only.

It preserves the original report-first editing pattern while keeping the
broader Codex runtime improver separate in `codex-md-improve`.

## Notes for future updates

- Keep descriptions trigger-focused so the skills load when they should.
- Keep the active registry synchronized with the actual skill directories.
- Prefer upstream copy/adapt work over copying runtime state.
- Add future changelog entries here rather than burying them in chat history.
