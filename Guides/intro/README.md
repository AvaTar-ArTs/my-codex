# Codex Walkthrough 101

Date: 2026-05-12

This document is the front door to the `.codex` ecosystem.

It is written as a 101 guide for someone who is learning the system for the
first time, but it still scales upward into advanced routing and workflow use.

The goal is to explain the live Codex surface in plain language first, then
show how the pieces connect:

- what each part is,
- what it does,
- what it triggers,
- what it works with,
- and how the workflow usually moves from question to action.

It is intentionally written to answer the question:

> "What uses what, what feeds what, and what should never be confused with the
> live runtime?"

That is a different question from simple folder classification.

If a folder only contains files, you can ask "what is it?"
If a folder is part of a control plane, you also have to ask:

- what chooses it,
- what calls it,
- what it calls,
- what it depends on,
- and whether it is a live behavior layer or a historical source layer.

This guide is meant to be read as an operating manual, not as a directory
inventory.

## How To Use This Guide

If you are new, read it in this order:

1. Start with the executive summary.
2. Read the terms and vocabulary sections.
3. Look at the routing examples.
4. Skim the Mermaid diagrams to see the shape of the system.
5. Return later for the deeper layer-by-layer sections.

If you already know the basics, you can jump directly to the layer that fits
the thing you are trying to understand.

## What This Guide Covers

This guide covers:

- the basic parts of `.codex`,
- the words used to talk about those parts,
- the way requests become workflows,
- the way workflows become actions,
- and the way the live runtime differs from reference or historical material.

It does not try to teach every detail in one breath. Instead, it gives you a
path from beginner to advanced.

## Walkthrough At A Glance

The easiest way to understand `.codex` is to follow one request from start to
finish.

Imagine you say:

> "Improve my Codex docs."

Here is what happens in plain language:

1. The request arrives.
2. `using-superpowers` checks what kind of work this is.
3. `workflow-bootstrap` chooses the right starting shape.
4. `codex-md-improve` becomes the main skill because the task is about live
   Codex guidance.
5. The skill looks at the current docs, skills, agents, commands, hooks, and
   related notes.
6. If needed, it consults reference bundles to compare patterns.
7. It identifies what is stale, missing, duplicated, or too vague.
8. It makes targeted edits instead of rewriting everything.
9. It verifies the result before calling the work done.

That is the basic flow this guide explains over and over again from different
angles.

## Core Terms

These are the main words that appear throughout the rest of the guide.

### Bootstrap

The thing that helps choose how work should start.

### Skill

A reusable behavior package. A skill says what kind of work it handles and how
it should behave.

### Agent

A shaped role that exposes a behavior in a particular form.

### Command

A session entrypoint that makes a workflow easy to invoke.

### Hook

An event-driven automation layer that runs when something happens.

### Plugin

A packaged extension that can bundle skills, agents, commands, hooks, and
assets.

### Reference

A source-pattern layer. It shows what the live runtime evolved from.

### Archive

A preserved historical layer. It is useful for evidence and comparison, not for
day-to-day runtime behavior.

### Manifest

A note or inventory that records comparisons, cleanup results, or provenance.

### Workflow

The ordered sequence of steps used to move from a request to a result.

## Beginner View

If you are brand new to this ecosystem, the easiest way to think about it is:

- **bootstrap** decides how to begin,
- **skills** decide how to behave,
- **agents and commands** decide how to enter the work,
- **hooks and plugins** decide what happens automatically,
- **references** explain where the patterns came from,
- **archives and manifests** preserve what happened before.

That is the simplest version of the system.

If you remember nothing else, remember this:

- a request comes in,
- a workflow is chosen,
- a skill does the work,
- an agent or command exposes it,
- hooks and plugins extend it,
- references explain it,
- archives remember it.

## From Beginner To Advanced

At a beginner level, you usually ask:

- Which skill should I use?
- Which command should I start?
- Is this a Claude-memory task or a Codex-runtime task?

At an intermediate level, you start asking:

- What does this skill trigger?
- What does this agent wrap?
- Which reference bundle supports this pattern?

The deeper you go, the more the guide becomes about reading the connection
between parts rather than memorizing filenames.

At an advanced level, you start asking:

- What does this workflow depend on?
- What should never be treated as live runtime?
- What should remain historical even if it looks useful?
- What is the narrowest skill that still fully covers the task?

## Executive Summary

The `.codex` tree works best when you treat it as a layered pipeline:

1. **Bootstrap and policy** decide how work starts.
2. **Skills** encode repeatable behavior.
3. **Agents and commands** expose those behaviors to the session.
4. **Hooks and plugins** automate or extend the runtime.
5. **Reference bundles** provide source patterns and prior forms.
6. **Archives and manifests** preserve history, comparisons, and cleanup notes.

The most important distinction is not "active vs reference" in the abstract.
The important distinction is:

- **live route**: something the current session can choose and act on
- **source route**: something the live route was derived from
- **history route**: something that documents why the current state exists

That is the order this doc uses.

## The Core Idea

Think of `.codex` like a city map:

- the **roads** are the routing layers,
- the **buildings** are the skills and agents,
- the **traffic signals** are the hooks and policies,
- the **construction blueprints** are the reference bundles,
- the **city records** are the archives and manifests.

If you try to navigate the city using only building names, you miss how the
place actually functions.

If you try to navigate it using only historical records, you lose the live
routes.

The useful mental model is:

**bootstrap -> skill -> agent/command -> hook/plugin -> reference -> archive**

That is the dependency order this guide explains in detail.

## Quick Map

| Layer | What It Does | Typical Examples | What It Feeds |
| --- | --- | --- | --- |
| Bootstrap and policy | Chooses the first workflow and guardrails | `workflow-bootstrap`, `using-superpowers`, `codex-md-improve`, `claude-md-improver` | Skills and routing decisions |
| Skills | Encodes repeatable behavior | `sp-*`, `skill-installer`, `git-ai-management`, `ecosystem-clarity` | Agents, commands, and sessions |
| Agents and commands | Exposes behavior as entrypoints | `agents/*.toml`, `commands/*.md` | Skills and session actions |
| Hooks and plugins | Automates or extends behavior | `hooks/`, `plugins/`, `hook-development`, `plugin-structure` | Runtime behavior, validation, and tooling |
| Reference bundles | Preserve patterns and source material | `integration-reference/`, `references/`, `superpowers-reference/` | Live docs, skills, and agents |
| Archives and manifests | Preserve history and comparison notes | `archives/`, `manifests/`, `vendor_imports/` | Provenance and cleanup decisions |

## Layer 1: Bootstrap And Policy

This layer answers:

- How should work begin?
- Which workflow should be selected first?
- Which memory surface should the session trust?
- Which doc layer is the current truth?

The important files and skills in this layer are:

- [`workflow-bootstrap`](/Users/steven/.codex/skills/workflow-bootstrap/SKILL.md)
- [`using-superpowers`](/Users/steven/.codex/skills/using-superpowers/SKILL.md)
- [`codex-md-improve`](/Users/steven/.codex/skills/codex-md-improve/SKILL.md)
- [`claude-md-improver`](/Users/steven/.codex/skills/claude-md-improver/SKILL.md)
- [`AGENTS.md`](/Users/steven/.codex/AGENTS.md)
- [`README.md`](/Users/steven/.codex/README.md)
- [`ecosystem-bridge.md`](/Users/steven/.codex/ecosystem-bridge.md)
- [`ecosystem-runtime-bridge.md`](/Users/steven/.codex/ecosystem-runtime-bridge.md)

### What This Layer Controls

This layer controls the first routing decision, which is often the most
important one:

- If the task is about **CLAUDE.md**, use `claude-md-improver`.
- If the task is about **Codex skills, agents, commands, hooks, plugins, or docs**, use `codex-md-improve`.
- If the task is about **how to start work correctly**, use `using-superpowers`.
- If the task is about **creative or implementation planning**, use `workflow-bootstrap`.

### Why This Layer Comes First

If the bootstrap layer is wrong, every later layer may be correct in isolation
but wrong in context.

For example:

- choosing the right skill after choosing the wrong doc layer is still a drift
  problem,
- editing a reference doc as if it were live runtime creates false confidence,
- treating an archive as current policy produces the wrong session behavior.

### Concrete Routing Examples

- "Improve my Claude instructions" -> `claude-md-improver`
- "Improve Codex docs" -> `codex-md-improve`
- "Start a task correctly" -> `using-superpowers`
- "Plan this implementation" -> `workflow-bootstrap`
- "Check what skills apply" -> `using-superpowers`

## Layer 2: Skills

Skills are the durable behavior units.

They answer:

- what the assistant knows how to do,
- what kinds of requests should trigger it,
- what boundaries it respects,
- and what output shape it should produce.

### Skill Families In The Live Surface

The current `.codex` skill surface has several broad families:

#### Process Skills

- `sp-brainstorming`
- `sp-writing-plans`
- `sp-executing-plans`
- `sp-requesting-code-review`
- `sp-receiving-code-review`
- `sp-systematic-debugging`
- `sp-test-driven-development`
- `sp-using-git-worktrees`
- `sp-verification-before-completion`
- `sp-writing-skills`

These are the procedural core. They are not domain-specific. They define
process discipline:

- brainstorm before implementation,
- plan before execution,
- test before trusting,
- verify before completion,
- review as a structured activity,
- use worktrees when isolation matters.

#### Builder Skills

- `skill-development`
- `skill-installer`
- `agent-creation-guidance`
- `command-development`
- `hook-development`
- `plugin-structure`
- `plugin-settings`

These are the "build the system" skills.

#### Ecosystem Skills

- `ecosystem-clarity`
- `ecosystem-navigation`
- `self-improvement`
- `dispatching-parallel-agents`
- `subagent-driven-development`

These are the "understand, organize, and improve the ecosystem" skills.

#### Utility And Integration Skills

- `git-ai-management`
- `git-ai-assistant`
- `git-ai-cursor-integration`
- `cursor-integration`
- `claude-md-improver`
- `codex-md-improve`
- `math-olympiad-solver`
- `playground`
- `session-report`
- `automation-recommender`
- `self-assistance`

These are the "support the workflow" skills.

### How Skills Should Be Read

A skill is usually the answer to one of these questions:

- What problem class is this?
- What workflow should I use?
- What output shape should I produce?
- What constraints matter most?

For example:

- `sp-writing-plans` says how to plan.
- `sp-executing-plans` says how to carry out the plan.
- `sp-verification-before-completion` says when to stop and prove the work.
- `codex-md-improve` says how to clean up live Codex guidance.
- `claude-md-improver` says how to keep Claude memory files honest.

### Trigger Logic

The skill selection rule should be:

1. choose the narrowest skill that still fully covers the task,
2. prefer process skills when the main question is "how should I work?",
3. prefer implementation skills when the main question is "what should I build?",
4. keep routing explicit when two skills overlap.

Examples:

- "brainstorm a feature" -> `sp-brainstorming`
- "write a detailed plan" -> `sp-writing-plans`
- "implement this plan" -> `sp-executing-plans`
- "review my changes" -> `sp-requesting-code-review`
- "apply review feedback" -> `sp-receiving-code-review`
- "debug a failure" -> `sp-systematic-debugging`
- "write tests first" -> `sp-test-driven-development`
- "verify before saying done" -> `sp-verification-before-completion`
- "improve this Codex doc" -> `codex-md-improve`
- "improve Claude memory files" -> `claude-md-improver`

### Relationship Between Skills

Some skills are process controls. Others are content skills.

Process controls:

- `using-superpowers`
- `workflow-bootstrap`
- `sp-*`
- `codex-md-improve`
- `claude-md-improver`

Content/utility skills:

- `skill-installer`
- `skill-development`
- `git-ai-management`
- `cursor-integration`
- `automation-recommender`

That distinction matters because process controls determine the session shape,
while content skills determine the session output.

## Layer 3: Agents And Commands

Agents and commands are the routing surface.

They are the surface where a user request becomes a concrete action.

### Agents

Relevant live agents include:

- [`ask.toml`](/Users/steven/.codex/agents/ask.toml)
- [`plan.toml`](/Users/steven/.codex/agents/plan.toml)
- [`review.toml`](/Users/steven/.codex/agents/review.toml)
- [`sorty.toml`](/Users/steven/.codex/agents/sorty.toml)
- [`ecosystem-dev.toml`](/Users/steven/.codex/agents/ecosystem-dev.toml)
- [`capability-atlas.toml`](/Users/steven/.codex/agents/capability-atlas.toml)
- [`documentation-management.toml`](/Users/steven/.codex/agents/documentation-management.toml)
- [`testing-specialist.toml`](/Users/steven/.codex/agents/testing-specialist.toml)

### Commands

Relevant live commands include:

- [`brainstorm.md`](/Users/steven/.codex/commands/brainstorm.md)
- [`write-plan.md`](/Users/steven/.codex/commands/write-plan.md)
- [`execute-plan.md`](/Users/steven/.codex/commands/execute-plan.md)
- [`unit-test.md`](/Users/steven/.codex/commands/unit-test.md)
- [`peer-review.md`](/Users/steven/.codex/commands/peer-review.md)
- [`review-committed.md`](/Users/steven/.codex/commands/review-committed.md)
- [`review-uncommitted.md`](/Users/steven/.codex/commands/review-uncommitted.md)
- [`docs.md`](/Users/steven/.codex/commands/docs.md)
- [`generate-best-practices.md`](/Users/steven/.codex/commands/generate-best-practices.md)
- [`cleanup.md`](/Users/steven/.codex/commands/cleanup.md)

### How Agents And Commands Relate To Skills

The simplest way to think about it:

- a **skill** is the behavior,
- an **agent** is the shaped role,
- a **command** is the explicit entrypoint.

For example:

- `brainstorm.md` is a command wrapper that should lead into the brainstorming
  workflow.
- `unit-test.md` is a command wrapper that should lead into test-driven development behavior.
- `peer-review.md` is a command wrapper that should lead into a review stance.
- `ask.toml` is a fast read-only analysis interface.
- `plan.toml` is a structured planning interface.
- `review.toml` is a line-anchored review interface.
- `ecosystem-dev.toml` is the broader ecosystem engineering interface.

### Why This Layer Exists

Agents and commands make the behavior discoverable and routable.

Without them, skills are just hidden instructions.

Without skills, agents and commands become shallow wrappers without durable
behavior underneath.

## Layer 4: Hooks And Plugins

Hooks and plugins are extension surfaces.

They answer:

- when should something happen automatically?
- what should be validated before a tool runs?
- what should happen after a tool finishes?
- how should plugin structure and settings be represented?

Relevant surfaces:

- [`hooks/`](/Users/steven/.codex/hooks)
- [`plugins/`](/Users/steven/.codex/plugins)
- [`hook-development`](/Users/steven/.codex/skills/hook-development/SKILL.md)
- [`plugin-structure`](/Users/steven/.codex/skills/plugin-structure/SKILL.md)
- [`plugin-settings`](/Users/steven/.codex/skills/plugin-settings/SKILL.md)

### What Hooks Do

Hooks are for automation and enforcement.

They can:

- run before a tool is used,
- run after a tool is used,
- run at session start or end,
- validate or block behavior,
- emit logs or checkpoints,
- load or warn about ecosystem state.

### What Plugins Do

Plugins package behavior and configuration.

They can include:

- skills,
- commands,
- agents,
- hooks,
- assets,
- MCP integration,
- marketplace metadata.

### Important Boundary

Hooks and plugins should be treated as explicit extension points, not as hidden
magic.

That means:

- review before enabling,
- know what commands they run,
- know what file writes they perform,
- know what network calls they trigger,
- and keep them separate from the reference bundles that inspired them.

## Layer 5: Reference Bundles

Reference bundles are the source pattern layer.

They tell you what the live runtime evolved from.

Important surfaces:

- [`integration-reference/`](/Users/steven/.codex/integration-reference)
- [`references/`](/Users/steven/.codex/references)
- [`skills-reference/reference-only-20260419/`](/Users/steven/.codex/skills-reference/reference-only-20260419)
- [`superpowers-reference/`](/Users/steven/.codex/superpowers-reference)
- [`workflow-reference/`](/Users/steven/.codex/workflow-reference)
- [`agent-reference/`](/Users/steven/.codex/agent-reference)
- [`code-review/`](/Users/steven/.codex/code-review)
- [`coderabbit/`](/Users/steven/.codex/coderabbit)
- [`context7/`](/Users/steven/.codex/context7)

### What Each Reference Bundle Means

#### `integration-reference/`

This is the richest staging bundle.

It contains a lot of historical integration material:

- agents,
- commands,
- docs,
- manifests,
- reference exports,
- plans,
- CSV inventories,
- and curated source notes.

It is the closest thing to a large integration memory bank.

#### `references/`

This is the compact summary layer.

It contains the smaller set of high-signal docs and inventories that help you
orient quickly without traversing the entire staging bundle.

#### `skills-reference/reference-only-20260419/`

This is the frozen skill archive.

It is where the removed skill bodies live when you want to inspect or compare
them without reactivating them.

#### `superpowers-reference/`

This is the upstream lineage bundle.

It preserves the superpowers source and the Codex-oriented wrapper.

It is useful when you want to see where `sp-*` and similar process patterns
came from.

#### `workflow-reference/` and `agent-reference/`

These are shape-specific snapshots.

They are smaller than `integration-reference/` and are better thought of as
samples or extraction points than as the main staging library.

#### `code-review/`, `coderabbit/`, and `context7/`

These are utility-specific references:

- review workflow example,
- external review wrapper,
- MCP config snippet.

They are useful when a task touches that specific integration, but they are not
foundational runtime layers.

### Why There Are Multiple Reference Trees

Because the reference material serves different purposes:

- one bundle preserves the broad historical import,
- one bundle keeps a compact summary,
- one bundle freezes removed skills,
- one bundle preserves upstream provenance,
- one bundle keeps shape-specific examples,
- and some bundles keep utility integrations.

That sounds redundant until you need to port, compare, or reconstruct a
workflow. Then the separation becomes useful.

## Layer 6: Archives, Manifests, And Vendor Imports

This is the history and evidence layer.

Surfaces:

- [`archives/`](/Users/steven/.codex/archives)
- [`manifests/`](/Users/steven/.codex/manifests)
- [`vendor_imports/`](/Users/steven/.codex/vendor_imports)

### `archives/`

This is the bulk historical archive.

It is the heaviest and most sensitive area, and it tends to include:

- generated inventories,
- cleanup evidence,
- browser/profile data,
- notebook-style backups,
- prior export bundles,
- and other historical payloads.

It should not be confused with a live capability surface.

### `manifests/`

This is the comparison and provenance note layer.

The current manifest filenames are Codex-neutral, but they still capture the
history of the earlier import and normalization work.

They answer questions like:

- what was imported,
- what was pruned,
- what was renamed,
- what was kept as reference,
- and why certain layers were left separate.

### `vendor_imports/`

This is a curated cache / checkout layer.

It often contains upstream copies or cached bundles that are helpful for
comparison but should not be treated as the current live truth.

## Mermaid: Whole-System Dependency Flow

```mermaid
flowchart TD
  U[User request] --> BP[Bootstrap and policy]
  BP --> SK[Skill selection]
  SK --> AG[Agent or command routing]
  AG --> HK[Hooks and plugins]
  HK --> RF[Reference bundles]
  RF --> AR[Archives and manifests]

  BP --> WFB[workflow-bootstrap]
  BP --> USG[using-superpowers]
  BP --> CDI[codex-md-improve]
  BP --> CMI[claude-md-improver]

  SK --> SP[sp-* process skills]
  SK --> UT[utility and builder skills]
  AG --> A[agents/]
  AG --> C[commands/]
  HK --> H[hooks/]
  HK --> P[plugins/]
```

## Mermaid: Routing Decision Tree

```mermaid
flowchart TD
  Q[Incoming task] --> D{What is the target?}

  D -->|CLAUDE.md or Claude memory files| CMI[claude-md-improver]
  D -->|Codex docs, skills, agents, commands, hooks, plugins| CDI[codex-md-improve]
  D -->|Need to start correctly| USG[using-superpowers]
  D -->|Need a workflow shape| WFB[workflow-bootstrap]
  D -->|Need brainstorming| SPB[sp-brainstorming]
  D -->|Need planning| SPW[sp-writing-plans]
  D -->|Need execution| SPE[sp-executing-plans]
  D -->|Need review| SPR[sp-requesting-code-review / sp-receiving-code-review]
  D -->|Need debugging| SPD[sp-systematic-debugging]
  D -->|Need TDD| SPT[sp-test-driven-development]
  D -->|Need verification| SPV[sp-verification-before-completion]
```

## Mermaid: Workflow Sequence

```mermaid
sequenceDiagram
  participant User
  participant Bootstrap as Bootstrap/Policy
  participant Skill as Skill
  participant Agent as Agent/Command
  participant Ref as Reference Bundle
  participant Hist as Archive/Manifest

  User->>Bootstrap: Ask for work
  Bootstrap->>Skill: Choose the narrowest applicable skill
  Skill->>Agent: Shape the action
  Agent->>Ref: Consult patterns or examples if needed
  Ref-->>Agent: Guidance, source forms, or prior layouts
  Agent->>Hist: Check history if provenance matters
  Hist-->>Agent: Previous comparison notes
  Agent-->>User: Findings, plan, or implementation guidance
```

## Mermaid: Reference Lineage

```mermaid
flowchart LR
  SR[superpowers-reference] --> SP[sp-* skills]
  IR[integration-reference] --> AG[agents and commands]
  RR[references] --> BD[bridge docs and summaries]
  SSR[skills-reference/reference-only-20260419] --> SK[frozen skill bodies]
  WF[workflow-reference] --> WN[workflow patterns]
  AR[agent-reference] --> AT[agent patterns]
  CR[code-review / coderabbit] --> RV[review workflow references]
  C7[context7] --> MCP[MCP wiring example]
  V[vendor_imports] --> VC[vendor checkouts and caches]
  X[archives] --> H[history and evidence]
  M[manifests] --> N[comparison notes]
```

## Mermaid: What Depends On What

```mermaid
flowchart TB
  B1[workflow-bootstrap] --> B2[using-superpowers]
  B2 --> S1[skill selection]
  S1 --> S2[sp-* process skills]
  S2 --> A1[agents/commands]
  A1 --> H1[hooks/plugins]
  H1 --> R1[reference bundles]
  R1 --> X1[archives/manifests/vendor imports]

  C1[claude-md-improver] --> C2[CLAUDE.md files]
  C3[codex-md-improve] --> C4[Codex docs/skills/agents/hooks/plugins]
```

## Trigger Vocabulary

The language that matters most for routing is the user's phrasing.

### Process Triggers

- brainstorm
- plan this
- write a plan
- execute the plan
- use TDD
- debug this
- verify before completion
- request code review
- receive code review

### Maintenance Triggers

- improve Codex docs
- update Codex skills
- clean up agents
- normalize commands
- review hooks
- inspect plugins
- fix stale guidance

### Memory Triggers

- improve CLAUDE.md
- update Claude memory
- review project instructions
- audit nested memory files

### Ecosystem Triggers

- map the ecosystem
- compare surfaces
- preserve behavior while renaming
- translate capability across hosts
- identify the authoritative layer

## Concrete Dependency Examples

### Example 1: A Planning Request

User asks: "Write me a plan for this refactor."

Expected flow:

1. `using-superpowers` confirms a planning workflow is appropriate.
2. `workflow-bootstrap` shapes the order of work.
3. `sp-writing-plans` defines the plan structure.
4. `plan.toml` or `write-plan.md` acts as the entry surface.
5. Reference docs may be consulted if the architecture is unfamiliar.
6. The result is a stepwise plan with verification points.

### Example 2: A Doc Drift Request

User asks: "Improve my Codex docs."

Expected flow:

1. `codex-md-improve` becomes the primary skill.
2. The assistant checks live docs, agents, commands, and bridge notes.
3. It compares those against the active runtime surface.
4. It flags stale naming, missing triggers, or duplicated guidance.
5. It recommends targeted edits instead of a whole-file rewrite.

### Example 3: A Claude Memory Request

User asks: "Fix my CLAUDE.md."

Expected flow:

1. `claude-md-improver` becomes the primary skill.
2. The assistant looks for Claude-specific memory files.
3. It compares those files against the repo or project context.
4. It proposes targeted edits that keep Claude memory accurate.

### Example 4: A Workflow Review Request

User asks: "Review these changes."

Expected flow:

1. `sp-requesting-code-review` or `sp-receiving-code-review` shapes the stance.
2. `review.toml` or `peer-review.md` acts as the entry surface.
3. `code-review/` or `coderabbit/` may be used if that specific workflow is needed.
4. The output should be evidence-based and line anchored when reviewing code.

## Common Confusions

### "Reference" Does Not Mean "Unimportant"

Reference trees can be very important.

They are just not the live execution surface.

For example:

- `superpowers-reference/` may contain the lineage of a live skill,
- `integration-reference/` may contain a more complete history of a feature,
- `skills-reference/reference-only-20260419/` may contain a skill body you do
  not want to activate again.

### "Archive" Does Not Mean "Trash"

Archives can hold valuable evidence.

They just should not be treated as current behavior.

### "Plugin" Does Not Mean "Skill"

Plugins package behavior and runtime integration.

Skills define behavior.

They often collaborate, but they are not the same thing.

### "Agent" Does Not Mean "Workflow"

Agents are routing interfaces.

Workflows are process shapes.

Skills often define the workflow; agents expose it.

## Recommended Reading Order

If you want to understand the ecosystem from the top down, read it in this
order:

1. [`workflow-bootstrap`](/Users/steven/.codex/skills/workflow-bootstrap/SKILL.md)
2. [`using-superpowers`](/Users/steven/.codex/skills/using-superpowers/SKILL.md)
3. [`codex-md-improve`](/Users/steven/.codex/skills/codex-md-improve/SKILL.md)
4. [`claude-md-improver`](/Users/steven/.codex/skills/claude-md-improver/SKILL.md)
5. The relevant skill
6. The relevant agent or command
7. The relevant reference bundle
8. The relevant archive or manifest, if you need history

That sequence keeps you from editing the wrong layer.

## What To Touch First

When something looks off, this is the safest order to inspect:

1. live bridge docs
2. the relevant skill
3. the relevant agent or command
4. hooks/plugins only if automation matters
5. reference bundles if the logic came from elsewhere
6. manifests and archives if you need provenance

## What Not To Mix Together

Avoid collapsing these into one bucket:

- live runtime guidance
- frozen skill bodies
- upstream provenance
- historical comparison notes
- caches and vendor checkouts

They each answer a different question.

## Bottom Line

The `.codex` tree is easiest to understand if you read it as a dependency
chain, not as a flat folder list.

- bootstrap chooses the route,
- skills define the behavior,
- agents and commands expose it,
- hooks and plugins extend it,
- references supply the source patterns,
- archives and manifests preserve the history.

If you keep that sequence straight, the tree becomes much easier to reason
about, easier to maintain, and much safer to edit.
