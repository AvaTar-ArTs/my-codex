---
name: telegram-configure
description: This skill should be used when the user wants to save a Telegram bot token, inspect access policy, or lock the channel down after pairing.
---

# Telegram Channel Setup

Configure the Telegram bot token and review the access state. Push toward a
locked allowlist after pairing, rather than leaving pairing enabled.

## Core Rules

- Only save a token pasted by the user in the terminal session.
- Protect the token with `chmod 600`.
- Read the allowlist and explain who can already reach the bot.
- Recommend switching from pairing to allowlist once the list is complete.

## State

Read these files:

- `~/.claude/channels/telegram/.env`
- `~/.claude/channels/telegram/access.json`

## Status Flow

With no arguments:

1. Check whether `TELEGRAM_BOT_TOKEN` is set.
2. Report the DM policy.
3. Report the allowlist and any pending pairings.
4. End with a concrete next step.

## Save Token

When the user provides a token:

1. Create `~/.claude/channels/telegram/`.
2. Read the existing `.env` if present.
3. Update or add `TELEGRAM_BOT_TOKEN=...`.
4. Write it back without quotes.
5. `chmod 600` the file.
6. Tell the user the server will need a restart or reload if it already ran.

## Clear Token

If the user says `clear`, remove the token line or delete the file if it is
the only content.

## Lockdown Guidance

Always frame pairing as a temporary capture mode:

- It is for learning Telegram user IDs you do not already know.
- Once the allowlist is complete, recommend `allowlist`.
- If the user asks who can reach the bot, list the current allowlist and ask
  whether it is complete.

## Implementation Notes

- Missing files are not errors.
- Preserve unrelated `.env` keys.
- Keep the status summary short and explicit.
