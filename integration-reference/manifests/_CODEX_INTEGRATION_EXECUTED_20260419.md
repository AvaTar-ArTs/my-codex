# -> Codex Integration Executed - 2026-04-19 ## Summary Executed the staged integration inside `/Users/steven/.codex`. The active derived skill surface was reduced from 59 imported `*` skills to 22 focused Codex-facing skills. ## What Stayed Active Active skills remaining in `/Users/steven/.codex/skills`: - `agent-development`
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
- `superpowers-writing-skills` Count: 22 ## What Was Moved To Reference-Only Moved from `/Users/steven/.codex/skills` to: `/Users/steven/.codex/integration-reference/skills-reference/reference-only-20260419` Moved skills: - `-automation-recommender`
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
- `-writing-rules` Count: 27 These were moved, not deleted, because they are useful references but not ideal default active skills. ## What Was Removed As Body-Identical Duplicate Removed from `/Users/steven/.codex/skills` after re-verifying that each skill body matched the non- target body after YAML frontmatter was stripped: | Removed | Kept Target |
| --- | --- |
| `devtu-fix-tool` | `devtu-fix-tool` |
| `devtu-optimize-descriptions` | `devtu-optimize-descriptions` |
| `devtu-optimize-skills` | `devtu-optimize-skills` |
| `narrative-blueprints` | `narrative-blueprints` |
| `setup-tooluniverse` | `setup-tooluniverse` |
| `sora` | `sora` |
| `tooluniverse` | `tooluniverse` |
| `tooluniverse-clinical-trial-design` | `tooluniverse-clinical-trial-design` |
| `tooluniverse-sequence-retrieval` | `tooluniverse-sequence-retrieval` |
| `workspace-ecosystem-audit` | `workspace-ecosystem-audit` | Count: 10 ## Other Integration Updates Updated `/Users/steven/.codex/AGENTS.md` with: - active skill list,
- reference-only skill location,
- duplicate-removal note,
- existing safety rule that runtime/state files must not be imported or executed. Created supporting review and registry artifacts: - `/Users/steven/.codex/integration-reference/manifests/_AGENTS_COMMANDS_HOOKS_COMPARE_20260419.md`
- `/Users/steven/.codex/integration-reference/agents/AGENT_NORMALIZATION_REGISTRY.md`
- `/Users/steven/.codex/integration-reference/manifests/_SKILLS_SUPERPOWERS_SYSTEM_COMPARE_20260419.md` ## Reversal To restore reference-only skills to active status, move selected directories from: `/Users/steven/.codex/integration-reference/skills-reference/reference-only-20260419` back to: `/Users/steven/.codex/skills` Removed body-identical duplicates should normally not be restored because their non- originals remain active and equivalent.
