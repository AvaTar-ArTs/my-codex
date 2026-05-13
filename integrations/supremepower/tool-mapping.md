# Codex Superpowers — Tool Mapping Reference

## Claude Code → Codex Tool Mappings

| Claude Code Tool | Codex Equivalent | Notes |
|-----------------|-----------------|-------|
| `TodoWrite` | Structured markdown checklists | Use `- [ ]` format in responses |
| `Task` (subagents) | Agent tool | Use `agent` tool with `subagent_type` parameter |
| `Skill` tool | Skill tool | Same concept, native support |
| `Read` tool | read_file tool | Same functionality |
| `Write` tool | write_file tool | Same functionality |
| `Edit` tool | edit tool | Same functionality |
| `Bash` tool | run_shell_command tool | Same functionality |
| `Grep` tool | grep_search tool | Same functionality |
| `Glob` tool | glob tool | Same functionality |
| `mcp__*` tools | mcp__* tools | Same MCP tool protocol |

## Gemini Supremepower → Codex Mappings

| Gemini Concept | Codex Equivalent |
|---------------|-----------------|
| `/sp:agents` | `codex-sp agents` |
| `/sp:skills` | `codex-sp skills` |
| `gemini-sp` wrapper | Not needed — Codex has native Skill/Agent tools |
| Extension MCP server | Not needed — Codex loads skills natively |
| `activate_agents` MCP tool | Use Agent tool directly |
| `list_skills` MCP tool | `codex-sp skills` or `codex-sp bootstrap` |
| `get_agent_persona` MCP tool | Read `~/.codex/agents/<name>/agent.md` |

## Codex Superpowers → Codex Mappings

| Codex Command | Codex Equivalent |
|--------------|-----------------|
| `superpowers-codex bootstrap` | `codex-sp bootstrap` |
| `superpowers-codex find-skills` | `codex-sp skills` |
| `superpowers-codex use-skill <name>` | `codex-sp use <name>` |

## Skill-Specific Tool Requirements

### When Skills Reference Missing Tools

When a superpowers skill references a Claude Code tool you don't have:

1. **Check this mapping first** for the closest equivalent
2. **Adapt the methodology** — the skill's process matters more than the specific tool
3. **Announce the adaptation** — "Using [Codex tool] as equivalent to [Claude tool]"

### Examples:
- Skill says "use TodoWrite to track steps" → Create a markdown checklist in your response
- Skill says "dispatch a subagent via Task tool" → Use the Agent tool with appropriate type
- Skill says "read the skill file via Read tool" → Use the Skill tool to load it

## File Locations Quick Reference

```
~/.codex/
├── superpowers/skills/        # 17 superpowers skills
├── skills/                    # 44 regular skills
├── agents/                    # 12 specialist agents + 14 existing agents
├── commands/                  # 3 slash commands
├── rules/                     # 4 .mdc rules
├── scripts/codex-sp            # Superpowers orchestrator CLI
└── integrations/supremepower/ # Adapted supremepower files
```
