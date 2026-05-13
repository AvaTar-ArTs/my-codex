# Codex Full Internal Comparison Date: 2026-04-19 ## Scope Compared everything under `/Users/steven/.codex` by role, size, duplication, sensitivity, and relationship to the new import. Secrets and session contents were not printed. Sensitive files were inspected by metadata, permissions, schema, or filename only. ## Executive Summary `.codex` contains three different classes of data: 1. Active runtime state: `config.toml`, `auth.json`, `hooks.json`, `history.jsonl`, `sessions`, `logs_2.sqlite`, `state_5.sqlite`, `log`, `cache`.
2. Active/reusable capabilities: `skills`, `AGENTS.md`, `memories`, `integration`.
3. Historical/vendor material: `archives`, `.tmp`, `vendor_imports`, plugin sync directories. The main size and risk hotspot is `archives` at about 1.2G. The active import is comparatively small at about 4.1M. ## Top-Level Size Profile | Path | Size | Classification |
| --- | ---: | --- |
| `archives` | 1.2G | Historical archive; sensitive cleanup candidate. |
| `logs_2.sqlite` | 56M | Active runtime log database. |
| `.tmp` | 26M | Plugin sync and backup cache. |
| `skills` | 19M | Active skill namespace. |
| `sessions` | 16M | Runtime session JSONL files. |
| `log` | 8.6M | Codex TUI/login logs. |
| `vendor_imports` | 7.7M | Curated/vendor skill checkout and cache. |
| `integration` | 4.1M | Staged references and manifests. |
| `state_5.sqlite-wal` | 2.0M | Runtime SQLite write-ahead log. |
| `cache` | 1.1M | Codex app/tool cache. |
| `shell_snapshots` | 544K | Shell snapshot scripts. |
| `history.jsonl` | 268K | Runtime prompt/history state. | ## File Count Profile Approximate file count by top-level area: | Area | Files |
| --- | ---: |
| `archives` | 9267 |
| `.tmp` | 2073 |
| `vendor_imports` | 821 |
| `integration` | 548 |
| `skills` | 219 |
| `sessions` | 11 |
| `shell_snapshots` | 2 |
| `log` | 2 | Total approximate contents: 12,964 files, 3,430 directories, 16 symlinks. ## Active Runtime State Active configuration: - `config.toml` uses model `gpt-5.4` and `model_reasoning_effort = "medium"`.
- `hooks = true`.
- Trusted projects are scoped to specific paths such as `/Users/steven/.codex`, `/Users/steven/scripts`, `/Users/steven/diGiTaLdiVe`, and selected volumes.
- Earlier broad home trust was removed. `config.toml.backup-before-home-trust-removal-20260419` differs only by the removed `[projects."/Users/steven"] trust_level = "trusted"` block.
- `config.toml.backup-before-disable-greptile-20260419` additionally contains the removed Greptile MCP block. Active hooks: - `hooks.json` runs `/Users/steven/.git-ai/bin/git-ai checkpoint codex --hook-input stdin` on `PreToolUse`, `PostToolUse`, and `Stop`.
- The hook executable exists and is executable. Sensitive active files: - `auth.json` is `600` and contains auth mode, API key entry, tokens, and refresh metadata.
- `history.jsonl` is `600`.
- `config.toml` and config backups are `600`.
- `logs_2.sqlite*` and `state_5.sqlite*` are `644`, but the parent `.codex` directory is `700`. SQLite schemas: - `logs_2.sqlite`: `_sqlx_migrations`, `logs`, `sqlite_sequence`.
- `state_5.sqlite`: `_sqlx_migrations`, `agent_job_items`, `agent_jobs`, `backfill_state`, `jobs`, `remote_control_enrollments`, `stage1_outputs`, `thread_dynamic_tools`, `thread_spawn_edges`, `threads`, `sqlite_sequence`. ## Skills Comparison Active skill namespace: - Native user skills: 12.
- Imported skills: 59.
- System skills: under `skills/.system`. Largest active skill item: - `skills/workspace-ecosystem-audit/inventory.json` is about 17M. This is generated inventory data living inside an active skill directory and is a cleanup candidate if stale. Native/ overlap: - `devtu-fix-tool`
- `devtu-optimize-descriptions`
- `devtu-optimize-skills`
- `narrative-blueprints`
- `setup-tooluniverse`
- `sora`
- `tooluniverse`
- `tooluniverse-clinical-trial-design`
- `tooluniverse-sequence-retrieval`
- `workspace-ecosystem-audit` Prune status: - A dry-run prune preview exists at `integration/manifests/_SKILL_PRUNE_PREVIEW_20260419.md`.
- 10 imported skills have identical non-frontmatter bodies to native Codex skills and are safe duplicate candidates.
- `-skill-creator` and `-systematic-debugging` are not identical and should not be deleted as duplicates. ## Integration Comparison `integration` is reference-oriented and small relative to the rest of `.codex`. Contents: - 20 authored agent definitions.
- 3 command definitions.
- 4 agent definitions.
- 9 workflow definitions.
- docs, rules, templates, Context7, Coderabbit, code-review, Supremepower, Superpowers, and hook references. Activation status: - skills were imported into active skill namespace as `*`.
- agents are reference-only.
- commands are reference-only.
- hooks are reference-only.
- workflows are reference-only.
- settings and credentials were not merged into Codex runtime state. Credential/state exclusion check: - No `.env`, `oauth_creds.json`, `google_accounts.json`, `settings.json`, `installation_id`, DB/SQLite, or JSONL files were found inside `integration`. ## Plugin And Vendor Comparison Plugin-related areas: - `.tmp/plugins` is a plugin sync checkout with many plugin directories and its own `.git`.
- `.tmp/plugins-backup-zWp5LJ` is a plugin backup tree.
- `plugins/cache/openai-curated` is currently empty or near-empty.
- `vendor_imports/skills` is a vendor skill checkout with `.git`.
- `vendor_imports/skills-curated-cache.json` is the curated skill cache. Comparison: - `.tmp/plugins` appears broader and plugin-oriented.
- `vendor_imports/skills` appears curated skill-source oriented.
- Active Codex skills are a much smaller selected subset under `skills`. Cleanup candidate: - `.tmp/plugins-backup-zWp5LJ` can likely be removed after confirming plugin sync is healthy. ## Archive Comparison `archives/skills-cleanup-20260416-001913` dominates size and risk. Notable contents: - NotebookLM backups.
- NotebookLM MCP project.
- Two Python virtual environments.
- One `node_modules` tree.
- Browser profile/cache data.
- Auth/token-named files such as `ACCOUNT_TOKENS.md`, `GITHUB_TOKEN.md`, and `auth_info.json`.
- Workspace audit databases and conversation databases.
- Large inventory and scan outputs. Largest archive items: - `inventory-digitaldive-2026-04-15.json`: about 131M.
- `inventory-digitaldive-2026-04-15-agents.json`: about 131M.
- Two Patchright driver `node` binaries: about 114M each.
- `workspace-ecosystem-audit-data/inventory.json`: about 62M.
- Browser cache blobs: about 22M each.
- `notebooklm-complete-archive-20260121.tar.gz`: about 24M.
- `scanned_tree_with_excludes.json`: about 24M. Recommendation: - Treat `archives` as sensitive. It is the best target for quarantine, compression, encryption, or deletion after confirmation. ## Session And Log Comparison Sessions: - Session JSONL files total about 16M.
- Largest sessions are 2.7M to 3.5M each.
- These are runtime state, not reusable capability material. Logs: - `log/codex-tui.log` is about 8.8M.
- `logs_2.sqlite` is about 58M plus WAL/SHM files.
- These may contain operational traces and should be treated as sensitive. ## Duplicate Content Findings Most duplicate content is expected and concentrated in: - Archives, especially duplicated browser profile/cache data and duplicate NotebookLM backups.
- Plugin/vendor caches, especially repeated assets and license files.
- imported active skills where a native Codex skill already exists. Notable duplicate patterns: - Repeated LICENSE files across plugin and skill packages.
- Repeated REST helper scripts in plugin life-science skills.
- Repeated Netlify, Figma, and Notion assets across plugin/vendor trees.
- Repeated browser cache/profile files inside the archive.
- 10 body-identical /native skill duplicates documented in the prune preview. ## Cleanup Already Done - Removed `.DS_Store` files encountered during the review.
- Confirmed the git-ai hook command target is executable.
- Confirmed the integration did not copy credential/state files.
- Confirmed config backups reflect the Greptile removal and home-trust removal. ## Recommended Actions 1. Prune the 10 body-identical `*` skill duplicates.
2. Move the 27 reference-only `*` skills out of active `skills` and into `integration/skills-reference`.
3. Keep the 22 high-value skills active.
4. Move or delete `skills/workspace-ecosystem-audit/inventory.json` if stale, because generated inventory data should not live in an active skill.
5. Quarantine `archives/skills-cleanup-20260416-001913` before deleting anything inside it.
6. Consider `chmod 600` on `logs_2.sqlite*` and `state_5.sqlite*` for consistency with `auth.json` and `history.jsonl`.
7. Remove `.tmp/plugins-backup-zWp5LJ` after confirming plugin sync does not need the backup.
8. Keep `vendor_imports` as cache/reference unless disk pressure matters.
9. Leave `sessions`, `history.jsonl`, and SQLite state alone unless intentionally resetting Codex runtime state.
