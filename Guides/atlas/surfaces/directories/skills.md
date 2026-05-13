# `skills/`

Count: 328 items in the latest surface scan.

## What It Is

Live Codex skills that encode repeatable behavior.

## How To Think About It

The reusable behavior library.

Skills are what make Codex remember how to behave across requests.

## What This Surface Connects To

- [agents/](agents.md) for shaped roles that may invoke skills
- [commands/](commands.md) for explicit workflow entrypoints
- [reference surfaces](../reference.md) for lineage and frozen bodies

## What To Notice

- Process skills like `sp-brainstorming`, `sp-writing-plans`, and
  `sp-executing-plans` govern how work starts and proceeds.
- Builder skills like `skill-development`, `skill-installer`, and
  `plugin-structure` help you grow the ecosystem itself.
- Utility skills like `codex-md-improve`, `claude-md-improver`, and
  `session-report` support the surrounding workflow.
- `superpowers-reference/` explains why the `sp-*` process family exists.

## When To Use It

Use this page when you need the actual behavior layer that sits underneath a
command or agent.

## Example

If the task is "brainstorm a feature," the likely path is:

1. `using-superpowers`
2. `workflow-bootstrap`
3. `sp-brainstorming`
4. `sp-writing-plans` if the idea becomes concrete

## Related Surfaces

- [agents/](agents.md)
- [commands/](commands.md)
- [superpowers-reference/](superpowers-reference.md)
- [skills-reference/](skills-reference.md)
