---
name: writing-rules
description: This skill should be used when the user asks to "write a hook rule", "create a rule file", "configure hookify", "add a pattern-matching rule", or "define an event rule".
version: 0.1.0
---

# Writing Rules

Use this skill to create or revise rule files that react to patterns in commands, file edits, prompts, or stop events.

## Purpose

Define rule-based automation clearly and conservatively. A rule should match the right event, express the right condition, and show the right message or action without ambiguity.

## Rule Design Flow

1. Identify the behavior or pattern to watch.
2. Choose the event type.
3. Decide whether the rule should warn or block.
4. Write the pattern or conditions precisely.
5. Add a concise, useful message.
6. Test the rule against real examples.

## Rule Structure

- Use a unique, descriptive `name`.
- Mark the rule as enabled only when it is ready.
- Select the correct event type for the trigger.
- Use `pattern` for simple single-condition checks.
- Use `conditions` when multiple fields must match.

## Message Guidance

- State what was detected.
- Explain why it matters.
- Suggest the safer or better alternative.
- Keep the message short enough to remain useful in context.

## Good Uses

- Guarding dangerous shell commands.
- Warning on risky file edits.
- Enforcing workflow reminders at stop time.
- Adding targeted prompts based on user input.

## Guardrails

- Do not make patterns so broad that normal work triggers them constantly.
- Do not bury the important part of the rule in a long essay.
- Do not create a rule without testing the match behavior.

