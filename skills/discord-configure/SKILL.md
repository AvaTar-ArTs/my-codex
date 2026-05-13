---
name: discord-configure
description: This skill should be used when the user wants to configure the Discord channel token, inspect access policy, or lock the channel down after pairing.
---

# Discord Channel Setup

Configure the Discord bot token and review the local access policy. This
skill is deliberately opinionated: it should push the user toward a locked
allowlist rather than leaving pairing enabled.

## Core Rules

- Only save tokens pasted by the user in the terminal session.
- Treat the token as a credential and chmod the `.env` file to `600`.
- Read the access file and explain the current trust boundary.
- Proactively recommend moving from `pairing` to `allowlist`.

## State

Read these files:

- `~/.claude/channels/discord/.env`
- `~/.claude/channels/discord/access.json`

The token file is optional. The access file may be missing and should be
treated as defaults.

## Status Flow

When the user provides no arguments:

1. Check whether `DISCORD_BOT_TOKEN` is set.
2. Report the DM policy.
3. Report the allowlist and pending pairings.
4. End with a concrete next step:
   - no token: ask for the token
   - token set and pairing active: tell the user to pair and then lock down
   - allowlist already set: confirm the locked state

## Save Token

When the user provides a token:

1. Create `~/.claude/channels/discord/`.
2. Read any existing `.env`.
3. Update or add `DISCORD_BOT_TOKEN=...`.
4. Write it back without quotes.
5. `chmod 600` the file.
6. Tell the user the server will need a reload if it already booted.

## Clear Token

If the user says `clear`, remove the token line or delete the file if it is
the only content.

## Lockdown Guidance

Always frame pairing as temporary:

- It is for capturing sender IDs you do not already know.
- Once the allowlist is populated, recommend `allowlist`.
- If the user asks who can reach the bot, list the current allowlist and ask
  whether that is complete.

## Implementation Notes

- Missing files are not errors.
- Preserve unrelated keys when rewriting `.env`.
- Keep the status summary terse and actionable.
