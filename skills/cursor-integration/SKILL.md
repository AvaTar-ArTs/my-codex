---
name: cursor-integration
description: This skill should be used when the user asks to coordinate between Codex and Cursor, translate a capability across ecosystems, map a workflow across hosts, or preserve behavior while renaming or repackaging a skill, agent, command, hook, or workflow.
version: 0.1.0
---

# Cursor Integration

Use this skill to map a capability across Codex, Cursor, Claude, or related
ecosystems without losing the underlying behavior.

## Purpose

Keep cross-ecosystem work focused on the stable function, not the brand name. Use it when a workflow needs to be rendered in different hosts while preserving intent, validation, and boundaries.

## Core Idea

A capability is not the file name that contains it. The stable unit is the
behavior:

- what triggers the workflow
- what it is allowed to touch
- what output shape it should produce
- what validation or guardrails matter

When moving that capability across hosts, preserve the behavior first and
adapt the packaging second.

## How to Work

1. Identify the stable capability.
2. Classify the best Codex-native surface for it.
3. Note what changes by host and what must remain invariant.
4. Prefer the smallest viable translation.
5. Pair the result with `capability-atlas` when the question is mostly about packaging or parity.
6. Record any intentional drift so future imports know what changed.

## Common Uses

- Translate a Cursor workflow into Codex terms.
- Compare how a capability should live as a skill, agent, command, hook, script, or doc.
- Keep workflow language consistent while renaming or repackaging.
- Document parity risks before importing anything.
- Turn source-tree ecosystem material into a Codex-native runtime asset.
- Decide whether to copy, adapt, or leave reference-only material alone.

## Translation Checklist

When adapting a capability, write down:

- source surface
- target surface
- trigger phrase or event
- required inputs
- expected output
- safety or trust boundary
- follow-up surfaces that should also change

This makes it much easier to tell the difference between a real port and a
cosmetic rename.

## Suggested Output Format

For a translation note, use a compact structure like this:

```md
## Capability: <name>
- Source: <path>
- Target: <path>
- Preserved: <behavior that stays the same>
- Changed: <behavior or packaging that changes>
- Risks: <what could drift>
- Follow-up: <other surfaces to update>
```

## Guardrails

- Do not flatten distinct surfaces into one generic summary.
- Do not copy runtime state while translating behavior.
- Do not lose trigger semantics when renaming.
- Do not assume a host-specific packaging choice is universal.
- Do not rename away a trigger keyword that people actually use.

## When to Pause

Stop and reassess if:

- the same capability already exists in the target ecosystem
- the source content is mostly state, cache, or generated output
- the host-specific wrapper would hide important behavior
- you cannot explain what changed in one sentence

## Good Outcome

The best result is a target ecosystem that feels native while still behaving
like the original capability.
