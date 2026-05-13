---
name: git-ai-assistant
description: This skill should be used when the user asks to manage Git AI checkpoints, track AI contributions, review AI vs human contributions, analyze Git AI attribution, or troubleshoot Git AI tracking behavior.
version: 0.1.0
---

# Git AI Assistant

Use this skill to reason about Git AI tracking, checkpointing, and contribution attribution.

## Purpose

Treat Git AI as a provenance tool: useful for checkpoints and attribution, but not a substitute for review or verification.

It is most valuable when you need to answer questions like:

- What changed?
- Who or what contributed to this change?
- Which edits were AI-assisted?
- Are the hooks and checkpoints still working?

## How to Work

1. Identify whether the user needs setup, review, or troubleshooting.
2. Confirm the relevant checkpoint path or hook path.
3. Summarize AI and human contribution patterns plainly.
4. Call out missing or stale tracking instead of guessing.
5. Pair with `git-ai-management` for Codex-native registry and workflow handling.
6. When the answer depends on actual hook behavior, verify the command path and execution context.

## Common Uses

- Review AI vs human contribution splits.
- Inspect checkpoint history around edits.
- Confirm that attribution logging is configured.
- Explain what Git AI is capturing and what it is not.
- Compare attribution across multiple files or multiple sessions.
- Troubleshoot missing checkpoints after a file edit or prompt submission.

## Operating Model

Git AI work usually falls into one of four buckets:

### 1. Setup

Confirm the binary, the checkpoint path, and any hook wiring. Establish
whether the repository or host is actually configured to emit checkpoints.

### 2. Review

Summarize attribution without overclaiming. Good review answers include:

- which files changed
- which edits are AI-attributed
- whether attribution is complete
- whether the session includes human follow-up edits

### 3. Troubleshooting

When tracking seems wrong, separate:

- tool availability problems
- hook configuration problems
- path drift
- stale checkpoint data
- attribution data that is present but ambiguous

### 4. Reporting

When the user wants a report, keep it plain and evidence-based. A useful
report should say:

- what was checked
- what was found
- what is missing
- what should be fixed next

## Suggested Report Template

```md
## Git AI Summary
- Checkpoint path:
- Hook path:
- AI-attributed edits:
- Human follow-up edits:
- Missing or stale tracking:
- Recommendation:
```

## Guardrails

- Do not claim attribution accuracy if the hook or checkpoint path is broken.
- Do not substitute logs for human review.
- Do not store credentials in the skill.
- Do not treat absence of evidence as evidence of absence.
- Do not assume a model label in the log means the edit is fully attributable.

## Useful Checks

- Is the Git AI command reachable?
- Is the checkpoint path writable?
- Is the hook firing on the intended event?
- Does the reported attribution match the actual file content?
- Did a later human edit overwrite the AI contribution?
