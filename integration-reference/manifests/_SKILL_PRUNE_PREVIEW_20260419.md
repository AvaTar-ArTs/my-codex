# Skill Prune Preview Date: 2026-04-19 This is a dry-run classification for the 59 active `/Users/steven/.codex/skills/*` imports. No skill directories were moved or deleted during this preview. ## Identity Rule Do not remove a `*` skill unless its non-frontmatter body is identical to the target skill being kept. Exact file hashes differ for imported skills because the import changed frontmatter names and descriptions. ## Safe To Remove As Body-Identical Duplicates These are not byte-identical, but the skill body after YAML frontmatter is identical to the target skill listed. | Remove Candidate | Keep Target | Body Match |
| --- | --- | --- |
| `devtu-fix-tool` | `devtu-fix-tool` | identical |
| `devtu-optimize-descriptions` | `devtu-optimize-descriptions` | identical |
| `devtu-optimize-skills` | `devtu-optimize-skills` | identical |
| `narrative-blueprints` | `narrative-blueprints` | identical |
| `setup-tooluniverse` | `setup-tooluniverse` | identical |
| `sora` | `sora` | identical |
| `tooluniverse` | `tooluniverse` | identical |
| `tooluniverse-clinical-trial-design` | `tooluniverse-clinical-trial-design` | identical |
| `tooluniverse-sequence-retrieval` | `tooluniverse-sequence-retrieval` | identical |
| `workspace-ecosystem-audit` | `workspace-ecosystem-audit` | identical | Count: 10 ## Do Not Remove Yet These were previously listed as remove candidates, but their bodies are not identical to the proposed target. | Skill | Proposed Target | Reason To Keep |
| --- | --- | --- |
| `-skill-creator` | `.system/skill-creator` | Different workflow and longer eval/benchmark guidance. |
| `-systematic-debugging` | `superpowers-systematic-debugging` | Shorter specific debugging workflow; not equivalent to Superpowers version. | Count: 2 ## Revised Remove Group Only the 10 body-identical duplicates above should be removed from active skills if pruning proceeds. ## Revised Reference-Only Group Move these to reference-only rather than deleting: - `-automation-recommender`
- `-claude-md-improver`
- `-cursor-integration`
- `-discord-access`
- `-discord-configure`
- `-ecosystem-navigation`
- `-git-ai-assistant`
- `-git-ai-cursor-integration`
- `-ice-tracker-integration`
- `-imessage-access`
- `-imessage-configure`
- `-math-olympiad`
- `-playground`
- `-self-assistance`
- `-self-improvement`
- `-session-report`
- `-skill-creator`
- `-systematic-debugging`
- `-superpowers-dispatching-parallel-agents`
- `-superpowers-ecosystem-clarity`
- `-superpowers-finishing-a-development-branch`
- `-superpowers-subagent-driven-development`
- `-superpowers-using-superpowers`
- `-superpowers-workflow-bootstrap`
- `-telegram-access`
- `-telegram-configure`
- `-writing-rules` Count: 27 ## Revised Keep Active Group Keep these active: - `agent-development`
- `build-mcp-app`
- `build-mcp-server`
- `build-mcpb`
- `command-development`
- `frontend-design`
- `hook-development`
- `managing-ecosystem-cleanup`
- `mcp-integration`
- `plugin-settings`
- `plugin-structure`
- `skill-development`
- `superpowers-brainstorming`
- `superpowers-executing-plans`
- `superpowers-receiving-code-review`
- `superpowers-requesting-code-review`
- `superpowers-systematic-debugging`
- `superpowers-test-driven-development`
- `superpowers-using-git-worktrees`
- `superpowers-verification-before-completion`
- `superpowers-writing-plans`
- `superpowers-writing-skills` Count: 22 ## Final Dry-Run Totals - Keep active: 22
- Move to reference-only: 27
- Remove body-identical duplicate: 10
- Total: 59
