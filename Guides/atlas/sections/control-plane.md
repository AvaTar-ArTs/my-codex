# Control Plane Surfaces

These are the surfaces that make `.codex` behave like a runtime instead of a
plain folder tree.

They are the parts you usually touch when you want Codex to do something:

- start a workflow,
- choose a role,
- wrap work in a command,
- react to an event,
- or validate behavior automatically.

## How The Control Plane Works

```mermaid
flowchart TD
  U[User request] --> B[Bootstrap and policy]
  B --> A[Agent selection]
  B --> C[Command selection]
  A --> S[Skills]
  C --> S
  S --> H[Hooks]
  S --> P[Plugins]
  H --> V[Validation or automation]
  P --> M[Packaged extensions]
```

The important idea is that the control plane is not one folder.
It is the coordination layer made up of several surfaces working together.

## `agents/`

Live agent definitions.

They shape roles like planning, review, sorting, and ecosystem engineering.

Use agents when you want a specific behavioral stance or interface.

## `commands/`

Live command wrappers.

They expose workflows as easy-to-invoke entrypoints.

Use commands when you want an explicit way to start a task.

## `commit-commands/`

Commit-oriented command wrappers.

They are narrower than the general command set and tend to focus on commit or
branch workflow steps.

Use these when the work is specifically tied to commits or branch finalization.

## `hooks/`

Live hook scripts and wrappers.

They automate or validate behavior at session or tool boundaries.

Use hooks when you want the runtime to respond automatically.

## `plugins/`

Installed plugin surfaces.

They can bundle skills, commands, agents, hooks, and plugin metadata.

Use plugins when you want a packaged extension surface.

## `scripts/`

Helper scripts for Codex workflows.

These are utility executables and glue logic, not the same thing as skills.

Use scripts when the task is procedural rather than behavioral.

## `rules/`

Rule definitions for event or automation behavior.

These usually govern when things should happen.

Use rules when you want event or pattern-based triggering.

## `tests/`

Focused validation helpers.

They show how the ecosystem expects its workflow or integration behavior to be
proven.

Use tests when you need verification rather than description.

## `plans/`

Durable planning artifacts.

These are the notes or work plans that give implementation a shape.

Use plans when a task needs a durable execution path.

## `docs/`

Durable Codex notes, changelogs, and long-form operational docs.

This is where the ecosystem writes itself down.

Use docs when the runtime should remember, explain, or document itself.

## Common Control-Plane Patterns

### Pattern 1: Start A Task Correctly

1. `using-superpowers`
2. `workflow-bootstrap`
3. the narrowest matching skill
4. the matching agent or command
5. optional hooks or plugins
6. verification

### Pattern 2: Review Or Debug

1. choose the review or debugging skill
2. route through the matching command or agent
3. gather evidence
4. apply focused changes
5. verify the result

### Pattern 3: Package A New Capability

1. design the behavior
2. write or adapt the skill
3. shape the agent or command
4. add hooks or plugin packaging if needed
5. document the result in `docs/`
