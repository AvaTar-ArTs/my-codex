# Top-Level Files

These are the root files in `.codex` that shape the runtime, the bridge, or the
supporting records.

If you want the shortest path to understanding the whole runtime, start here
after the book home and atlas home.

## How To Use This Chapter

- Read `README.md`, `AGENTS.md`, and the bridge docs first.
- Read `config.toml` and the state files when you want to know what is live.
- Read the inventories and manifests when you want to know what was changed.
- Read the backup files when you need the before-state.

## Core Orientation Files

- `README.md` - top-level runtime overview
- `AGENTS.md` - local operating notes and naming guidance
- `ecosystem-bridge.md` - cross-ecosystem bridge notes
- `ecosystem-runtime-bridge.md` - runtime bridge notes
- `my-supremepowers-import-shortlist.md` - upstream import shortlist

## Runtime State And Identity

- `config.toml` - main runtime configuration
- `auth.json` - authentication state
- `hooks.json` - hook configuration state
- `models_cache.json` - cached model metadata
- `version.json` - version metadata
- `.personality_migration` - migration marker
- `installation_id` - installation identity marker
- `history.jsonl` - session history
- `session_index.jsonl` - session index

## Backups And Snapshots

- `config.toml.backup-before-disable-greptile-20260419`
- `config.toml.backup-before-home-trust-removal-20260419`
- `logs_2.sqlite`, `logs_2.sqlite-shm`, `logs_2.sqlite-wal`
- `state_5.sqlite`, `state_5.sqlite-shm`, `state_5.sqlite-wal`

## Inventory And Comparison Files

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
- `superpowers`

## Example

If you want to understand the current runtime from the root outward, read:

1. `README.md`
2. `AGENTS.md`
3. `ecosystem-bridge.md`
4. `config.toml`
5. `history.jsonl`

## Common Top-Level File Patterns

### Orient

Use the runtime overview and bridge notes to understand what belongs in active
Codex behavior.

### Verify

Use config, hook, and state files to check what the runtime is actually doing.

### Prove

Use inventories, manifests, and backups to prove that a cleanup or rename was
intentional.
