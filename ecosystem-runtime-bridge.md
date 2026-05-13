# Codex Runtime Bridge

This file records the active bridge from the canonical `my-supremepowers` control plane and imported workflow surfaces into `.codex`.

## Imported Skill Surface

See `.codex/skills/` for the active Codex-native imports.

Current memory-maintenance split:

- `.codex/skills/claude-md-improver/` for Claude-specific `CLAUDE.md` files
- `.codex/skills/codex-md-improve/` for the broader Codex runtime guidance

## Imported Agent Surface

- `.codex/agents/capability-atlas.toml`
- `.codex/agents/documentation-management.toml`
- `.codex/agents/testing-specialist.toml`
- `.codex/agents/ecosystem-dev.toml`
- `.codex/agents/ask.toml`
- `.codex/agents/plan.toml`
- `.codex/agents/review.toml`
- `.codex/agents/sorty.toml`

## Imported Hook Surface

- `.codex/hooks/session-start.sh`
- `.codex/hooks/before-agent.sh`
- `.codex/hooks/after-tool.sh`
- `.codex/hooks/capability-atlas.sh`

## Imported Script Surface

- `.codex/scripts/ecosystem-audit.js`
- `.codex/scripts/ecosystem-sync.js`
- `.codex/scripts/check-mirror-integrity.py`
- `.codex/scripts/generate-commands.js`
- `.codex/scripts/sync-packaging-mirrors.sh`
- `.codex/scripts/codebase-analysis.sh`
- `.codex/scripts/advanced-quality-analysis.sh`

## Imported Test Surface

- `.codex/tests/opencode/run-tests.sh`
- `.codex/tests/subagent-driven-dev/run-test.sh`
- `.codex/commands/peer-review.md`
- `.codex/commands/unit-test.md`
- `.codex/commands/review-uncommitted.md`
- `.codex/commands/review-committed.md`
- `.codex/commands/docs.md`
- `.codex/commands/generate-best-practices.md`
- `.codex/commands/cleanup.md`

## Working Rule

Use the imported wrappers as the Codex-accessible bridge, but continue treating `/Users/steven/my-supremepowers` as the canonical source of truth for the underlying logic.

When a task is about docs or runtime guidance, route it to the right improver first:

- use `claude-md-improver` for Claude memory files
- use `codex-md-improve` for Codex skills, agents, commands, hooks, plugins, and docs
