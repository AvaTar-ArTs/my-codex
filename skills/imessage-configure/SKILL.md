---
name: imessage-configure
description: This skill should be used when the user wants to check iMessage setup, confirm Full Disk Access, or review who can reach the channel.
---

# iMessage Channel Setup

Configure the environment around the iMessage channel and orient the user on
the access model. There is no token file here; the important question is
whether the machine can read Messages and whether the allowlist is correct.

## Core Rules

- Prefer allowlist-first guidance.
- Treat pairing as a temporary capture mode, not a steady state.
- Explain the trust boundary in plain language.
- Keep the state summary short and actionable.

## Status Checks

When the user provides no arguments:

1. Check whether `~/Library/Messages/chat.db` is readable.
2. Read `~/.claude/channels/imessage/access.json`.
3. Report:
   - whether Full Disk Access is needed
   - the current DM policy
   - allowed sender handles
   - pending pairing codes, if any

## Guidance

Recommend the following based on state:

- If the database is unreadable, instruct the user to grant Full Disk Access.
- If the policy is already `allowlist`, confirm that self-chat and allowed
  contacts should work.
- If the policy is `pairing`, point out that the channel will auto-reply to
  contacts and should generally be switched back to `allowlist`.

## Implementation Notes

- Missing `access.json` means default allowlist-first behavior.
- There is no token to save for iMessage.
- If the user wants someone else to reach the assistant, they should add
  the sender handle explicitly rather than reopening pairing unless they
  truly need a temporary capture window.
