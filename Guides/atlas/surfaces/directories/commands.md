# `commands/`

Count: 10 items in the latest surface scan.

## What It Is

Live command wrappers that expose workflows as entrypoints.

## How To Think About It

Workflow launch buttons.

Commands are the explicit shape of a task.

## What This Surface Connects To

- [agents/](agents.md) for the role that might sit behind a command
- [skills/](skills.md) for the behavior that the command should trigger
- [integration-reference/](integration-reference.md) for older command shapes

## What To Notice

- `brainstorm.md` is the entrypoint for exploration and design thinking.
- `write-plan.md` starts the planning flow.
- `execute-plan.md` starts the implementation flow.
- `unit-test.md` starts the testing flow.
- `peer-review.md`, `review-committed.md`, and `review-uncommitted.md` start
  review-oriented workflows.
- `docs.md` and `cleanup.md` support documentation and maintenance work.

## When To Use It

Use this page when you need to start a workflow explicitly and want the command
name to make that shape obvious.

## Example

If the task is "plan this implementation," the likely path is:

1. `using-superpowers`
2. `workflow-bootstrap`
3. `sp-writing-plans`
4. `write-plan.md`

## Related Surfaces

- [agents/](agents.md)
- [skills/](skills.md)
- [integration-reference/](integration-reference.md)
