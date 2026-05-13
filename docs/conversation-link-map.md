# Conversation Link Map

This file is the lightweight graph of the ideas we keep reusing across the Codex bridge.
It exists so the current authority model, workflow order, and surface relationships stay easy to rediscover.

## How to read this map

- **Node**: a stable concept, surface, or rule we refer to often.
- **Edge**: a relationship between two nodes, usually “feeds”, “uses”, “routes to”, or “documents”.
- **When to surface**: when this idea should come back into scope during a session.

## Core nodes

| Node | What it is | When to surface |
|---|---|---|
| `~/.codex/` | Live Codex runtime surface | When the task changes live skills, agents, commands, hooks, docs, rules, or guides |
| `/Users/steven/my-supremepowers` | Upstream source tree | When the task needs richer logic, workflow shape, or governance patterns to adapt into Codex |
| `~/.claude` | Claude-side runtime and memory surface | When the task is about Claude memory, Claude-only docs, or Claude-specific improvers |
| `~/.cursor` | Cursor-side ecosystem surface | When cross-host translation or Cursor-specific patterns matter |
| `~/.gemini` | Gemini-side ecosystem surface | When a capability needs to be compared or translated across hosts |
| `~/.qwen` | Historical/reference ecosystem surface | When lineage, old adapters, or prior imports matter |
| `sp-*` skills | Codex workflow chain | When brainstorming, planning, TDD, execution, review, or verification is needed |
| `codex-md-improve` | Broad Codex guidance improver | When live `.codex` docs, rules, agents, skills, or commands need to be tightened |
| `claude-md-improver` | Claude memory improver | When `CLAUDE.md` files or Claude-specific project memory need maintenance |
| `docs/SOURCE_OF_TRUTH_AND_LAYERS.md` | Authority and layer rulebook | When deciding what is live, upstream, adjacent, or historical |
| `rules/ecosystem-authority.mdc` | Runtime authority rule | When choosing which surface should own a behavior or edit |
| `rules/cross-agent-integration.mdc` | Translation rule | When adapting workflows or rules from one ecosystem into another |
| `Guides/` | Human-readable docs site | When the user wants walkthroughs, diagrams, or a docs-site style explanation |

## Key edges

```mermaid
graph TD
    SUP[my-supremepowers]
    COD[.codex runtime]
    CLA[.claude]
    CUR[.cursor]
    GEM[.gemini]
    QWN[.qwen]

    SUP -->|source for workflow logic| COD
    SUP -->|source for rule patterns| COD
    COD -->|workflow chain| SP[sp-* skills]
    COD -->|broad improver| CMI[codex-md-improve]
    CLA -->|Claude memory maintenance| CLI[claude-md-improver]
    CUR -->|cross-host translation| COD
    GEM -->|cross-host translation| COD
    QWN -->|historical lineage| COD
    COD -->|explained in| GUIDE[Guides/]
    COD -->|codified in| LCM[docs/learned-context.md]
    COD -->|mapped by| CLM[docs/conversation-link-map.md]
    COD -->|governed by| SOF[docs/SOURCE_OF_TRUTH_AND_LAYERS.md]
```

## Edge glossary

- `my-supremepowers -> .codex`: upstream behavior gets adapted into the live Codex surface.
- `.codex -> sp-* skills`: the workflow chain is the operational path for planning, execution, and verification.
- `.codex -> codex-md-improve`: live docs, rules, agents, skills, and commands get improved from within the Codex ecosystem.
- `.claude -> claude-md-improver`: Claude memory files get improved with a Claude-specific lens.
- `adjacent ecosystems -> .codex`: host-specific ideas are translated, not mirrored.
- `.codex -> Guides/`: the docs site explains the structure in walkthrough form.

## What to keep in view

When a task touches multiple layers, keep these questions in order:

1. Is this live Codex behavior?
2. Is there richer upstream logic in `my-supremepowers`?
3. Is the target actually Claude, Cursor, Gemini, or Qwen instead?
4. Is this a reference/history artifact that should stay separate?

If the answer changes across layers, document the bridge rather than blending the layers together.
