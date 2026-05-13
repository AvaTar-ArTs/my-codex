# Artifacts And Inventories

These are the support files that document the ecosystem itself.

If you are trying to answer “what is the root of this runtime and how is it
recorded?”, this is the chapter to read.

## How To Use This Chapter

- Use `README.md`, `AGENTS.md`, and the bridge docs as orientation files.
- Use `config.toml`, `hooks.json`, and `models_cache.json` when you want
  runtime settings.
- Use `history.jsonl` and `session_index.jsonl` when you want chronological
  records.
- Use the CSV and JSON artifacts when you want inventories and comparisons.

## `config.toml`

The main Codex configuration file.

This is where runtime settings and trust-related configuration live.

## `history.jsonl`

Append-only session history.

Useful for reviewing what happened over time.

## `session_index.jsonl`

Session index metadata.

Usually used to find or summarize session history quickly.

## `AGENTS.md`

The top-level Codex operating notes.

This is one of the first files a session should consult.

## `ecosystem-bridge.md`

The bridge note from upstream control planes into `.codex`.

It describes what to reuse and what to keep separate.

## `ecosystem-runtime-bridge.md`

The runtime-focused bridge note.

This is the more direct runtime counterpart to the broader ecosystem bridge.

## `my-supremepowers-import-shortlist.md`

A shortlist of useful upstream material from `my-supremepowers`.

This is the import guide for future ecosystem promotion.

## `README.md`

The Codex runtime overview.

This is the main top-level orientation file for the active runtime.

## `auth.json`

Authentication state.

Treat this as sensitive runtime data, not documentation.

## `external_agent_session_imports.json`

Imports or records related to external agent sessions.

Useful for tracing where outside sessions were folded into this runtime.

## `hooks.json`

Hook configuration state.

This records how the hook layer is wired.

## `models_cache.json`

Cached model metadata.

Useful for performance and model selection context.

## `version.json`

Version metadata for the Codex runtime.

Useful when confirming the active surface version.

## `.personality_migration`

Migration marker for personality or runtime changes.

A small but meaningful provenance artifact.

## `config.toml.backup-before-disable-greptile-20260419`

Configuration backup before a Greptile-related change.

Useful as a before-state snapshot.

## `config.toml.backup-before-home-trust-removal-20260419`

Configuration backup before removing home trust.

Useful as another before-state snapshot.

## `installation_id`

Installation identity marker.

Usually a small runtime identity artifact.

## `logs_2.sqlite`, `logs_2.sqlite-shm`, `logs_2.sqlite-wal`

Log database and its SQLite sidecar files.

These record runtime activity and should be treated as state, not docs.

## `state_5.sqlite`, `state_5.sqlite-shm`, `state_5.sqlite-wal`

State database and its SQLite sidecar files.

These are runtime state records, not part of the behavior layer.

## Inventory and cleanup CSVs

These files document scans, comparisons, and cleanup passes:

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

These are useful as evidence and navigation aids, not as runtime behavior.

## Example

If you want to explain a cleanup decision, the usual trail is:

1. `all_scan.csv` for the inventory
2. a cleanup manifest for the action taken
3. `README.md` or `AGENTS.md` for the runtime explanation
4. `archives/` if a preserved copy matters

## Common Artifact Patterns

### Orient

Read the top-level docs first when you need to understand how the runtime is
structured.

### Inspect

Inspect configuration and state files when you need to confirm the live runtime
shape.

### Audit

Use the inventory files when you want evidence for cleanup, comparison, or
surface mapping.
