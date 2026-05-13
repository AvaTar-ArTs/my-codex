# Home Ecosystem Self Check 2026-05-12

This pass compares the four home ecosystem surfaces named by Steven:

- `/Users/steven/.claude`
- `/Users/steven/.cursor`
- `/Users/steven/.gemini`
- `/Users/steven/.qwen`

The live Codex runtime remains `/Users/steven/.codex`. The four trees above are best treated as source, reference, or adjacent control-plane material rather than merged runtime state.

## Inventory Snapshot

The scan produced 36,390 entries total:

- `29,672` regular files
- `6,689` directories
- `27` symlinks
- `2` sockets

Per-root entry counts:

- `/Users/steven/.cursor`: `18,466`
- `/Users/steven/.gemini`: `13,578`
- `/Users/steven/.claude`: `2,907`
- `/Users/steven/.qwen`: `1,439`

## Quick Read By Surface

### `.claude`

The `.claude` tree looks like a large live operating surface with:

- many agent markdown files
- backups and local cache/state
- a nested project tree under `claudemarketplaces.com`
- settings, plugin state, skills inventory, and planning artifacts

What stands out:

- it has a broad agent roster and several docs that read like durable operating notes
- it still carries `DS_Store` and cache-style clutter
- it includes project-specific files that should not be treated as generic runtime state

Best read:

- strong runtime/reference hybrid
- useful as a model for agent and workflow organization
- not something to mirror wholesale into Codex

### `.cursor`

The `.cursor` tree is the largest and noisiest of the four:

- many docs, agents, rules, scripts, and comparison reports
- backup trees such as `MERGE_BACKUP_20260411_025502`
- cursor-specific skills and extension state
- live project state files and metadata

What stands out:

- it includes two live socket entries:
  - `/Users/steven/.cursor/projects/Users-steven-my-supremepowers/worker.sock`
  - `/Users/steven/.cursor/projects/Users-steven-diGiTaLdiVe/worker.sock`
- the generic inventory helper originally tripped on those sockets before the skip logic was added
- it looks like a rich docs-and-automation control plane, but also carries lots of generated and backup material

Best read:

- excellent source for workflow/docs/rules patterns
- useful for comparison with Codex skill and command layout
- should be mined selectively, not copied as a block

### `.gemini`

The `.gemini` tree is smaller than `.cursor` but still substantial:

- agents, hooks, policies, extension metadata, and an embedded `supremepower/` tree
- archive bundles and a `.history/` trail
- account files and installation markers

What stands out:

- it has sensitive-looking files such as `oauth_creds.json` and `google_accounts.json`
- it also has historical archive zips sitting directly in the home surface
- it is the clearest extension/policy/hook-oriented of the four

Best read:

- useful for policy and extension structure ideas
- keep credentials and archive bundles isolated
- do not import state files into Codex

### `.qwen`

The `.qwen` tree is the most explicitly historical and reference-heavy:

- a full `.git` directory
- lots of `debug/` and `todos/`
- session reports, reviews, and ecosystem docs
- agents, commands, rules, scripts, templates, and a `superpowers/` lineage tree
- sensitive-looking files including `.env`, `oauth_creds.json`, and `google_accounts.json`

What stands out:

- it is dense with lineage material, but also with debug and runtime detritus
- it remains the richest historical source for the superpowers / Qwen control-plane lineage
- it should stay reference-only until a specific file is explicitly promoted

Best read:

- strongest source for origin stories, comparison docs, and historical workflow shapes
- most dangerous tree to treat as runtime because of secrets, debug dumps, and `.git`

## Cross-Ecosystem Takeaways

1. `.claude` is the broadest live Claude-side operating surface.
2. `.cursor` is the widest workflow/docs/scripts surface and has the most generated material.
3. `.gemini` is the strongest extension/policy/hook surface.
4. `.qwen` is the deepest historical source surface, but also the noisiest and most sensitive.

For Codex work, the rule stays the same:

- keep `/Users/steven/.codex` as the live destination
- copy or adapt useful ideas from the other trees
- do not treat the other homes as direct runtime sources
- never import credentials, debug dumps, or generated cache state wholesale

## Tooling Note

The ecosystem inventory helper now skips special files like sockets instead of crashing on them. That mattered here because `.cursor` contains live `worker.sock` entries under its project directories.

## Reuse Candidates

Useful to mine later:

- `.claude/agents/` for role patterns and broader operating notes
- `.cursor/docs/` and `.cursor/rules/` for docs-site and workflow structure ideas
- `.cursor/scripts/` for utility and normalization scripts
- `.gemini/hooks/`, `.gemini/policies/`, and `.gemini/agents/` for extension-policy patterns
- `.qwen/docs/`, `.qwen/rules/`, `.qwen/superpowers/`, and `.qwen/agents/` for lineage and workflow history

Useful to keep isolated:

- credential files
- `.env`
- debug dumps
- session reports
- generated backups and archive zips
- `.git` trees inside reference material

