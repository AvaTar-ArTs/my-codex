# `integration-all_scan.csv`

## What It Is
Inventory CSV for the merged integration surface.

## Why It Matters
It captures the imported bridge bundle after the qwen/qodo merge work and helps explain the shape of that integration layer.

## What To Notice
- It is scoped to the integration bundle, so it should be read as a partial map rather than the whole home.
- Use it to compare the imported surface against the live runtime or the upstream source tree.
- It is especially useful when you want to verify the merge outcome.

## When To Use It
Use it when you need to understand the integration bundle on its own or compare it with the main inventory.

## Example
If the integration surface feels too noisy, open this CSV before deciding what to fold into live `.codex`.

## Related Surfaces
- ../sections/artifacts.md
- ../sections/state.md
- ../sections/top-level-files.md
- ../README.md
