---
name: git-ai-cursor-integration
description: This skill should be used when the user asks to integrate Git AI with Cursor, set up automatic checkpoint creation, configure attribution logging, or track Cursor edits, prompt submissions, or agent operations with Git AI.
version: 0.1.0
---

# Git AI and Cursor Integration

Use this skill to connect Git AI tracking with Cursor-style workflows and
editor hooks.

## Purpose

Preserve attribution and checkpoint history while keeping the workflow low-friction for editing, prompting, and review.

The key constraint is simple: the integration should be visible enough to be
useful, but quiet enough that it does not interrupt normal work.

## How to Work

1. Verify the Git AI command exists and is reachable.
2. Check which Cursor hook or editor event should trigger tracking.
3. Confirm the command path, environment, and output format.
4. Keep the hook behavior conservative and recoverable.
5. Pair with `git-ai-management` when converting this pattern into Codex-native behavior.
6. Validate the hook on a real file edit or prompt submission before assuming it is working.

## Common Uses

- Auto-checkpoint file edits.
- Track prompt submissions or agent operations.
- Compare model-specific contribution patterns.
- Make attribution visible without blocking normal work.
- Connect Cursor-style editing behavior to provenance tracking.
- Preserve AI attribution when work is edited in several passes.

## Integration Surfaces

This skill usually touches one or more of these surfaces:

- file edit hooks
- prompt submission hooks
- session start or stop hooks
- checkpoint commands
- attribution logs
- developer-facing status or stats commands

## Implementation Steps

### 1. Discover the actual command path

Do not trust a copied example blindly. Verify:

- the Git AI binary path
- the hook entry point
- the environment variables it depends on
- whether the command needs a shell wrapper

### 2. Choose the trigger event

Match the trigger to the behavior you care about:

- edit hooks for file changes
- prompt hooks for submission provenance
- session hooks for coarse-grained checkpoints

Choose the narrowest trigger that still captures the relevant change.

### 3. Wire the command conservatively

The integration should:

- log the relevant event
- avoid mutating unrelated files
- fail safely if Git AI is unavailable
- preserve the host workflow if tracking fails

### 4. Validate end-to-end

Test the integration by performing the real action:

- edit a file
- submit a prompt
- start or stop a session

Then verify the checkpoint or attribution data changed in the expected way.

## Recommended Review Questions

- Did the hook fire when expected?
- Was a checkpoint created?
- Is the attribution granular enough to be useful?
- Did the integration add friction?
- Is the path still valid after moving ecosystems?

## Guardrails

- Do not enable hooks without checking the exact command they run.
- Do not assume attribution is complete if the hook fails.
- Do not let integration complexity obscure the actual source of truth.
- Do not rely on a stale path copied from another ecosystem.
- Do not overhook the workflow if a smaller trigger is enough.

## Good Outcome

A good integration lets Cursor-style work benefit from Git AI provenance
without changing how the user actually works.
