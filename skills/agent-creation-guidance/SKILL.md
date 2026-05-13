---
name: agent-creation-guidance
description: This skill should be used when the user asks to "create an agent", "write a subagent", "design agent frontmatter", "define agent triggers", or "set up autonomous agent behavior".
version: 0.1.0
---

# Agent Creation Guidance

Use this skill to design Codex agents that are discoverable, constrained, and useful.

## Purpose

Help create agents with clear triggers, clear responsibilities, and clear outputs. Keep the agent narrow enough to be reliable and specific enough to be chosen by metadata.

## Agent Design Flow

1. Define the job the agent should do.
2. Decide when it should trigger.
3. Write precise frontmatter metadata.
4. Write the system prompt as a process, not a vague persona.
5. Define the expected output and edge cases.

## Frontmatter Guidance

- Use a concise `name`.
- Write a trigger-rich `description`.
- Keep `model` and `tools` appropriate to the scope.
- Include examples when they improve discoverability.

## Prompt Guidance

- State responsibilities clearly.
- Break the work into steps.
- Specify the output format.
- Include edge cases that matter.

## Good Uses

- Specialized reviewers.
- Workflow-specific helpers.
- Narrow autonomous task agents.
- Reusable analysis or documentation assistants.

## Guardrails

- Do not make the agent broad and vague.
- Do not mix too many responsibilities into one agent.
- Do not rely on persona language instead of operational clarity.

