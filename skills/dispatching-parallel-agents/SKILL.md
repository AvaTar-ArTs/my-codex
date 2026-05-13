---
name: dispatching-parallel-agents
description: This skill should be used when the user asks to "split this into parallel agents", "run independent tasks concurrently", "delegate separate subsystems", or when 2+ unrelated tasks can be worked without shared state.
version: 0.1.0
---

# Dispatching Parallel Agents

Use this skill when several independent tasks can be solved at the same time.

## Purpose

Improve throughput by assigning one focused agent per independent problem domain. Use parallel work when the tasks do not depend on one another and will not compete for the same files or state.

## When To Use

- Multiple unrelated bugs appear in different files or subsystems.
- Several analysis tasks can be done without waiting on each other.
- A review needs broad coverage, but the work can be partitioned cleanly.
- The user explicitly wants parallel investigation or delegation.

## How To Apply

1. Identify the independent domains.
2. Assign one narrow prompt to each agent.
3. Make the expected output specific.
4. Tell each agent not to touch the other agent's scope.
5. Review the results together before merging conclusions.

## Good Agent Scopes

- One file or subsystem per agent.
- One repository slice per agent.
- One validation task per agent.
- One documentation slice per agent.

## Prompt Guidance

Include:

- the exact scope
- the success criterion
- the files or folders in scope
- the files or folders out of scope
- the expected final summary

## Review Rules

- Check whether the tasks were truly independent.
- Verify that no agent duplicated another agent's work.
- Integrate only after comparing the outputs.
- Re-run a focused verification step after merging results.

## Guardrails

- Do not dispatch parallel agents when the tasks share state.
- Do not fragment related investigation into artificial pieces.
- Do not ignore integration risk just because the work was parallel.

