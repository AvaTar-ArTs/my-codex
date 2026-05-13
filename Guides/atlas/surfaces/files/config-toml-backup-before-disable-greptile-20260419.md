# `config.toml.backup-before-disable-greptile-20260419`

## What It Is
Configuration backup captured before the greptile disable pass.

## Why It Matters
It preserves the previous settings so you can compare before and after the trust/routing change.

## What To Notice
- Backup filenames tell you exactly which state change they guarded.
- These are restore aids and comparison anchors, not the live config itself.
- Keep them with the other provenance files so the change history stays readable.

## When To Use It
Use it only when you need a before/after comparison or a recovery anchor for config work.

## Example
Use this snapshot to see what changed when greptile was disabled.

## Related Surfaces
- ../config-toml.md
- ../sections/state.md
- ../sections/artifacts.md
- ../README.md
