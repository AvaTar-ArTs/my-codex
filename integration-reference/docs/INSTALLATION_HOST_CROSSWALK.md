# Installation Host Crosswalk (Native) Use this page to pick the right installation/setup docs based on the host runtime you are updating. ## Source-of-Truth Rule - Maintain typical baseline standard in `~/.supremepower/`.
- Adapt and operationalize for runtime in `~/.codex/` or `~/.codex/integrations/supremepower/`.
- Avoid changing policy semantics in adaptation layers unless explicitly intended. ## Host-to-Doc Mapping | Host / Runtime | Primary install doc(s) | Notes |
|---|---|---|
| native (`~/.codex`) | `~/.codex/superpowers/INSTALL.md` | Primary local install/upgrade path. |
| + Supremepower integration | `~/.codex/integrations/supremepower/docs/installation.md` | Integration-specific adapters/commands/hooks. |
| Supremepower typical standard | `~/.supremepower/` docs and skill sources | Baseline standard for shared behavior and host guidance. |
| adapted runtime | `~/.codex/superpowers/` and `~/.codex/skills/` | Local operational/adapted layer based on baseline. |
| Codex-oriented wrapper docs | `~/.codex/superpowers-codex/docs/INSTALL.md` | Keep as compatibility layer, not source-of-truth. |
| Legacy copy docs | `~/.codex/superpowers/INSTALL copy.md` | Historical/reference only; do not prioritize for runtime setup. | ## Operational Guidance 1. Select host target first (Supremepower baseline vs adapted runtime vs compatibility wrapper).
2. Apply edits at the correct authority layer.
3. If touching behavior, verify command/skill path alignment: - `~/.codex/superpowers/skills/*` - `~/.codex/integrations/supremepower/commands/skills/*`
4. Log substantive changes in: - `~/.codex/docs/CHANGELOG.md` - `~/.codex/docs/EVOLUTION_AND_ITEM_HISTORY.md` - `~/.codex/docs/learned-context.md`
