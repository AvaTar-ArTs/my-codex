# Codex Local Operating Notes

## Imported Integration Notes

Imported material has been merged into the live `.codex` surface where appropriate, with the remaining reference-only source trees preserved in `/Users/steven/.codex/integration-reference`, `/Users/steven/.codex/agent-reference`, and `/Users/steven/.codex/workflow-reference`.

Imported agent and workflow material has been promoted into the live `.codex` surface as active agents and commands.

Imported skills have been promoted into de-prefixed Codex skill directories under `/Users/steven/.codex/skills` so the active runtime surface stays clean.

Active imported skill set after integration pruning:

- `agent-development`
- `build-mcp-app`
- `build-mcp-server`
- `build-mcpb`
- `automation-recommender`
- `discord-access`
- `discord-configure`
- `command-development`
- `claude-md-improver`
- `codex-md-improve`
- `cursor-integration`
- `frontend-design`
- `hook-development`
- `git-ai-assistant`
- `git-ai-cursor-integration`
- `managing-ecosystem-cleanup`
- `mcp-integration`
- `git-ai-management`
- `math-olympiad-solver`
- `imessage-access`
- `imessage-configure`
- `plugin-settings`
- `plugin-structure`
- `playground`
- `skill-installer`
- `skill-creator-advanced`
- `skill-development`
- `self-assistance`
- `session-report`
- `telegram-access`
- `telegram-configure`
- `sp-brainstorming`
- `sp-executing-plans`
- `sp-receiving-code-review`
- `sp-requesting-code-review`
- `sp-systematic-debugging`
- `sp-test-driven-development`
- `sp-using-git-worktrees`
- `sp-verification-before-completion`
- `sp-writing-plans`
- `sp-writing-skills`

Additional live skills present on disk and available to the runtime:

- `agent-creation-guidance`
- `capability-atlas`
- `dispatching-parallel-agents`
- `ecosystem-clarity`
- `ecosystem-navigation`
- `finishing-a-development-branch`
- `managing-ecosystem-cleanup`
- `mcp-app-development-principles`
- `narrative-blueprints`
- `narrative-documentation`
- `rule-definition-patterns`
- `self-improvement`
- `skill-porter`
- `sora`
- `subagent-driven-development`
- `tooluniverse`
- `tooluniverse-clinical-trial-design`
- `tooluniverse-sequence-retrieval`
- `use-spark`
- `using-superpowers`
- `workflow-bootstrap`
- `workspace-ecosystem-audit`
- `writing-rules`
- `devtu-fix-tool`
- `devtu-optimize-descriptions`
- `devtu-optimize-skills`
- `random-demo`
- `setup-tooluniverse`

Reference-only material includes agents, commands, workflows, hook systems, integration packages, and operating docs. Do not treat those references as active runtime configuration until they have been reviewed and explicitly promoted.

Reference-only skills that were removed from the active skill surface are stored in `/Users/steven/.codex/integration-reference/skills-reference/reference-only-20260419`.

Body-identical duplicate skills were removed from the active skill surface after comparing content without YAML frontmatter. Their non-duplicate originals remain available in `/Users/steven/.codex/skills`.

Do not import or execute material from runtime/state paths such as `.git`, `.history`, `projects`, `debug`, `todos`, `tmp`, `session-reports`, conversation databases, `.env`, `oauth_creds.json`, `google_accounts.json`, or `settings.json`.

Copied hooks are reference-only. Do not enable them without reviewing the exact commands they execute.

Imported workflows are now represented by active `.codex/commands/*.md` wrappers and active `.codex/agents/*.toml` profiles. Prefer those live surfaces for new work, and keep the reference trees isolated unless you are refreshing the wrappers from source.

## SupremePower / Claude Code Studio Bridge

The following local trees are now treated as high-value reference surfaces for Codex work:

- `/Users/steven/my-supremepowers`
- `/Users/steven/diGiTaLdiVe/my-super-claude-code-setup`

Use them in this order when a task touches agent ecosystems, command surfaces, MCP coordination, hooks, governance, or cross-host setup:

1. Check `/Users/steven/my-supremepowers` first for the canonical authoring surface, broader skill/agent inventory, governance docs, and downstream packaging patterns.
2. Check `/Users/steven/diGiTaLdiVe/my-super-claude-code-setup` second for compact Claude Code studio patterns, especially agent-first routing, command layouts, and startup guardrails.
3. Keep `/Users/steven/.codex` as the active Codex runtime control plane; do not copy runtime/state files from either source tree unless they are explicitly intended as configuration or reference material.

Practical use guidance:

- Prefer `my-supremepowers` when choosing source-of-truth phrasing for skills, agents, commands, docs, tests, and packaging conventions.
- Prefer `my-super-claude-code-setup` when you need a concise playbook for agent delegation, command routing, or studio-style onboarding language.
- Prefer `.codex/skills` for active skills that should be immediately available in this Codex session.
- Treat files such as `.git`, `.DS_Store`, cache folders, session logs, and credential/state files as non-importable unless the user explicitly asks for state migration.
