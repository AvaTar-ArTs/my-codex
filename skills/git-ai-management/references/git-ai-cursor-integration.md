# Git AI Cursor Integration Notes

This reference captures the Cursor-facing integration pattern for Git AI tracking.

Use this pattern when:

- file edits should create checkpoints automatically
- prompt submission should be logged or tracked
- attribution must follow Cursor activity across a project

Important checks:

- verify the hook command path before enabling it
- confirm the local Git AI tool exists in the expected location
- keep hook behavior conservative and recoverable
