# `session_index.jsonl`

## What It Is
Lookup index for session summaries and session identifiers.

## Why It Matters
It gives you a faster way to navigate the larger history trail without reading every event line.

## What To Notice
- This is an index, so it complements `history.jsonl` rather than replacing it.
- Use it to jump from a session id to the more detailed summary or rollout evidence.
- It is most useful when you already know the turn or rollout you want to inspect.

## When To Use It
Use it when you need to locate a specific session or find the matching summary path.

## Example
When a prior cleanup matters, look up the session id here and then open the matching rollout summary.

## Related Surfaces
- ../sections/state.md
- ../sections/artifacts.md
- ../history-jsonl.md
- ../README.md
