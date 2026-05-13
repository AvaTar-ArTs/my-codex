# Invoke Index by Type Date: 2026-04-16 Purpose: provide the quick roster by artifact type so can discover what to run without re-deriving the ecosystem map. ## Use This When - You need a type-based inventory instead of a goal-based trigger.
- You are adding a new skill, agent, script, command, hook, or workflow.
- You need to decide whether something is canonical authoring, adaptation, runtime behavior, or archive material. ## Canonical Rule For active runtime behavior, author first in `~/.codex/superpowers/skills/`, then keep runtime surfaces aligned (`~/.codex/skills/`, `~/.codex/integrations/supremepower/` as needed). ## Skills Primary path: `~/.codex/skills/` Current count: 59 skill directories. Major groups:
- Superpowers adapters: `superpowers-*` plus `systematic-debugging`
- ToolUniverse/science: `tooluniverse*`, `devtu-*`, `setup-tooluniverse`
- Plugin/MCP development: `skill-*`, `plugin-*`, `mcp-integration`, `build-mcp-*`, `hook-development`, `command-development`, `agent-development`
- Messaging access/config: `discord-*`, `imessage-*`, `telegram-*`
- Ecosystem and writing: `workspace-ecosystem-audit`, `managing-ecosystem-cleanup`, `narrative-blueprints`, `writing-rules`
- Creative/media: `sora`, `frontend-design`, `playground` Canonical superpowers path ( policy): `~/.codex/superpowers/skills/` runtime skill surface: `~/.codex/skills/` ## Agents Primary path: `~/.codex/agents/` Current count: 20 agent directories. Core groups:
- Engineering specialists: backend, frontend, database, devops, security, performance, testing, API, system architecture
- Language specialists: Python, JavaScript
- Ecosystem operators: context management, ecosystem learning, ecosystem synergy, integrated evolution, self evolution
- Project/support roles: documentation, task management, ICE Tracker assistant, technical writer ## Scripts Primary path: `~/.codex/scripts/` Executable scripts:
- `ecosystem-sp` — Superpowers orchestrator (`bootstrap`, `skills`, `agents`, `use`, `map`, `status`)
- `ecosystem-backup` — backup, verify, list, and restore ecosystem snapshots
- `update.sh` — ecosystem update/status script
- `enhanced_init.sh` — initialization helper ## Commands Primary path: `~/.codex/commands/` Command docs:
- `brainstorm.md`
- `write-plan.md`
- `execute-plan.md` ## Hooks Policy doc: `~/.codex/docs/HOOKS_MODEL_AND_IMPLEMENTATION.md` Runtime/staging paths:
- `~/.codex/hookify/`
- `~/.codex/new-hooks-system/` Bootstrap/prompt hook examples:
- `~/.codex/superpowers-codex/`
- `~/.claude/plugins/cache/claude-plugins-official/*/hooks/` ## External Workflow Formats agents: `~/.codex/agents/` (4 TOML definitions) workflows: `~/.codex/workflows/` (9 TOML definitions) Cursor rules: `~/.codex/rules/` (concept source only unless promoted into native docs or Hookify policy) ## Add-New-Capability Checklist 1. Put the artifact in the correct type directory.
2. Add a "use when" trigger in `Master_Recall_Index.md` or `Use_Cases_And_Triggers.md`.
3. If it changes source-of-truth boundaries, update `docs/SOURCE_OF_TRUTH_AND_LAYERS.md`.
4. If it changes hook behavior, update `docs/HOOKS_MODEL_AND_IMPLEMENTATION.md`.
5. Record substantive changes in `docs/CHANGELOG.md` and `docs/EVOLUTION_AND_ITEM_HISTORY.md`. ## Imported Standards (native) - Path/usage/workflow and multi-ability map: `~/.codex/docs/LINK_PATHS_USAGE_WORKFLOWS_AND_MULTI_ABILITY.md`
- Flexible-vs-strict language standard: `~/.codex/docs/LANGUAGE_AND_REFERENCE_STANDARD.md`
