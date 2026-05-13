# Codex Surface Atlas

This chapter documents the live `.codex` ecosystem as a readable surface map.

It is meant to answer a simple question:

> What is each folder or file for, and how should I think about it?

The atlas groups the surfaces by function so the tree feels more like a docs
site than a raw directory listing.

## Dependency Ladder

```mermaid
flowchart TD
  U[User request] --> CP[Control plane]
  CP --> REF[Reference surfaces]
  REF --> STATE[State and provenance]
  STATE --> ART[Artifacts and inventories]
  ART --> FILES[Top-level files]
```

## Read This In Order

1. [Control Plane Surfaces](sections/control-plane.md)
2. [Governance And Layers](sections/governance.md)
3. [Reference Surfaces](sections/reference.md)
4. [State And Provenance](sections/state.md)
5. [Artifacts And Inventories](sections/artifacts.md)
6. [Top-Level Files](sections/top-level-files.md)
7. [Surface Catalog](surfaces/README.md)

## What This Atlas Covers

This atlas covers the exact surfaces you listed:

- `agent-reference/`
- `agents/`
- `archives/`
- `cache/`
- `code-review/`
- `coderabbit/`
- `commands/`
- `commit-commands/`
- `context7/`
- `docs/`
- `hook-references/`
- `hooks/`
- `insights/`
- `integration-reference/`
- `integrations/`
- `log/`
- `manifests/`
- `memories/`
- `plans/`
- `plugins/`
- `references/`
- `rules/`
- `scripts/`
- `sessions/`
- `shell_snapshots/`
- `skills/`
- `skills-reference/`
- `skills-reference/reference-only-20260419/`
- `styles/`
- `superpowers-reference/`
- `templates/`
- `tests/`
- `tmp/`
- `vendor_imports/`
- `workflow-reference/`
- `config.toml`
- `history.jsonl`
- `session_index.jsonl`
- `AGENTS.md`
- `ecosystem-bridge.md`
- `ecosystem-runtime-bridge.md`
- `my-supremepowers-import-shortlist.md`
- `README.md`
- `auth.json`
- `external_agent_session_imports.json`
- `hooks.json`
- `models_cache.json`
- `version.json`
- `.personality_migration`
- `config.toml.backup-before-disable-greptile-20260419`
- `config.toml.backup-before-home-trust-removal-20260419`
- `installation_id`
- `logs_2.sqlite`
- `logs_2.sqlite-shm`
- `logs_2.sqlite-wal`
- `state_5.sqlite`
- `state_5.sqlite-shm`
- `state_5.sqlite-wal`
- `all_scan.csv`
- `cleanup-manifest-20260512-dsstore-archives.csv`
- `cleanup-manifest-20260512-dsstore.csv`
- `cleanup-manifest-20260512-node_modules.csv`
- `cleanup-manifest-20260512-qwen-qodo-binary-removals.csv`
- `cleanup-manifest-20260512-qwen-qodo-scrub-2.csv`
- `cleanup-manifest-20260512-qwen-qodo-scrub-3.csv`
- `cleanup-manifest-20260512-qwen-qodo-scrub-4.csv`
- `cleanup-manifest-20260512-qwen-qodo-scrub-5.csv`
- `cleanup-manifest-20260512-venv-dsstore.csv`
- `enriched-integration.csv`
- `integration-all_scan.csv`
- `superpowers/`

## Quick Reading Rule

- If you want to understand what Codex can do right now, read control-plane
  surfaces first.
- If you want to understand where behaviors came from, read the reference
  surfaces.
- If you want to understand history or cleanup evidence, read the state and
  artifact pages.
- If you want a one-page-per-surface catalog, open the Surface Catalog.
