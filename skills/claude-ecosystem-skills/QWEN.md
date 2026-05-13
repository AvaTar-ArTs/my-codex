# Claude Skills - NotebookLM Integration

## Overview

The `.claude/skills/notebooklm` directory contains a sophisticated Claude Code skill that enables direct integration with Google's NotebookLM. This skill allows Claude Code to query NotebookLM for source-grounded, citation-backed answers from your uploaded documents, dramatically reducing hallucinations and improving accuracy.

## Core Purpose

This skill bridges Claude Code and Google NotebookLM to provide:
- Direct querying of NotebookLM notebooks from Claude Code
- Source-grounded responses based exclusively on your uploaded documents
- Reduced hallucinations by relying on documented information
- Automated browser interactions for seamless integration
- Library management for organizing multiple notebooks

## Architecture

### Key Components

1. **Skill Interface (`SKILL.md`)**: Defines how Claude Code interacts with the skill
2. **Runner (`scripts/run.py`)**: Ensures all scripts run in the correct virtual environment
3. **Authentication Manager (`scripts/auth_manager.py`)**: Handles Google login and browser state
4. **Notebook Manager (`scripts/notebook_manager.py`)**: Manages your library of notebooks
5. **Question Interface (`scripts/ask_question.py`)**: Queries NotebookLM and retrieves answers
6. **Export Manager (`scripts/export_manager.py`)**: Generates reports and exports data
7. **Query History (`scripts/query_history.py`)**: Tracks all queries for analytics
8. **Batch Query (`scripts/batch_query.py`)**: Runs multiple queries in sequence

### Data Storage

All data is stored locally within the skill directory:
- `data/library.json` - Notebook metadata and library
- `data/query_history.json` - Query tracking data
- `data/auth_info.json` - Authentication status
- `data/browser_state/` - Browser cookies and session data
- `exports/` - Generated reports and export files

## Usage

### Prerequisites

- Local Claude Code installation (does not work in web UI due to sandbox restrictions)
- Google account with NotebookLM access
- Git for initial setup

### Installation

```bash
# Create skills directory if it doesn't exist
mkdir -p ~/.claude/skills

# Clone the repository
cd ~/.claude/skills
git clone https://github.com/PleasePrompto/notebooklm-skill notebooklm

# Claude Code will automatically recognize the skill
```

### Basic Workflow

1. **Authentication Setup**:
   ```bash
   python scripts/run.py auth_manager.py setup
   # Browser opens for Google login
   ```

2. **Add Notebooks to Library**:
   ```bash
   # Smart add (queries notebook to discover content)
   python scripts/run.py ask_question.py --question "What is this notebook about?" --notebook-url "https://notebooklm.google.com/notebook/..."
   # Then add with discovered information
   python scripts/run.py notebook_manager.py add --url "..." --name "..." --description "..." --topics "..."
   
   # Or manual add
   python scripts/run.py notebook_manager.py add --url "URL" --name "Name" --description "Description" --topics "topic1,topic2"
   ```

3. **Query Notebooks**:
   ```bash
   # Query active notebook
   python scripts/run.py ask_question.py --question "Your question here"
   
   # Query specific notebook
   python scripts/run.py ask_question.py --question "..." --notebook-id NOTEBOOK_ID
   ```

4. **Manage Library**:
   ```bash
   # List notebooks
   python scripts/run.py notebook_manager.py list
   
   # Set active notebook
   python scripts/run.py notebook_manager.py activate --id NOTEBOOK_ID
   
   # Search notebooks
   python scripts/run.py notebook_manager.py search --query "keyword"
   ```

### Advanced Features

#### Batch Queries
Run multiple queries in sequence:
```bash
# From file
python scripts/run.py batch_query.py run --questions-file questions.txt --notebook-id ID

# From command line
python scripts/run.py batch_query.py run --questions "Q1" "Q2" --notebook-id ID
```

#### Export and Reporting
Generate comprehensive reports:
```bash
# Notebook summary
python scripts/run.py export_manager.py summary --notebook-id ID

# Markdown report
python scripts/run.py export_manager.py report --notebook-id ID

# Full library export
python scripts/run.py export_manager.py export-all
```

#### Query History
Track and analyze your queries:
```bash
# Recent queries
python scripts/run.py query_history.py list --limit 20

# Statistics
python scripts/run.py query_history.py stats

# Search history
python scripts/run.py query_history.py search --keyword "topic"
```

### Claude Code Integration

Once installed, you can interact with the skill directly in Claude Code:
- "What are my skills?" - Claude will list the NotebookLM skill
- "Query my React documentation about hooks" - Claude will use the skill to query the appropriate notebook
- "Add this NotebookLM link to my library" - Claude will help you add notebooks
- "Show my NotebookLM notebooks" - Claude will list your library

## Technical Details

### Browser Automation
The skill uses Patchright (a Playwright-based library) for browser automation with anti-detection features:
- Real Google Chrome installation (not Chromium) for reliability
- Human-like typing speeds and interaction patterns
- Persistent browser profiles for consistent fingerprinting
- Cookie injection workaround for session persistence

### Environment Management
- Self-contained virtual environment (`.venv/`)
- Automatic dependency installation
- Isolated from system Python environment
- Chrome browser installation included

### Security Features
- All data stored locally
- Authentication state encrypted in browser profile
- `.gitignore` protects sensitive data from accidental commits
- No external API calls or data transmission

## Troubleshooting

Common issues and solutions:

- **ModuleNotFoundError**: Always use `python scripts/run.py [script]` instead of calling scripts directly
- **Authentication fails**: Browser must be visible for initial setup
- **Rate limits**: Free Google accounts have daily query limits (50/day)
- **Browser crashes**: Run `python scripts/run.py cleanup_manager.py --preserve-library`
- **Not working in web UI**: Skill requires local Claude Code installation due to network access requirements

## Limitations

- Works only with local Claude Code installations (not web UI)
- Each query opens a fresh browser session (no persistent chat context)
- Rate-limited by Google's free NotebookLM tier
- Requires manual upload of documents to NotebookLM first
- Browser overhead adds a few seconds per query

## Best Practices

1. Always use the `run.py` wrapper: `python scripts/run.py [script]`
2. Check authentication status before operations: `python scripts/run.py auth_manager.py status`
3. Include context in questions since each query is independent
4. Use batch queries for comprehensive research sessions
5. Generate reports to document your research
6. Monitor query history for usage patterns
7. Use smart add feature to automatically discover notebook content

This skill transforms Claude Code into a powerful research assistant that can access your personal knowledge base in NotebookLM, providing accurate, source-grounded answers based on your specific documentation.