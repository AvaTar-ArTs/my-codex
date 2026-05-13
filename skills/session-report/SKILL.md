---
name: session-report
description: This skill should be used when the user asks to "generate a session report", "review Codex token usage", "summarize expensive prompts", or "analyze Codex sessions".
version: 0.1.0
---

# Session Report

Generate a self-contained report of Codex session usage and save it to the current working directory.

## Purpose

Make session cost and workflow usage explorable so repeated inefficiencies are easy to spot.

## How to Work

1. Collect session or history data from the live Codex runtime.
2. Aggregate overall usage, project breakdowns, subagent usage, and skill usage.
3. Note cache breaks, expensive prompts, and other anomalies.
4. Build a self-contained HTML report in the working directory.
5. Report the saved file path without rendering it.

## Common Uses

- Review recent token usage.
- Spot unusually expensive prompts.
- Compare project-level activity.
- Identify subagent or skill hotspots.

## Guardrails

- Keep the report self-contained.
- Keep narrative specific and data-backed.
- Do not claim trends without reading fresh session data.

