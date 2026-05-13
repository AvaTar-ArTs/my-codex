# `state_5.sqlite-shm`

## What It Is
SQLite-backed state store and sidecar files.

## Why It Matters
They hold local state that the runtime can read back later, along with the lock and write-ahead pieces that accompany SQLite.

## What To Notice
- The `.sqlite` file is the primary artifact; the `-shm` and `-wal` files are operational companions.
- These files are best treated as state evidence, not as hand-edited docs.
- If you are comparing runs, keep the trio together.

## When To Use It
Use it when you need to inspect or explain local runtime state or log persistence.

## Example
If the state looks wrong, inspect the main database and remember the `-shm` and `-wal` files are part of the same story.

## Related Surfaces
- ../sections/state.md
- ../sections/artifacts.md
- ../README.md
