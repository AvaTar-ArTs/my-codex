# `config.toml`

## What It Is
Live configuration file for the Codex runtime.

## Why It Matters
This is where model selection, trust, hooks, and other runtime behavior are normally steered.

## What To Notice
- Small edits here can change how the whole home-level control plane behaves.
- Backup copies nearby exist for a reason; compare before changing trust or routing.
- This belongs with the live bridge docs and the state/provenance chapter.

## When To Use It
Use it whenever you need to inspect or change runtime behavior, trust, or model routing.

## Example
Before changing a trust boundary, compare this file against the backup snapshots and the bridge notes.

## Related Surfaces
- ../sections/control-plane.md
- ../sections/state.md
- ../sections/artifacts.md
- ../README.md
