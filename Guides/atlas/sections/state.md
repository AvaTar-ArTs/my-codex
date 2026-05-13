# State And Provenance

These surfaces are the memory of the ecosystem.

They preserve what happened, what was compared, and what was left behind.

If you are trying to answer “what was true before, and why does this exist
now?”, this is the chapter to read.

## How To Use This Chapter

- Use `archives/` when you want historical payloads or cleanup evidence.
- Use `manifests/` when you want import or comparison notes.
- Use `vendor_imports/` when you want a cached upstream comparison base.
- Use `memories/`, `sessions/`, and `shell_snapshots/` when you want runtime
  history rather than design intent.

## `archives/`

The bulk historical archive.

This is where large preserved payloads, cleanup evidence, and historical state
bundles live.

## `manifests/`

Provenance and comparison notes.

These files explain what was imported, renamed, pruned, or kept.

## `vendor_imports/`

Cached upstream checkout material.

Useful when you need source material for comparison, but not the live truth.

## `memories/`

Append-only memory and rollout records.

Useful for tracking prior runs, guidance, and investigation context.

## `sessions/`

Session history and related state.

This tends to hold chronological records of what the runtime did.

## `shell_snapshots/`

Snapshots of shell state or environment captures.

Useful when you need to reconstruct a prior shell context.

## `log/`

Log records and related state.

This is a low-level history surface, not a behavior surface.

## `cache/`

Cached app or connector material.

Useful for speed, not for source-of-truth decisions.

## `tmp/`

Temporary scratch material.

Useful for staging and should generally stay disposable.

## `.tmp/`

Additional temporary staging material.

Treat it like scratch space unless a specific subtree is promoted.

## Example

If you need to explain why a file moved or disappeared, look at:

1. `manifests/` for the comparison note
2. `archives/` for the preserved before-state
3. `sessions/` or `history.jsonl` for the runtime trace

## Common State Patterns

### Before And After

Use backup files and manifests together when you want to show the state before
and after a cleanup or rename.

### Reconstruct

Use session history, logs, and shell snapshots when you need to reconstruct a
previous workflow.

### Compare

Use vendor imports and archives when you need a comparison base that should not
be mistaken for active runtime.
