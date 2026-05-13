# Qwen Agent Normalization Registry - Codex Staging

This registry translates the imported Qwen agent set into Codex-facing integration decisions. It does not activate agents. It records which Qwen agent blueprints are reusable, which need cleanup, and which should remain reference-only.

## Activation Rule

No imported Qwen agent should be treated as an active Codex subagent until it has:

- a clear trigger condition,
- an explicit responsibility boundary,
- a tool-use policy compatible with Codex,
- a concise expected output format,
- no hidden write/network/commit side effects,
- no dependency on Claude-only plugin semantics.

## Tier 1: Adapt Into Codex-Ready Blueprints

These are broad engineering roles with reusable value across projects.

| Agent | Source | Codex Use | Status |
| --- | --- | --- | --- |
| system-architect | `system-architect/agent.md` | architecture review, system decomposition, technical tradeoffs | normalize |
| backend-architect | `backend-architect/agent.md` | backend design, service boundaries, API/data flow | normalize |
| frontend-architect | `frontend-architect/agent.md` | frontend architecture, UI state, component systems | normalize |
| api-specialist | `api-specialist/agent.md` | API design and integration review | normalize |
| database-specialist | `database-specialist/agent.md` | schema/data modeling and query review | normalize |
| devops-engineer | `devops-engineer/agent.md` | deployment, CI/CD, infra patterns | normalize |
| python-expert | `python-expert/agent.md` | Python implementation and review | normalize |
| javascript-expert | `javascript-expert/agent.md` | JavaScript/TypeScript implementation and review | normalize |
| performance-engineer | `performance-engineer/agent.md` | performance diagnosis and optimization planning | normalize |
| security-engineer | `security-engineer/agent.md` | security review and risk analysis | normalize |
| testing-specialist | `testing-specialist/agent.md` | test design, coverage strategy, verification | normalize |
| technical-writer | `technical-writer/agent.md` | docs, READMEs, developer-facing guides | normalize |

Recommended format: convert each to a short Codex blueprint with `Purpose`, `Use When`, `Avoid When`, `Inputs Needed`, `Workflow`, and `Output`.

## Tier 2: Adapt As Workflow/Review Blueprints

These are not simple role agents; they encode workflows that can become checklists, skills, or task recipes.

| Agent | Source | Codex Use | Status |
| --- | --- | --- | --- |
| code-reviewer | `code-reviewer.md` | review stance and issue-first reporting | adapt as review recipe |
| ecosystem-analyzer | `ecosystem-analyzer.md` | dotfolder and AI ecosystem analysis | adapt into ecosystem audit flow |
| filesystem-inventory | `filesystem-inventory.md` | file inventory and classification | adapt as audit helper |
| path-list-analyzer | `path-list-analyzer.md` | pasted path triage and grouping | adapt as audit helper |
| tree-explorer | `tree-explorer.md` | directory exploration strategy | adapt as audit helper |
| context-handoff-compiler | `context-handoff-compiler.md` | handoff summaries and continuity docs | adapt as workflow |
| content-consolidator | `content-consolidator.md` | duplicate/overlap consolidation | adapt as cleanup workflow |
| content-organizer | `content-organizer.md` | taxonomy and organization | adapt as cleanup workflow |

Recommended format: convert these into skills or manifest templates before considering them as agents.

## Tier 3: Needs Frontmatter and Boundary Normalization

These have potentially useful logic but are not currently shaped as clean portable agent definitions.

| Agent | Source | Main Issue | Status |
| --- | --- | --- | --- |
| context-management | `context-management/agent.md` | plain markdown, broad memory/context concerns | normalize before use |
| documentation | `documentation/agent.md` | plain markdown, overlaps technical-writer | merge or clarify |
| ecosystem-learning | `ecosystem-learning/agent.md` | ecosystem-specific, broad learning loop | reference then distill |
| ecosystem-synergy | `ecosystem-synergy/agent.md` | ecosystem-specific coordination | reference then distill |
| ice-tracker-assistant | `ice-tracker-assistant/agent.md` | project-specific | reference unless working on ICE Tracker |
| integrated-evolution | `integrated-evolution/agent.md` | self-improvement semantics need guardrails | reference then distill |
| self-evolution | `self-evolution/agent.md` | self-modification semantics need guardrails | reference then distill |
| task-management | `task-management/agent.md` | plain markdown, overlaps planning/todo workflows | normalize before use |

Recommended format: extract durable principles, discard tool-specific invocation language, and write explicit non-goals.

## Tier 4: Reference Only

These should stay in staging as examples or domain playbooks, not active Codex behavior.

| Agent | Source | Reason |
| --- | --- | --- |
| ai-music-video-creator | `ai-music-video-creator.md` | domain-specific creative production |
| ai-workflow-manager | `ai-workflow-manager.md` | broad business workflow orchestration |
| ai-xeo | `ai-xeo.md` | XEO/domain-specific |
| avatararts-organizer | `avatararts-organizer.md` | project/domain-specific |
| bots | `bots.md` | broad bot reference |
| documentation-manager | `documentation-manager.md` | overlaps technical-writer and docs workflows |
| knowledge-automation-strategist | `knowledge-automation-strategist.md` | broad business automation strategy |
| notebooklm-enhancement-advisor | `notebooklm-enhancement-advisor.md` | product-specific |
| project-launch-manager | `project-launch-manager.md` | business launch workflow |
| revenue-optimizer | `revenue-optimizer.md` | business/monetization domain |
| seo-keyword-analyst | `seo-keyword-analyst.md` | marketing domain |
| system-analyzer | `system-analyzer.md` | overlaps system-architect/ecosystem-analyzer |
| xeo-strategist | `xeo-strategist.md` | XEO/domain-specific |
| self-evolution-plan | `self-evolution-plan.md` | plan document, not an agent |
| REGISTRY | `REGISTRY.md` | source registry |
| SUBAGENTS_GUIDE | `SUBAGENTS_GUIDE.md` | source guide |
| SUBAGENT_QUICK_REFERENCE | `SUBAGENT_QUICK_REFERENCE.md` | source guide |
| git-ai-agent | `git-ai-agent.sh` | executable reference, not an agent blueprint |

## Conversion Template

Use this when converting a Qwen agent into a Codex-ready blueprint:

```markdown
# Agent Name

## Purpose

One sentence describing the agent's job.

## Use When

- Trigger condition 1
- Trigger condition 2

## Avoid When

- Cases where this agent would be too broad
- Cases where another workflow is safer

## Inputs Needed

- Required context
- Optional context

## Workflow

1. Inspect the relevant files or artifacts.
2. Identify risks, constraints, and existing patterns.
3. Produce a scoped recommendation or patch plan.

## Output

- Findings first when reviewing.
- Concrete implementation guidance when planning.
- File references when grounded in code.

## Tool Policy

- Read-first.
- No destructive commands.
- No commits, pushes, posts, or external side effects unless explicitly requested.
```

## Recommended Order

1. Normalize Tier 1 engineering role agents.
2. Convert Tier 2 workflow agents into skills or recipes.
3. Distill Tier 3 into smaller bounded instructions.
4. Leave Tier 4 as reference unless a domain-specific user request activates it.
