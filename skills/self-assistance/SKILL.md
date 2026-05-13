---
name: self-assistance
description: This skill should be used when the user asks to "organize complex information", "create a template", "preserve context", "structure documentation", or "manage a multi-step task".
version: 0.1.0
---

# Self-Assistance

Use this skill to keep complex work organized, structured, and easier to continue.

## Purpose

Make the current task easier to carry forward by preserving context, shaping the information, and keeping the structure readable.

## How to Work

1. Break the task into clear parts.
2. Capture the important details in a durable format.
3. Keep references, templates, and notes easy to reuse.
4. Prefer concise structure over broad abstraction.

## What This Skill Is For

Use this skill when the work is becoming hard to hold in working memory:

- many moving parts
- several files or decisions
- a long set of notes
- a request that needs a template or tracker
- context that should survive the current turn

The point is to turn noise into something the user can act on later.

## Common Uses

- Turn messy input into a clean outline.
- Create reusable templates or trackers.
- Preserve context for a later step.
- Structure a long task so it stays manageable.

## Output Patterns

Depending on the task, produce one of these shapes:

### Outline

Use when the user needs structure more than prose.

### Checklist

Use when the work has execution steps or a clear sequence.

### Table

Use when the user needs comparisons, inventories, or decision support.

### Briefing note

Use when the goal is to preserve context for a later continuation.

### Template

Use when the user will reuse the same structure repeatedly.

## Structure Rules

- Preserve the original meaning.
- Keep the hierarchy obvious.
- Put the most actionable information near the top.
- Separate facts, assumptions, and recommendations when that matters.
- Prefer one clean artifact over multiple half-finished notes.

## Common Failure Modes

- Over-abstracting the task until the details disappear.
- Writing a summary that is too vague to use later.
- Turning a task document into a second task instead of a support tool.
- Dropping the user's exact terms when those terms matter.

## Guardrails

- Do not over-abstract.
- Do not lose the original meaning while organizing.
- Do not replace the actual task with only documentation.
- Do not invent structure that makes the task harder to resume.
- Do not hide open questions; mark them clearly.

## Good Outcome

The best result is a compact artifact that makes the next step obvious.
