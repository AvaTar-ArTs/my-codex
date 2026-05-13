# Skills, Superpowers, Rules, Scripts, and System Docs Compare - 2026-04-19 ## Scope Reviewed this second source slice: - `/Users/steven/.codex/plans`
- `/Users/steven/.codex/projects/-Users-steven`
- `/Users/steven/.codex/rules`
- `/Users/steven/.codex/scripts`
- `/Users/steven/.codex/skills`
- `/Users/steven/.codex/superpowers`
- `/Users/steven/.codex/superpowers-codex`
- `/Users/steven/.codex/templates`
- `/Users/steven/.codex/ecosystem_analysis_20260214_003933.json`
- `/Users/steven/.codex/google_accounts.json`
- `/Users/steven/.codex/oauth_creds.json`
- `/Users/steven/.codex/settings.json`
- `/Users/steven/.codex/tip_history.json`
- root documentation files such as `REFERENCE.md`, `SYSTEM_DEFINITION.md`, `Logic_Flows.md`, `Working_Principles.md`, `Use_Cases_And_Triggers.md`, `get-hooked.txt`, and `what-hooks-mean.txt` ## Current Codex Staging The reusable material from this slice is already staged in Codex: - skills: `/Users/steven/.codex/skills/*`
- plans: `/Users/steven/.codex/integration-reference/plans`
- rules: `/Users/steven/.codex/integration-reference/rules`
- scripts: `/Users/steven/.codex/integration-reference/scripts`
- templates: `/Users/steven/.codex/integration-reference/templates`
- root docs: `/Users/steven/.codex/integration-reference/references`
- Superpowers upstream and Codex fork: `/Users/steven/.codex/integration-reference/superpowers-reference` The active imported skill surface currently contains 59 `*` skills under `/Users/steven/.codex/skills`. ## Size and Risk Summary | Source | Size | Decision |
| --- | ---: | --- |
| `plans` | 4K | reference |
| `projects/-Users-steven` | 91M | quarantine |
| `rules` | 16K | reference/adapt selectively |
| `scripts` | 40K | reference only |
| `skills` | 912K | active import, prune duplicate skills separately |
| `superpowers` | 1.7M | provenance/reference |
| `superpowers-codex` | 40K | provenance/reference |
| `templates` | 24K | reference/adapt | ## Quarantine ### Project Chat State `/Users/steven/.codex/projects/-Users-steven` is chat/session state. It contains 29 JSONL chat files totaling about 91M. Largest files: - `896fcea1-6016-4911-8ba2-d6bc7c6d6b60.jsonl`: about 44.8M
- `ff458e17-0e04-433e-b5ee-12cc4ffb3e46.jsonl`: about 13.5M
- `d7f4b8b5-5703-4a77-a20e-a2aecc46397a.jsonl`: about 6.3M Decision: do not import into active Codex context. If needed, analyze separately as private transcript data with a purpose-specific extractor. ### Credential and Runtime State Files These should stay out of Codex import and out of manifests except by filename: - `google_accounts.json`
- `oauth_creds.json`
- `settings.json`
- `tip_history.json` Current permissions are good: all are `600`. The sanitized settings shape shows no active MCP server block and only two allowed read permissions. The file should remain runtime state, not copied into Codex. ### Generated Analysis JSON `ecosystem_analysis_20260214_003933.json` is small and non-secret-looking by filename/size, but it is generated analysis state. Keep as reference only, not active instruction. ## Skills source has 59 skill directories. These have already been imported into Codex with `*` prefixes. Current related manifest: - `/Users/steven/.codex/integration-reference/manifests/_SKILL_PRUNE_PREVIEW_20260419.md` Decision: - Keep high-value, Codex-relevant skills active.
- Remove only body-identical duplicates after the user confirms pruning.
- Keep non-identical overlap, such as `-skill-creator` and `-systematic-debugging`, until manually reconciled. ## Superpowers contains two Superpowers sources: - `/Users/steven/.codex/superpowers`: upstream package/reference.
- `/Users/steven/.codex/superpowers-codex`: smaller Codex-oriented fork/wrapper. Codex already has active imported `superpowers-*` skills. The original sources are staged as provenance under `superpowers-reference`. Decision: - Do not activate upstream hooks or command wrappers.
- Keep upstream and Codex fork as reference/test material.
- Prefer the already imported skills for runtime behavior. ## Rules rules are Cursor-style `.mdc` files: - `cross-agent-integration.mdc`
- `exceptional-output-system.mdc`
- `learned-context.mdc`
- `superpowers.mdc` Decision: reference/adapt selectively. Useful patterns: - `cross-agent-integration`: canonical-source discipline and generate-don't-delete principle.
- `learned-context`: maintain a lightweight persistent memory/index.
- `superpowers`: maps superpowers, skill loading, and agent handoffs. Do not directly apply: - `exceptional-output-system` because it assumes Cursor paths and always-on changelog/git checkpoint behavior.
- `superpowers` as-is because it points to `~/.cursor`, `~/iterm2`, and Codex-specific paths that differ from this staged import. ## Scripts Scripts found: - `enhanced_init.sh`
- `inventory-to-sqlite`
- `ecosystem-backup`
- `ecosystem-sp`
- `update.sh` Decision: reference only unless explicitly requested. Notes: - `inventory-to-sqlite` is useful and low-risk as a conversion utility.
- `ecosystem-sp` is useful as a bootstrap/skill inventory reference, but it assumes paths and skill semantics.
- `ecosystem-backup` writes to `/Volumes/macBaks` and supports restore behavior, so it should not be run casually.
- `enhanced_init.sh` and `update.sh` are mostly status/check scripts with path assumptions. ## Templates Templates are staged and safe as reference material: - `git-ai-agent-system/template.md`
- `git-ai-agents/template.md`
- `git-ai-skills/template.md` Decision: adapt only when creating new Codex-compatible agent/skill templates. ## Root System Docs Root docs are staged under `/Users/steven/.codex/integration-reference/references`. Most useful for integration: - `SYSTEM_DEFINITION.md`: principles and capability architecture.
- `INVOKE_INDEX_BY_TYPE.md`: capability routing by surface type.
- `Use_Cases_And_Triggers.md`: when to use skills/agents/workflows.
- `Logic_Flows.md`: process chains such as brainstorm -> plan -> execute -> verify.
- `Working_Principles.md`: behavior and quality guidelines.
- `Master_Recall_Index.md`: source-of-truth navigation.
- `get-hooked.txt` and `what-hooks-mean.txt`: hook design background. Decision: reference layer, not active prompt injection. Convert only specific durable rules into Codex skills or AGENTS.md notes. ## Recommended Integration Actions 1. Prune the body-identical skill duplicates listed in `_SKILL_PRUNE_PREVIEW_20260419.md` after confirmation.
2. Keep `/Users/steven/.codex/projects/-Users-steven` quarantined from imports.
3. Keep credential/runtime JSON files in only and never copy them into Codex.
4. Promote `inventory-to-sqlite` as a safe utility candidate if future audit workflows need local inventory querying.
5. Distill root docs into smaller Codex-native reference notes instead of injecting them wholesale.
6. Use Superpowers source only as provenance because active `superpowers-*` skills already exist. ## Bottom Line This slice confirms that the active reusable payload is already in Codex: the 59 imported skills plus staged references for plans, rules, scripts, templates, system docs, and Superpowers source. The main things to avoid are chat transcript imports, credential/runtime files, always-on Cursor rules, and high-side-effect backup/commit-style scripts.
