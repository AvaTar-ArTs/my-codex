# `agents/`

Count: 76 items in the latest surface scan.

## What It Is

Live agent definitions that shape the roles Codex can assume.

## How To Think About It

Role cards for the control plane.

Agents usually sit between a user request and the skill or command that does
the work.

## What This Surface Connects To

- [commands/](commands.md) for explicit entrypoints
- [skills/](skills.md) for the behavior layer underneath the agent
- [integration-reference/](integration-reference.md) for older agent shapes

## What To Notice

- Use `ask.toml` when you want a read-only helper stance.
- Use `plan.toml` when you want structured planning.
- Use `review.toml` when you want a review stance.
- Use `sorty.toml` when you want organization and cleanup help.
- Use `ecosystem-dev.toml` when you want broader ecosystem engineering.
- Use `capability-atlas.toml` when you are mapping capabilities across hosts.

## When To Use It

Use this page when you need to pick the right role before work starts or when
you want to compare live agents against historical agent patterns.

## Example

If the task is "review these changes," the likely path is:

1. `sp-requesting-code-review`
2. `review.toml`
3. `sp-receiving-code-review`
4. `sp-verification-before-completion`

## Related Surfaces

- [commands/](commands.md)
- [skills/](skills.md)
- [agent-reference/](agent-reference.md)
- [integration-reference/](integration-reference.md)
