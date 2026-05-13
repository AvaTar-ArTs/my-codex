# `logs_2.sqlite-shm`

## What It Is
SQLite-backed runtime logs and sidecar files.

## Why It Matters
They capture local runtime activity in a structured database format that is more reliable than ad hoc text logs.

## What To Notice
- The `.sqlite` file is the primary artifact; the `-shm` and `-wal` files are operational companions.
- These files are best treated as state evidence, not as hand-edited docs.
- If you are comparing runs, keep the trio together.

## When To Use It
Use it when you need to inspect or explain local runtime state or log persistence.

## Example
If you need to inspect the log database, open the main `.sqlite` first and treat the `-shm` and `-wal` files as companions.

## Related Surfaces
- ../sections/state.md
- ../sections/artifacts.md
- ../README.md
