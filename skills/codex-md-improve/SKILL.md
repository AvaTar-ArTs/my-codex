---
name: codex-md-improve
description: This skill should be used when the user asks to audit or improve Codex skills, agents, commands, hooks, plugins, docs, or other live `.codex` guidance that should match the current runtime and source-of-truth layout.
version: 0.1.0
---

# Codex MD Improve

Audit and improve the live `.codex` guidance surface so the active runtime
context stays accurate and useful.

## Purpose

Treat Codex-facing guidance as the runtime operating manual. Keep it short,
current, and actionable.

## How to Work

1. Find all relevant memory files and local variants.
2. Check skills, agents, commands, hooks, plugin docs, architecture notes, and non-obvious gotchas against the live runtime.
3. Identify what is stale, missing, duplicated, or too vague.
4. Produce a quality report before making edits.
5. Make targeted updates only after approval when the user wants edits applied.
6. Keep the file readable and avoid generic filler.

## Common Uses

- Audit Codex runtime docs for drift.
- Add missing workflow, trigger, or setup notes.
- Clarify architecture and orchestration gotchas.
- Remove stale advice that no longer matches the live runtime.
- Review nested docs in monorepos or layered tool ecosystems.
- Normalize duplicated instructions across skills, agents, commands, and docs.
- Audit adjacent guidance docs when they affect the same workflow.
- Fold useful instructions from local override files into the right layer.

## What to Look For

When reviewing a guidance file, check for:

- commands that no longer work
- outdated paths or package names
- architecture claims that no longer match the tree
- missing setup or environment notes
- advice that is true but no longer useful
- advice that is useful but buried too deeply
- duplicate instructions across adjacent memory files
- instructions that belong in a different layer

## Report Shape

When producing a report, summarize:

1. files found
2. files that look current
3. files that need updates
4. key drift points
5. recommended targeted edits
6. any places where the right answer is to leave the doc alone

## Update Strategy

Prefer the smallest useful edit:

- add a missing command rather than rewriting the whole doc
- replace stale path references rather than restating the repo
- trim noisy prose rather than deleting useful context
- separate global guidance from package-specific guidance when needed

If multiple guidance files disagree, identify which one should be treated as
the active surface and which ones should become supporting context.
If the runtime uses multiple surfaces, explain how they relate instead of
pretending only one file matters.

## Guardrails

- Do not rewrite the file wholesale unless the structure is broken.
- Do not add obvious boilerplate.
- Do not update without first verifying against the codebase.
- Do not flatten distinct guidance layers into one generic summary.
- Do not leave the user with a report that does not say what to do next.
