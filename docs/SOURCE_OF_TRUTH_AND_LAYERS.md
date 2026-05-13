# Source of Truth and Layers

Date: 2026-05-12

## Purpose

Define where to author, where to adapt, where to package, and where to archive inside the local Codex ecosystem.

This is the control-plane rulebook for the live `.codex` runtime and the upstream source trees that feed it.

## Core Principle

Author behavior once, adapt it deliberately, and keep one live runtime surface per job.

Do not let reference trees, caches, archives, or older host layouts compete with the live Codex runtime.

## Layer Model

### 1) Live Codex Runtime

The active Codex surface lives under:

- `~/.codex/skills/`
- `~/.codex/agents/`
- `~/.codex/commands/`
- `~/.codex/hooks/`
- `~/.codex/scripts/`
- `~/.codex/docs/`
- `~/.codex/rules/`
- `~/.codex/plugins/`

This is the surface future Codex sessions should read first when they need to act now.

### 2) Upstream Source Tree

The main upstream source for shared behavior, workflow logic, and naming patterns is:

- `/Users/steven/my-supremepowers`

Treat this tree as the place to inspect when you want the richer version of a capability, rule, or workflow before translating it into live Codex.

### 3) Adjacent Ecosystems

These trees are useful sources of patterns, but they are not the live Codex runtime:

- `/Users/steven/.claude`
- `/Users/steven/.cursor`
- `/Users/steven/.gemini`
- `/Users/steven/.qwen`

Use them for comparison, adaptation, and naming ideas. Do not import caches, credentials, debug dumps, or session exports into live Codex.

### 4) Reference, Archive, And Generated Layers

These are comparison or evidence layers:

- `~/.codex/archives/`
- `~/.codex/manifests/`
- `~/.codex/vendor_imports/`
- `~/.codex/tmp/`
- `~/.codex/.tmp/`
- generated inventories, reports, changelogs, and exports

Keep them available for audit and provenance, but do not treat them as the live behavior source.

## Authority Map

Use this edit order when behavior might drift:

1. live Codex surface
2. upstream source tree
3. adjacent ecosystems
4. reference / archive / generated layers

If a behavior change starts upstream, translate it into Codex deliberately instead of mirroring files blindly.

## Workflow Authority

The main workflow chain should remain explicit in live skills:

1. `sp-brainstorming`
2. `sp-writing-plans`
3. `sp-test-driven-development`
4. `sp-executing-plans` or `subagent-driven-development`
5. `sp-requesting-code-review`
6. `sp-receiving-code-review`
7. `sp-verification-before-completion`
8. `finishing-a-development-branch`

Guardrails that should stay easy to find:

- `using-superpowers`
- `workflow-bootstrap`
- `sp-systematic-debugging`
- `codex-md-improve`
- `claude-md-improver`

## Loader Rule

Hooks, plugins, commands, and helper scripts should point to the live Codex surface whenever practical.

Examples:

- `hooks/session-start.sh` should load `skills/using-superpowers/SKILL.md`
- command wrappers should invoke the live `sp-*` or utility skills
- bridge docs should link to live `.codex` chapters, not only upstream source trees

## Translate, Don’t Copy

When an upstream file is useful:

1. identify the stable behavior or workflow,
2. separate that from host-specific names and paths,
3. adapt the behavior into live `.codex`,
4. leave the upstream source intact,
5. record the bridge if the translation matters.

## Why This Model

- Prevents drift between live runtime and reference material.
- Keeps one auditable source for active behavior.
- Makes the upstream tree a source of improvements instead of a rival runtime.
- Preserves the distinction between a working system and its history.

