# Governance And Layers

This chapter explains where live Codex behavior should be authored, where upstream behavior should be adapted from, and where historical or generated material belongs instead.

## How To Use This Chapter

Read this when you are deciding whether a change belongs in:

- live `.codex`
- `/Users/steven/my-supremepowers`
- one of the adjacent ecosystems
- a reference or archive layer

## The Authority Ladder

```mermaid
flowchart TD
    A[Live Codex runtime] --> B[Upstream source tree]
    B --> C[Adjacent ecosystems]
    C --> D[Reference / archive / generated layers]
```

### 1. Live Codex Runtime

This is the active surface under `~/.codex/`.

It includes:

- `skills/`
- `agents/`
- `commands/`
- `hooks/`
- `scripts/`
- `docs/`
- `rules/`
- `plugins/`

If the change should affect what Codex does today, it belongs here first.

### 2. Upstream Source Tree

The upstream source tree is `/Users/steven/my-supremepowers`.

Use it to borrow:

- workflow logic
- authority maps
- cross-host translation patterns
- capability and naming models

Do not treat it as a second live runtime. Treat it as the source you translate from.

### 3. Adjacent Ecosystems

The adjacent homes are:

- `/Users/steven/.claude`
- `/Users/steven/.cursor`
- `/Users/steven/.gemini`
- `/Users/steven/.qwen`

They are useful for comparison and adaptation, especially when you want a stronger workflow shape, a clearer naming convention, or a different host rendering.

### 4. Reference And History

The reference, archive, and generated layers are there to explain where things came from:

- `archives/`
- `manifests/`
- `vendor_imports/`
- inventories
- exports
- cleanup manifests

These are valuable evidence, but they are not the live runtime.

## What The Imported Logic Means

The upstream `my-supremepowers` docs contribute four practical ideas:

1. **Canonical authoring surfaces first**  
   Behavior should be authored once, then adapted.

2. **Downstream packaging is not canon**  
   Bundles and host-specific wrappers should not quietly redefine behavior.

3. **Reference trees are for comparison**  
   They should explain, sample, or preserve, not silently govern.

4. **Generated state is evidence**  
   Inventories, manifests, and cleanup logs help prove what changed, but they are not the behavior source.

## Workflow Order

```mermaid
flowchart LR
    A[Brainstorm] --> B[Plan]
    B --> C[Test first]
    C --> D[Execute]
    D --> E[Review]
    E --> F[Verify]
```

Use the live skill chain to make this concrete:

- `sp-brainstorming`
- `sp-writing-plans`
- `sp-test-driven-development`
- `sp-executing-plans`
- `sp-requesting-code-review`
- `sp-receiving-code-review`
- `sp-verification-before-completion`

## Cross-Host Translation Rule

When a capability looks useful outside Codex:

1. extract the stable behavior,
2. strip host-specific file paths,
3. translate the trigger and contract,
4. write the adapted target,
5. verify the new surface still behaves the same.

## When To Keep Something Out Of Live Codex

Keep it out if it is:

- a cache
- a session log
- a credential
- a debug dump
- an archive snapshot
- a generated comparison file that has no runtime role

## Related Surfaces

- [Source of Truth and Layers](/Users/steven/.codex/docs/SOURCE_OF_TRUTH_AND_LAYERS.md)
- [Ecosystem Authority](/Users/steven/.codex/rules/ecosystem-authority.mdc)
- [Cross-Agent Integration](/Users/steven/.codex/rules/cross-agent-integration.mdc)
- [Superpowers Bridge](/Users/steven/.codex/rules/superpowers.mdc)

