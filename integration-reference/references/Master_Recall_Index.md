# Master Recall Index **Purpose:** One place to recall where capability documentation lives and which native surface to invoke first (skill, agent, script, or integration docs). ## Quick Start 1. Read `~/.codex/SYSTEM_DEFINITION.md` for full-system context.
2. Match user intent in `~/.codex/Use_Cases_And_Triggers.md`.
3. Pull full roster from `~/.codex/INVOKE_INDEX_BY_TYPE.md`.
4. Use `~/.codex/docs/SOURCE_OF_TRUTH_AND_LAYERS.md` before editing any non-trivial path. ## Core Docs (Current) | Doc | Path | Use when |
|-----|------|----------|
| System definition | `~/.codex/SYSTEM_DEFINITION.md` | Full behavior model and terminology. |
| Logic flows | `~/.codex/Logic_Flows.md` | Flow routing and process sequencing. |
| Use cases and triggers | `~/.codex/Use_Cases_And_Triggers.md` | Match user goals to execution flows. |
| Working principles | `~/.codex/Working_Principles.md` | Guardrails and behavior standards. |
| Invoke index by type | `~/.codex/INVOKE_INDEX_BY_TYPE.md` | Full roster by skills/agents/scripts/hooks. |
| Source-of-truth model | `~/.codex/docs/SOURCE_OF_TRUTH_AND_LAYERS.md` | Canonical vs adaptation vs runtime vs archive. |
| Edit boundary quickcheck | `~/.codex/docs/EDIT_BOUNDARY_QUICKCHECK.md` | Fast path-level edit decisions. |
| Hooks model and implementation | `~/.codex/docs/HOOKS_MODEL_AND_IMPLEMENTATION.md` | Bootstrap/runtime hook boundaries. |
| Learning/explanatory styles pointer | `~/.codex/Learning_Explanatory_Styles.md` | Active style-path references. |
| Installation host crosswalk | `~/.codex/docs/INSTALLATION_HOST_CROSSWALK.md` | Choose install docs by host (/Codex/OpenCode/Gemini). | ## Primary Runtime Surfaces | Surface | Path | Notes |
|--------|------|-------|
| Supremepower standard baseline | `~/.supremepower/skills/` | Typical baseline standard surface. |
| Superpowers skills ( adapted runtime) | `~/.codex/superpowers/skills/` | local adapted/operational layer. |
| General skills | `~/.codex/skills/` | Includes native and imported skills. |
| Agents | `~/.codex/agents/` | Agent/persona execution layer. |
| Orchestrator | `~/.codex/scripts/ecosystem-sp` | superpowers CLI (`bootstrap`, `skills`, `agents`, `use`, `map`, `status`). |
| Supremepower integration layer | `~/.codex/integrations/supremepower/` | Cross-platform adapter docs/commands/hooks. | ## Known Historical/Non-Canonical References Treat these as historical artifacts if found in older docs: - `~/.codex/scripts/inventory-analyzer.sh` (not present)
- `~/.codex/docs/Ecosystem_Map.md` (not present)
- `~/.codex/docs/Best_Practices.md` (not present)
- `~/.codex/docs/Troubleshooting.md` (not present)
- `~/.codex/learning-output-style/latest/` and `~/.codex/explanatory-output-style/latest/` (use active hash paths referenced by `Learning_Explanatory_Styles.md`) When stale references appear, prefer current documents in this index and log decisions in `~/.codex/docs/learned-context.md`.
