# `auth.json`

## What It Is
Authentication and access state for the local Codex install.

## Why It Matters
It is sensitive runtime material and helps define which account or session can actually use the ecosystem.

## What To Notice
- Treat it as state, not as something to rewrite casually.
- If this changes unexpectedly, it can affect sign-in or tool access behavior.
- It belongs with the other root-level runtime artifacts, not the reference shelves.

## When To Use It
Use it only when you need to inspect or verify the local auth state.

## Example
If a session cannot reach a tool surface, confirm the auth file is still valid before chasing deeper causes.

## Related Surfaces
- ../sections/state.md
- ../sections/artifacts.md
- ../README.md
