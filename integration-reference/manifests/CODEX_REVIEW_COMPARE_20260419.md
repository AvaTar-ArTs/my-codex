# Codex Review And Comparison Date: 2026-04-19 ## Scope Reviewed the requested Codex paths: - Runtime and state: `.tmp`, `tmp`, `cache`, `log`, `sessions`, `shell_snapshots`, `history.jsonl`, SQLite state/log databases.
- Capabilities: `skills`, `integration`, `plugins`, `vendor_imports`, `memories`, `AGENTS.md`, `hooks.json`, `config.toml`.
- Archive material: `archives/skills-cleanup-20260416-001913`.
- Identity/config files: `auth.json`, `installation_id`, `models_cache.json`, `version.json`, config backups. Secrets were not printed. Sensitive files were checked by metadata and structure only. ## Size Comparison | Area | Size | Role |
| --- | ---: | --- |
| `archives` | 1.2G | Old cleanup archive; largest and most sensitive area. |
| `skills` | 19M | Active Codex skills plus 59 imported `*` skills. |
| `sessions` | 16M | Runtime conversation/session state. |
| `log` | 8.6M | Codex logs. |
| `vendor_imports` | 7.7M | Curated skill/vendor import cache. |
| `integration` | 4.1M | New staged reference import. |
| `.tmp` | 26M | Temporary plugin sync and backup material. | ## Active Runtime Findings - `config.toml` is active and has `hooks = true`.
- `hooks.json` runs `/Users/steven/.git-ai/bin/git-ai checkpoint codex --hook-input stdin` on `PreToolUse`, `PostToolUse`, and `Stop`; the target executable exists.
- `auth.json` is `600` and contains auth mode, API key entry, token material, and refresh metadata.
- `history.jsonl` is `600`.
- SQLite files are `644`, but the parent `.codex` directory is `700`, so access is still constrained by the parent directory.
- `logs_2.sqlite` has tables: `_sqlx_migrations`, `logs`, `sqlite_sequence`.
- `state_5.sqlite` has tables for jobs, threads, remote control enrollments, backfill state, and dynamic tools. ## Skill Comparison Current active skill layout: - Native Codex user skills: 12.
- Imported skills: 59.
- Overlap between native skill names and imports: 10. Overlapping families: - `devtu-fix-tool`
- `devtu-optimize-descriptions`
- `devtu-optimize-skills`
- `narrative-blueprints`
- `setup-tooluniverse`
- `sora`
- `tooluniverse`
- `tooluniverse-clinical-trial-design`
- `tooluniverse-sequence-retrieval`
- `workspace-ecosystem-audit` The copies are not byte-identical because their frontmatter was adapted with `` names and Codex import descriptions. Functionally, many are likely duplicate or near-duplicate. These should be reviewed before keeping all active. ## Integration Comparison The import is small relative to existing Codex state: - `integration`: 545 files after `.DS_Store` cleanup.
- Imported active skill directories: 59.
- Staged agents: 20 authored `agent.md` definitions.
- Staged commands: 3.
- Staged agents: 4.
- Staged workflows: 9. hook systems and workflows remain reference-only. No hooks were enabled and no settings were merged into Codex runtime config. ## Archive Findings `archives/skills-cleanup-20260416-001913` is the main cleanup candidate. Notable archive contents: - NotebookLM backups and MCP project copies.
- Two Python virtual environments around 130M each.
- One `node_modules` tree around 83M.
- Browser profile and cache data.
- Auth- and token-named files such as `ACCOUNT_TOKENS.md`, `GITHUB_TOKEN.md`, and `auth_info.json`.
- Workspace audit databases and inventory JSON files, including several conversation databases. Large files include: - Patchright driver node binaries at about 108M each.
- `inventory-digitaldive-2026-04-15*.json` files at about 125M each.
- Browser cache blobs around 21M each.
- `inventory.json` around 59M. Recommendation: treat this archive as sensitive. Either compress/encrypt it, move it out of active `.codex`, or delete it after confirming nothing inside is still needed. ## Cache And Temporary Areas - `.tmp` contains plugin sync material and a plugin backup tree.
- `tmp` contains a small `arg0` temp structure.
- `cache` contains Codex app tool cache.
- `vendor_imports` contains curated skill import cache and a vendor skill git checkout. Recommendation: leave caches alone unless reclaiming space. `.tmp/plugins-backup-*` is a candidate for cleanup after confirming plugin sync is healthy. ## Cleanup Already Performed - Removed `.DS_Store` files from `.codex`.
- Removed `.DS_Store` files reintroduced by the integration import.
- Verified no `.env`, `oauth_creds.json`, `google_accounts.json`, `settings.json`, `installation_id`, DB, SQLite, or JSONL files were copied into `integration`.
- Fixed imported skill frontmatter names so each `*` skill has a unique name. ## Recommended Next Actions 1. Decide whether to keep all 59 skills active or move duplicate/unsafe families to reference-only.
2. Disable or remove duplicate imports where Codex already has a better native skill.
3. Review channel configuration skills before keeping them active because they describe token-writing workflows.
4. Normalize the staged agents into one Codex-readable agent registry.
5. Quarantine or remove the 1.2G archive after checking NotebookLM and audit data value.
6. Consider tightening permissions on active SQLite/log files to `600` for consistency, even though `.codex` is already `700`.
