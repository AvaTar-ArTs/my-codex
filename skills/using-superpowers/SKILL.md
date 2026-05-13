---
name: using-superpowers
description: This skill should be used when the user asks to "check what skills apply", "set the workflow", "start a task correctly", "use Codex skills", or needs a reminder to pick the right skill before acting.
version: 0.1.0
---

# Using Superpowers

Use this skill to keep Codex disciplined about choosing the right workflow before acting.

## Purpose

Make skill selection and workflow selection deliberate. If a specialized skill fits the task, use that skill first. If the work is broad, choose the process skill that best shapes the approach before doing implementation.

## Operating Rules

1. Check for an applicable skill before taking action.
2. Prefer process skills when the main decision is how to work.
3. Prefer implementation skills when the main decision is what to build.
4. Honor user instructions and repo-specific guidance first.
5. Use the smallest skill that fully covers the task.

## Interaction Rhythm

- User request arrives.
- Check which skill best matches the request.
- Use that skill before responding or editing.
- Follow the skill's process exactly.
- Verify the result before claiming completion.

## When This Skill Is Useful

- Starting an unfamiliar task.
- Choosing between planning, debugging, implementation, or review.
- Deciding whether a broader ecosystem skill should run first.
- Reminding the assistant to avoid acting before checking the right workflow.

## Guardrails

- Do not use this skill to justify overloading the session with unrelated skills.
- Do not ignore more specific skill guidance.
- Do not treat workflow selection as optional when a better skill exists.

