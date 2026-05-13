# Integration Staging Area Date: 2026-04-19 This directory stages reusable material adapted from `/Users/steven/.codex` for Codex. It is intentionally split between active Codex skills and reference-only material. ## Active Codex Imports skills were imported into `/Users/steven/.codex/skills` with a `` prefix to avoid collisions with existing Codex and system skills. Current active skill imports: 59 Examples: - `agent-development`
- `command-development`
- `hook-development`
- `mcp-integration`
- `plugin-structure`
- `superpowers-systematic-debugging`
- `superpowers-writing-plans`
- `superpowers-verification-before-completion` ## Reference-Only Imports Reference material lives under this staging directory and is not automatically activated: - `agents/`: 20 authored agent definitions.
- `commands/`: 3 command definitions.
- `commit-commands/`: imported commit command references.
- `agents/`: 4 agent TOML definitions.
- `workflows/`: 9 workflow TOML definitions.
- `hook-references/`: hook systems copied for review, not execution.
- `integrations/`: integration packages such as Supremepower.
- `code-review/` and `coderabbit/`: review workflow references.
- `context7/`: Context7 reference package.
- `docs/`, `plans/`, `rules/`, `templates/`, and `references/`: documentation and operating material. ## Activation Rules - Skills in `/Users/steven/.codex/skills/*` can be used by future Codex sessions.
- Hooks are reference-only until reviewed and manually enabled.
- Agents are reference-only until converted into a Codex-supported form.
- agents and workflows are reference-only until their runtime assumptions are reviewed.
- Channel configuration skills may mention tokens or `.env` files as examples; do not store credentials unless the user explicitly asks and the target file is appropriate. ## Exclusions The import did not copy git internals, history, runtime logs, projects, todos, temporary files, conversation databases, or credential files. See `manifests/EXCLUSIONS.md`. ## Next Setup Steps 1. Review duplicate `*` skills against existing Codex skills and remove lower-quality imports.
2. Normalize agent definitions into a Codex-friendly registry.
3. Audit hook references before any activation.
4. Promote only the best command and workflow patterns into active Codex instructions.
