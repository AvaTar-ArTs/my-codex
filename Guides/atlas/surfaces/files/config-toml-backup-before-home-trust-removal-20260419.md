# `config.toml.backup-before-home-trust-removal-20260419`

## What It Is
Configuration backup captured before the home trust removal pass.

## Why It Matters
It preserves the earlier trust state so you can understand what was removed from the live setup.

## What To Notice
- Backup filenames tell you exactly which state change they guarded.
- These are restore aids and comparison anchors, not the live config itself.
- Keep them with the other provenance files so the change history stays readable.

## When To Use It
Use it only when you need a before/after comparison or a recovery anchor for config work.

## Example
Use this snapshot to confirm what the home trust boundary looked like before the cleanup.

## Related Surfaces
- ../config-toml.md
- ../sections/state.md
- ../sections/artifacts.md
- ../README.md
