# Codex Reference Lineage And Storage Details

Date: 2026-05-12

This is the lineage chapter in the Details series.

It explains the reference and storage layer of the `.codex` ecosystem.

## Purpose

The live runtime is only part of the picture.

To understand why the live runtime looks the way it does, you need to know:

- where the patterns came from,
- what is frozen for comparison,
- what is cached or vendored,
- and what stays historical.

This series explains that lineage.

## Reference Layer Categories

### `integration-reference/`

The richest staging bundle.

Contains:

- agents,
- commands,
- docs,
- manifests,
- reference exports,
- plans,
- inventories,
- and historical integration notes.

### `references/`

The compact summary layer.

Contains a smaller, quicker-to-scan set of core docs and inventories.

### `skills-reference/reference-only-20260419/`

The frozen skill archive.

Contains removed skill bodies that are useful for inspection but not for active
use.

### `superpowers-reference/`

The upstream lineage bundle.

Contains the superpowers source and Codex-oriented wrapper material.

### `workflow-reference/`

Workflow snapshots.

Useful for comparing routing logic and process shapes.

### `agent-reference/`

Agent snapshots.

Useful for comparing normalized agent patterns.

### `code-review/` and `coderabbit/`

Review workflow references.

Useful when external or plugin-based review behavior is relevant.

### `context7/`

A tiny MCP wiring example.

Useful as a configuration snippet, not as a core runtime layer.

### `insights/`

Rendered analysis outputs.

Useful as examples of report shape and historical analysis.

### `vendor_imports/`

Cached upstream checkout and curated vendor material.

Useful when you need a source pool or a comparison base.

### `archives/`

Historical archive.

Useful for cleanup evidence, past comparisons, and preserved payloads.

### `manifests/`

Provenance and comparison notes.

Useful for understanding why the current layout and naming exist.

## How These Layers Relate

```mermaid
flowchart LR
  SR[superpowers-reference] --> SP[sp-* skills]
  IR[integration-reference] --> AG[agents, commands, docs]
  RR[references] --> SUM[summary docs]
  SSR[skills-reference/reference-only-20260419] --> FK[frozen skill bodies]
  WF[workflow-reference] --> WF2[workflow patterns]
  AR[agent-reference] --> AP[agent patterns]
  CR[code-review / coderabbit] --> RV[review workflow references]
  C7[context7] --> MCP[MCP snippet]
  VI[vendor_imports] --> VC[vendor checkout/cache]
  AX[archives] --> HIST[history and evidence]
  MN[manifests] --> NOTE[comparison notes]
```

## Storage Logic

The reference layer is not one thing. It has roles.

### Source Pattern Roles

- upstream provenance,
- historical integration snapshots,
- frozen skill examples,
- agent and workflow shape examples,
- utility workflow examples.

### Storage Roles

- archival evidence,
- vendor cache,
- curated checkout,
- comparison notes.

Those roles should stay distinct.

## When To Use Each Layer

- Use `integration-reference/` when you want the full historical picture.
- Use `references/` when you want a fast summary.
- Use `skills-reference/reference-only-20260419/` when you want a frozen skill
  body.
- Use `superpowers-reference/` when you want lineage and provenance.
- Use `workflow-reference/` when you want routing examples.
- Use `agent-reference/` when you want agent shape examples.
- Use `archives/` when you need cleanup evidence or historical payloads.
- Use `manifests/` when you need comparison history.

## What Not To Do

- Do not treat a reference tree as the live runtime.
- Do not merge archives into active guidance.
- Do not assume cached vendor material is current policy.
- Do not promote utility examples without checking their side effects.

## Typical Consolidation Questions

1. Is the smaller summary layer still needed, or is the richer staging bundle enough?
2. Is the standalone agent reference just a pointer into the larger staging tree?
3. Does the frozen skill archive need to stay separate from the broader summary docs?
4. Should archives be quarantined or kept where they are for evidence?

Those are judgment calls, not automatic deletions.

## Bottom Line

The reference and storage layer is the memory of the ecosystem.

It provides:

- lineage,
- provenance,
- examples,
- comparisons,
- and historical evidence.

It should support the live runtime, not replace it.
