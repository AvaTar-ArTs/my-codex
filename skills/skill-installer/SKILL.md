---
name: skill-installer
description: This skill should be used when the user asks to "list installable skills", "install a curated skill", "install a skill from GitHub", "install from a repo path", or "show available skills".
metadata:
  short-description: Install Codex skills from curated or GitHub sources
version: 0.1.0
---

# Skill Installer

Install skills into `$CODEX_HOME/skills` from a curated GitHub list or from any GitHub repository path that contains a skill directory.

Use this skill as the entry point whenever the user wants to discover installable skills, add one skill, or import multiple skills from a repo. Keep the workflow deterministic: list first when the user has not named a target, then install only the requested skill or paths.

## Purpose

This skill exists to make skill installation predictable and low-risk.
It should help the user:

- discover what is available
- understand what is already installed
- install only the requested items
- avoid overwriting existing skills
- keep the skill namespace clean

## Core workflow

1. Determine whether the user wants discovery or installation.
2. For discovery, list skills from the curated source by default.
3. For experimental content, list from `skills/.experimental` instead of `skills/.curated`.
4. For installation, resolve the GitHub repo path or direct GitHub URL.
5. Install into `$CODEX_HOME/skills/<skill-name>` unless the user supplies a different destination.
6. After a successful install, tell the user: `Restart Codex to pick up new skills.`
7. If anything fails, report the exact path or network issue rather than guessing.

## Discovery

Use `scripts/list-skills.py` to inspect what is available.

- Default source: `openai/skills` at `skills/.curated`
- Experimental source: `openai/skills` at `skills/.experimental`
- JSON mode: `--format json`

When listing, include already-installed annotations so the user can see what is new versus already present. If the GitHub listing cannot be fetched, report the error clearly and stop rather than guessing.

### Good discovery output

Show:

- skill name
- source path
- whether it is already installed
- a brief note if it looks experimental or curated

If there are many entries, keep the list sorted and scannable.

## Installation

Use `scripts/install-skill-from-github.py` for installs from GitHub.

Common forms:

- `--repo <owner>/<repo> --path <path/to/skill>`
- `--url https://github.com/<owner>/<repo>/tree/<ref>/<path>`
- multiple `--path` values when installing several skills from one repo

The installer should:

- validate that the selected path is a relative path inside the repo
- require `SKILL.md` in the chosen directory
- refuse to overwrite an existing destination
- default to `main` unless the user specifies another ref
- prefer direct download for public repos
- fall back to sparse Git checkout if download fails with auth or permission errors

### Installation checklist

Before installing, confirm:

- the repo and path are correct
- the target directory name is acceptable
- the destination does not already exist
- the install source is trustworthy
- the user wants one skill or several

During installation, preserve the source layout exactly enough that the skill
still reads naturally in Codex after the copy.

## Runtime expectations

Treat the helper scripts as the source of truth for install logic. Do not reimplement their network, archive extraction, or Git fallback behavior in chat unless the user specifically asks for an explanation.

Because the scripts use network access, request escalation before running them in the sandbox. If a user asks for a list or install and the command fails for sandbox or network reasons, surface the failure plainly and retry only with the appropriate approval path.

## Failure handling

If installation fails, identify which stage failed:

- discovery
- URL parsing
- repo fetch
- path validation
- destination collision
- file copy

Then tell the user the smallest next step that would fix it.

## Communication

When listing skills, present a numbered list and note which ones are already installed.

When installing skills, confirm the installed name and destination path. If the user asked for several skills, summarize each one after the install completes.

If the user gave a whole repo and several paths, group the results by destination and call out any paths you skipped.

## Additional resources

- `scripts/list-skills.py` - list curated or experimental skills from GitHub
- `scripts/install-skill-from-github.py` - install one or more skills from a GitHub repo or URL
- `scripts/github_utils.py` - shared GitHub request helpers

## Guardrails

- Do not overwrite existing skills silently.
- Do not install from a path you have not validated.
- Do not invent a curated source that is not actually available.
- Do not claim success if the destination path is missing.
