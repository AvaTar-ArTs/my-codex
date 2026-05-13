---
name: workflow-bootstrap
description: This skill should be used when the user asks to "start creative work", "begin a multi-step implementation", "map how skills and agents are organized", or needs a reminder to brainstorm before coding and plan before implementation.
---

# Workflow Bootstrap

## Purpose

Define the mandatory workflow sequence for multi-step work and keep the active Codex runtime aligned with the repository's source-of-truth rules.

## Where Things Live

Use the active Codex surface first, and use the canonical reference trees for governance and cross-host translation:

| Type | Path | Scope |
|------|------|--------|
| Active Codex skills | `~/.codex/skills/<name>/SKILL.md` | Use directly in this runtime |
| Active Codex agents | `~/.codex/agents/` | Available to Codex sessions |
| Canonical reference repo | `/Users/steven/my-supremepowers` | Source of governance, capability maps, and shared patterns |
| Studio/reference bridge | `/Users/steven/diGiTaLdiVe/my-super-claude-code-setup` | Compact command and routing patterns |

## Mandatory Workflows

### Before creative work

When starting features, components, or behavior changes:

1. Use the `sp-brainstorming` skill to explore intent, requirements, and design.
2. Document the design in a plan or design note.
3. Only then move to implementation.

### Before multi-step implementation

When the task has more than one moving part:

1. Use the `sp-writing-plans` skill to produce a bite-sized implementation plan.
2. Save the plan in a durable docs/plans location.
3. Optionally use `sp-using-git-worktrees` for isolated execution.
4. Use `sp-executing-plans` or `subagent-driven-development` to run the plan with checkpoints.

### After a major project step

After a meaningful chunk of work:

- Use `sp-requesting-code-review` or `sp-receiving-code-review`.
- Use `sp-test-driven-development` during implementation.
- Use `sp-verification-before-completion` before claiming success.

## Skill Chain

Use the following chain as the default operating sequence:

- `sp-brainstorming` -> design doc -> `sp-writing-plans` -> plan doc -> `sp-executing-plans` or `subagent-driven-development` -> `finishing-a-development-branch`
- `sp-requesting-code-review` / `sp-receiving-code-review` when a chunk is done
- `sp-test-driven-development` during implementation
- `sp-using-git-worktrees` when starting isolated branch work
- `sp-systematic-debugging` before any fix
- `sp-verification-before-completion` before any completion claim
- `dispatching-parallel-agents` when two or more independent problems can run in parallel

## When A Skill Applies

If a task matches a skill description, use that skill instead of inventing a custom workflow. Do not skip the mandatory sequence for creative or multi-step work.

## Cross-Ecosystem Use

Treat `my-supremepowers` as the canonical authority for shared governance and capability mapping. Treat the bridge notes in `.codex/ecosystem-bridge.md` as the reminder layer for what to reuse and what to avoid importing.
