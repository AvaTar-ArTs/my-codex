# Codex Workflow Routing Details

Date: 2026-05-12

This is the workflow chapter in the Details series.

It focuses on how a request becomes a routed workflow inside the live
`.codex` ecosystem.

## Purpose

This series exists to explain the decision chain that turns a user request into
an actionable route:

- which bootstrap skill should start first,
- which process skill fits best,
- which command or agent should wrap the work,
- which checks should happen before completion,
- and when reference material becomes relevant.

If the Intro series is the map of the whole city, this chapter is the traffic
logic.

## Core Routing Questions

When a request comes in, ask:

1. Is this a Claude-memory task or a Codex-runtime task?
2. Is this a planning, execution, review, debugging, or verification task?
3. Is the request better served by a command wrapper or by a skill directly?
4. Does the task need an agent interface or a skill-only route?
5. Does the task need reference material before the assistant acts?

Those questions determine the route more reliably than folder names alone.

## The Primary Workflow Chain

The standard workflow chain in this ecosystem is:

1. `using-superpowers`
2. `workflow-bootstrap`
3. a process skill such as `sp-brainstorming`, `sp-writing-plans`, or
   `sp-executing-plans`
4. the matching agent or command
5. optional hooks/plugins
6. verification before closure

That chain is designed to keep the assistant from jumping into implementation
without first choosing a sane workflow.

## Trigger Vocabulary

### Start-of-Work Triggers

- brainstorm
- explore approaches
- map requirements
- start correctly
- set the workflow

### Planning Triggers

- write a plan
- break this down
- define milestones
- identify dependencies

### Execution Triggers

- execute the plan
- carry out the work
- continue implementation
- make the changes

### Quality Triggers

- review this
- debug this
- test first
- verify before completion
- check for regressions

### Maintenance Triggers

- improve docs
- fix stale guidance
- normalize names
- clean up workflow docs

## Workflow Families

### Planning Loop

```mermaid
flowchart TD
  U[User request] --> B[using-superpowers]
  B --> W[workflow-bootstrap]
  W --> S[sp-brainstorming]
  S --> P[sp-writing-plans]
  P --> C[plan/command wrapper]
  C --> V[verification checkpoint]
```

### Execution Loop

```mermaid
flowchart TD
  P[Approved plan] --> E[sp-executing-plans]
  E --> T[sp-test-driven-development]
  T --> R[sp-requesting-code-review]
  R --> F[sp-verification-before-completion]
```

### Debugging Loop

```mermaid
flowchart TD
  U[Bug report or failure] --> D[sp-systematic-debugging]
  D --> I[inspect evidence]
  I --> H[form hypotheses]
  H --> T[run focused tests]
  T --> R[revise cause]
  R --> V[verify the fix]
```

### Review Loop

```mermaid
flowchart TD
  C[Changed files or diff] --> Q[sp-requesting-code-review]
  Q --> A[review agents or review command]
  A --> F[findings with evidence]
  F --> R[sp-receiving-code-review]
  R --> X[fixes or decisions]
  X --> V[verification before completion]
```

## Agent And Command Routing

### Agents

The agent layer is the quick interface:

- `ask.toml` for read-only understanding
- `plan.toml` for structured planning
- `review.toml` for line-anchored review
- `sorty.toml` for organization and naming
- `ecosystem-dev.toml` for broader ecosystem engineering

### Commands

The command layer is the explicit workflow entry:

- `brainstorm.md`
- `write-plan.md`
- `execute-plan.md`
- `unit-test.md`
- `peer-review.md`
- `review-committed.md`
- `review-uncommitted.md`
- `docs.md`
- `generate-best-practices.md`
- `cleanup.md`

### How To Think About Routing

- the command says what kind of session is happening,
- the agent says what the assistant should behave like,
- the skill says what the assistant should know how to do.

That three-part structure keeps the system understandable.

## Common Failure Modes

### Failure Mode 1: Skipping the workflow layer

If the assistant jumps directly into implementation, it may do the wrong kind
of work first.

### Failure Mode 2: Using a broad skill when a narrower one exists

If `sp-writing-plans` is enough, there is no reason to start with a broader
ecosystem skill.

### Failure Mode 3: Treating docs and runtime as the same thing

Runtime docs should stay current.
Reference docs can be historical.
Those are different responsibilities.

### Failure Mode 4: Ignoring the post-action checkpoint

The system is strongest when it includes verification after the work, not only
before it.

## Practical Examples

### Example A: "Help me think through this feature"

Likely route:

1. `using-superpowers`
2. `workflow-bootstrap`
3. `sp-brainstorming`
4. `sp-writing-plans` if the goal becomes concrete

### Example B: "I have a plan, let's do it"

Likely route:

1. `workflow-bootstrap`
2. `sp-executing-plans`
3. `sp-test-driven-development` if code changes are involved
4. `sp-verification-before-completion`

### Example C: "Can you review these changes?"

Likely route:

1. `sp-requesting-code-review`
2. review agent or review command
3. `sp-receiving-code-review`
4. verification

## Bottom Line

Workflow routing is the middle layer of the `.codex` control plane.

It sits between bootstrap and implementation:

- bootstrap chooses the shape of the work,
- skills define the behavior,
- agents and commands route the request,
- verification closes the loop.
