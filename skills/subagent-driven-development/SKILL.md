---
name: subagent-driven-development
description: This skill should be used when the user wants to execute a plan with independent tasks, dispatch subagents for implementation, or review work in a same-session multi-step workflow.
version: 0.1.0
---

# Subagent-Driven Development

Use this skill when implementation work should be divided across focused subagents in the current session.

## Purpose

Improve quality and speed by giving each independent task a dedicated subagent and then reviewing the result before moving on.

## When To Use

- A written plan already exists.
- The tasks are mostly independent.
- The work should stay in the current session.
- The implementation benefits from staged review.

## Workflow

1. Read the plan and extract each task.
2. Assign a focused subagent to one task.
3. Let the subagent implement and self-check.
4. Review the result for spec alignment.
5. Review the result for code quality.
6. Mark the task complete only after both checks pass.

## Good Practices

- Keep each task scope narrow.
- Give the subagent the full task text and necessary context.
- Re-review after fixes instead of accepting partial compliance.
- Move to the next task only when the current one is settled.

## Guardrails

- Do not dispatch overlapping implementation tasks to multiple subagents.
- Do not skip review stages.
- Do not make the subagent read the full plan if a curated task extract is enough.

