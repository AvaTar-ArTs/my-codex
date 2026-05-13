# `superpowers`

## What It Is
Symlink bridge to the upstream superpowers workspace.

## Why It Matters
It gives the local Codex surface a pointer to the upstream lineage without duplicating that tree.

## What To Notice
- The key detail is the target path, not the fact that it appears as a local file name.
- If the symlink target is missing or broken, the docs should treat it as a bridge problem, not a content problem.
- This is a lineage marker for the `sp-*` workflow family.

## When To Use It
Use it when you need to explain where the superpowers lineage comes from or why the bridge exists at all.

## Example
Before assuming the upstream tree is local, follow the symlink and verify the target exists.

## Related Surfaces
- ../sections/reference.md
- ../sections/state.md
- ../README.md
- ../directories/superpowers-reference.md
