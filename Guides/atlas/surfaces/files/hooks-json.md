# `hooks.json`

## What It Is
Hook registry and wiring state.

## Why It Matters
This file tells you which hooks are known to the runtime and how event-driven behavior is assembled.

## What To Notice
- The file matters because hooks can change how tools fire, validate, or block work.
- It pairs with the hook implementation files and the hook-development skill.
- If the registry is stale, the live behavior can drift from the docs.

## When To Use It
Use it when you are checking hook wiring, enabling a new event path, or auditing runtime automation.

## Example
Before trusting a new hook, confirm the registry entry matches the hook file and the docs note.

## Related Surfaces
- ../sections/control-plane.md
- ../sections/reference.md
- ../hooks/README.md
- ../README.md
