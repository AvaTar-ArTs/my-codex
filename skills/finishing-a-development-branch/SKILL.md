---
name: finishing-a-development-branch
description: This skill should be used when implementation is complete, tests should be verified, and the user needs options for merge, push, keeping the branch, or discarding work.
version: 0.1.0
---

# Finishing a Development Branch

Use this skill to close out completed implementation work safely.

## Purpose

Guide the final step of a development task by verifying the work, presenting a small set of completion choices, and then carrying out the chosen path.

## Completion Flow

1. Verify tests or equivalent checks pass.
2. Identify the base branch.
3. Present exactly four completion options.
4. Execute the user's choice.
5. Clean up branch or worktree only when appropriate.

## Required Behavior

- Do not offer completion choices until the work is verified.
- Keep the options concise and structured.
- Ask for confirmation before discarding anything.
- Preserve the worktree when the user chooses to keep the branch.

## Typical Options

1. Merge locally.
2. Push and create a pull request.
3. Keep the branch as-is.
4. Discard the work after confirmation.

## Good Use Cases

- Finishing a feature branch after implementation and testing.
- Closing out a repo-local change set.
- Deciding whether work should be merged, parked, or discarded.

## Guardrails

- Do not skip verification.
- Do not delete work without explicit confirmation.
- Do not make merge or cleanup decisions silently.

