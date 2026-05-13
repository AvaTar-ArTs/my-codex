# Reference Surfaces

These folders preserve patterns, examples, and upstream lineage.

If you are trying to answer “where did this shape come from?”, this is the
chapter to read.

## How To Use This Chapter

- Use `integration-reference/` when you want the broadest historical picture.
- Use `references/` when you want the shorter summary layer.
- Use `agent-reference/` or `workflow-reference/` when you want a shape sample
  instead of a full bundle.
- Use `skills-reference/` and `superpowers-reference/` when you want lineage
  and frozen bodies.

## `integration-reference/`

The richest staging bundle.

It holds historical integration material such as agents, commands, docs,
manifests, exports, plans, inventories, and source notes.

Use this when you want the broadest historical picture and the most complete
bridge memory.

## `references/`

The compact summary layer.

It is smaller and quicker to scan than the bigger staging bundle.

Use this when you want the short version of the story before opening the bigger
reference trees.

## `agent-reference/`

A small agent-pattern snapshot set.

Useful when comparing normalized agent shapes.

Use this when you want the compact agent sample rack rather than the full
historical bundle.

## `hook-references/`

A hook-pattern snapshot set.

Useful when comparing hook systems or imported automation patterns.

## `workflow-reference/`

Workflow-pattern snapshots.

Useful for comparing routing logic and process shapes.

Use this when you want to compare workflow shape without opening the entire
integration bundle.

## `skills-reference/`

A frozen skill archive.

It preserves removed or reference-only skill bodies.

Use this when you want to inspect a skill body without reactivating it.

## `superpowers-reference/`

The upstream lineage bundle.

This shows where the `sp-*` workflow family and related process patterns came
from.

Use this when you want to trace process skills back to their source lineage.

## `code-review/` and `coderabbit/`

Review workflow references.

Useful when review behavior is the thing being studied or imported.

## `context7/`

A small MCP wiring example.

Useful as a configuration snippet, not as a core runtime layer.

## `insights/`

Rendered analysis outputs.

Useful as examples of report shape and historical analysis.

## `integrations/`

Packaged integration material.

This is closer to a bridge or adapter layer than a pure reference archive.

## Example

If you are trying to understand why `sp-brainstorming` exists, compare:

1. `superpowers-reference/`
2. `workflow-reference/`
3. `skills-reference/reference-only-20260419/`
4. the live `skills/` surface

If you are trying to understand a bridge or adapter pattern, compare:

1. `integration-reference/`
2. `references/`
3. `integrations/`

## Common Reference Patterns

### Compare

Compare a live surface against its reference counterpart when you want to see
what changed and what stayed the same.

### Freeze

Freeze a removed body in `skills-reference/` when you want to keep it for
inspection without reactivating it.

### Trace

Trace a live pattern back through `integration-reference/` or
`superpowers-reference/` when you need provenance.
