---
name: claude-md-improver
description: This skill should be used when the user asks to audit or improve CLAUDE.md files, local CLAUDE.md variants, or stale Claude Code instructions tied to project memory.
version: 0.1.0
---

# CLAUDE.md Improver

Audit and improve `CLAUDE.md` files so the active project context stays
accurate and useful.

## Purpose

Treat `CLAUDE.md` as the project-level operating manual. Keep it short,
current, and actionable.

## Why This Exists

This skill is intentionally narrower than `codex-md-improve`.

It exists because `CLAUDE.md` is the file Claude Code already auto-discovers
as memory. That makes it the highest-leverage place to correct stale
instructions, missing commands, and broken assumptions without turning the
skill into a general docs editor.

## How to Work

1. Find all relevant `CLAUDE.md` files and local variants.
2. Check commands, architecture notes, and non-obvious gotchas against the live repo.
3. Identify what is stale, missing, duplicated, or too vague.
4. Produce a quality report before making edits.
5. Make targeted updates only after approval when the user wants edits applied.
6. Keep the file readable and avoid generic filler.

## Common Uses

- Audit project memory files for drift.
- Add missing build/test commands or setup notes.
- Clarify architecture and workflow gotchas.
- Remove stale advice that no longer matches the repo.
- Review nested `CLAUDE.md` files in monorepos or package trees.
- Normalize duplicated instructions when they appear in multiple `CLAUDE.md` files.

## What To Check

When reviewing a `CLAUDE.md` file, check for:

- commands that no longer work
- outdated paths or package names
- architecture claims that no longer match the tree
- missing setup or environment notes
- advice that is true but no longer useful
- advice that is useful but buried too deeply
- duplicate instructions across adjacent `CLAUDE.md` files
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

If multiple `CLAUDE.md` files disagree, identify which one should be treated
as the active surface and which ones should become supporting context.

## Guardrails

- Do not rewrite the file wholesale unless the structure is broken.
- Do not add obvious boilerplate.
- Do not update without first verifying against the codebase.
- Do not flatten distinct `CLAUDE.md` layers into one generic summary.
- Do not leave the user with a report that does not say what to do next.
