---
name: ecosystem-clarity
description: This skill should be used when the user asks to "map the ecosystem", "compare Codex and my-supremepowers", "figure out where a skill lives", "clean ecosystem bloat", or "trace which repo is authoritative".
version: 0.1.0
---

# Ecosystem Clarity

Use this skill to keep Codex oriented across the local AI ecosystem without mixing runtime state into reference material.

## Purpose

Establish a clear map between `.codex`, `my-supremepowers`, and `my-super-claude-code-setup`. Treat the live `.codex` tree as the runtime surface, and treat the other trees as reference sources for better patterns, naming, and workflows.

## How to Use

1. Start with the authoritative root for the task.
2. Separate runtime state, caches, logs, and credentials from reusable guidance.
3. Prefer content-level comparison over folder-name assumptions.
4. Reuse governance and capability patterns from `my-supremepowers` when they improve Codex behavior.
5. Reuse compact workflow language from `my-super-claude-code-setup` when it helps keep instructions concise.

## Core Workflow

When analyzing an ecosystem question:

1. Identify the actual live surface being edited or queried.
2. Identify the best canonical reference tree.
3. Separate source-of-truth docs from generated or mirrored material.
4. Record which patterns should be borrowed and which should stay reference-only.
5. Update durable notes when a new bridge or canonical rule is established.

## Practical Rules

- Treat `/Users/steven/.codex` as the active Codex runtime.
- Treat `/Users/steven/my-supremepowers` as the richest reusable governance and capability source.
- Treat `/Users/steven/diGiTaLdiVe/my-super-claude-code-setup` as a compact workflow reference.
- Do not import caches, logs, session exports, or credentials.
- Do not assume a filename implies authority; verify the content.

## What To Produce

When this skill is used, produce:

- A short map of the relevant trees.
- A clear note about the canonical root.
- A list of reusable patterns worth importing.
- A list of material that should remain reference-only.

