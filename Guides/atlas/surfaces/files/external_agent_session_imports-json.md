# `external_agent_session_imports.json`

## What It Is
Registry of imported sessions from external agent surfaces.

## Why It Matters
It explains where outside conversations or sessions were brought into the local Codex home.

## What To Notice
- This is lineage data, not active agent logic.
- It helps explain why a session appears in the local control plane even though it began elsewhere.
- It pairs naturally with the bridge docs and the historical manifest files.

## When To Use It
Use it when you need to trace imported sessions or explain an external-session handoff.

## Example
If a rollout appears to have come from another agent family, check this registry before assuming it was local-only.

## Related Surfaces
- ../sections/state.md
- ../sections/reference.md
- ../README.md
- ../sections/artifacts.md
