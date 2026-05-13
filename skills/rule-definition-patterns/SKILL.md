---
name: rule-definition-patterns
description: This skill should be used when the user asks to "design rule syntax", "understand event conditions", "model pattern-based automation", or "create reusable rule definitions".
version: 0.1.0
---

# Rule Definition Patterns

Use this skill to design reusable rule structures for event-driven automation and validation.

## Purpose

Capture the general pattern behind rule systems: event selection, condition matching, action selection, and message presentation. Use it when the task is about designing the shape of rules rather than a single specific rule file.

## Core Pattern

1. Identify the event.
2. Match the relevant fields.
3. Decide whether the rule warns, blocks, or stays informational.
4. Render a message that explains the match.

## What to Look For

- Event type
- Trigger condition
- Output message
- Action or enforcement mode
- File or configuration layout

## Good Uses

- Designing a new rule format.
- Comparing rule systems across ecosystems.
- Translating a rule concept into a different host.
- Explaining how pattern matching works at a higher level.

## Guardrails

- Do not overfit the pattern to one specific implementation.
- Do not confuse the general structure with one file format.
- Do not omit the action behavior when explaining a rule.

