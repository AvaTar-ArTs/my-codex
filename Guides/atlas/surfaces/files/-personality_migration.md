# `.personality_migration`

## What It Is
Migration marker for the personality/control-plane transition.

## Why It Matters
It signals that a surface-level behavioral change happened and should be treated as provenance, not runtime logic.

## What To Notice
- This is a marker file, so the important thing is what it marks rather than what it contains.
- It helps explain why the home surface changed shape across runs.
- Keep it with the other state and history artifacts when tracing evolution.

## When To Use It
Use it when you are reconstructing the timeline of a control-plane migration.

## Example
If a session behaves differently after a transition, check whether this marker lines up with the change point.

## Related Surfaces
- ../sections/state.md
- ../sections/artifacts.md
- ../README.md
