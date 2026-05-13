# Import Exclusions

Date: 2026-05-12

This file records source-side exclusions that should stay out of active Codex
runtime material.

## Excluded Runtime And State

- project histories
- session transcripts
- generated reports and indexes
- temp and debug trees
- conversation databases
- other runtime state that is sensitive, transient, or non-reusable

## Excluded Credentials And Identity Files

- credential files
- auth/token files
- runtime settings files
- installation IDs and similar local state

## Excluded Or Quarantined Hook Behavior

Hook material stays reference-only until each command is reviewed for writes,
network access, and side effects.

## Imported With Caution

Service integration docs are references only unless the user explicitly asks to
configure that service in the live runtime.
