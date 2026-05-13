---
name: automation-recommender
description: This skill should be used when the user asks to "recommend Claude Code automations", "optimize my Codex workflow", "suggest hooks or subagents", or "figure out what skills or plugins to add".
version: 0.1.0
---

# Automation Recommender

Analyze the current codebase and recommend the most valuable Codex automations.

## Purpose

Identify the smallest set of hooks, subagents, skills, plugins, or MCP integrations that would improve the workspace without overloading it.

## How to Work

1. Inspect the repository structure and existing tooling.
2. Identify the strongest automation opportunities.
3. Prefer 1-2 recommendations per category.
4. Explain why each recommendation fits the codebase.
5. Keep the output concrete and implementation-friendly.

## Common Recommendation Areas

- Hooks for formatting, linting, or protection.
- Skills for repeatable workflows.
- Subagents for review or analysis.
- Plugins for packaged capability bundles.
- MCP servers for external tools or documentation lookups.

## Guardrails

- Do not overwhelm with long lists.
- Do not recommend automation that duplicates existing behavior without clear value.
- Do not create or modify files unless the user asks for implementation.

