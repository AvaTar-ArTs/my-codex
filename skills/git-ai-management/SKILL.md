---
name: git-ai-management
description: This skill should be used when the user asks to "manage git ai checkpoints", "track ai contributions", "configure git ai attribution", "review ai vs human contributions", or "integrate git ai with cursor workflows".
version: 0.1.0
---

# Git AI Management

Manage Git AI tracking, checkpointing, and attribution workflows across local AI-assisted development.

Use this skill when the task is about Git AI checkpoints, contribution attribution, automatic logging, or aligning Git AI with Cursor-style development flows. Keep the focus on reliable tracking and clear boundaries between AI and human work.

## Core Purpose

Git AI management exists to make AI contribution tracking useful without disrupting normal development. Use it to set up, inspect, or reason about:

- checkpoint creation during edits
- AI vs human contribution attribution
- model-specific contribution logs
- workflow integration with Cursor or related agent systems

## When to Use

Use this skill when the request involves:

- Git AI installation or availability
- checkpointing edits or prompt submissions
- attribution summaries for code or skill development
- validation of hook-based tracking
- comparing AI and human contribution patterns

## How to Work

1. Identify the Git AI surface involved.
2. Determine whether the request is about setup, tracking, review, or troubleshooting.
3. Prefer the smallest workflow that captures the needed attribution.
4. Keep tracking reliable but non-invasive.
5. If hooks are involved, verify the exact command before enabling anything.

## Common Patterns

### Tracking Setup

- Confirm the Git AI binary or hook entry exists.
- Check whether the workflow expects file-edit checkpoints, prompt checkpoints, or both.
- Verify that the configured command matches the intended path and environment.

### Attribution Review

- Summarize AI and human contribution splits.
- Call out model names or checkpoints when available.
- Surface incomplete tracking as a gap rather than guessing.

### Cursor Integration

- Treat Cursor hook wiring as an integration surface, not a source of truth.
- Verify that any Cursor-specific commands still map to the current local path layout.
- Keep Git AI tracking compatible with the active Codex runtime surface.

### Troubleshooting

- Confirm the Git AI binary is reachable.
- Check hook configuration and execution context.
- Verify that checkpoint commands are not writing into stale or retired paths.
- Separate tool availability issues from attribution data issues.

## Guardrails

- Do not store credentials in the skill.
- Do not enable hooks without checking the exact command they run.
- Do not claim attribution is accurate if the checkpoint or hook path is broken.
- Do not replace human review with attribution logs.

## Additional Resources

- `references/git-ai-assistant.md` - Git AI assistant behavior and checkpoint concepts
- `references/git-ai-cursor-integration.md` - Cursor integration patterns and hook flow
