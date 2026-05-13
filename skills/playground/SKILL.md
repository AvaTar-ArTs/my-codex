---
name: playground
description: This skill should be used when the user asks to "make a playground", "build an interactive explorer", "create a visual tool", or "generate a self-contained HTML demo".
version: 0.1.0
---

# Playground Builder

Build self-contained HTML playgrounds that let a user explore a topic visually and copy the result back into Claude.

## Purpose

Turn a large or visual decision space into an interactive single-file tool with controls, live preview, and prompt output.

## How to Work

1. Identify the best playground type for the request.
2. Build a single HTML file with inline CSS and JS.
3. Keep the preview live and the prompt output actionable.
4. Include sensible defaults and a few presets.
5. Open the file in the browser if needed.

## Design Goals

A good playground should feel like a tool, not a demo:

- fast to scan
- obvious to manipulate
- useful in one pass
- easy to copy results from
- self-contained enough to move around

If the user can understand the interface in seconds, the design is on the
right track.

## Core Requirements

- Use one HTML file.
- Keep the UI interactive and immediate.
- Include a prompt output area and a copy button.
- Prefer dark, polished, low-chrome styling.
- Make the controls descriptive instead of cryptic.
- Keep the prompt output easy to paste back into a follow-up conversation.
- Avoid external dependencies unless absolutely necessary.

## Common Uses

- Design explorers.
- Data or query builders.
- Concept maps.
- Document critique workflows.
- Diff review or code-map viewers.

## Suggested Layout

Use a predictable layout unless the task needs something more novel:

1. Header with title and short explanation
2. Left or top control panel
3. Main preview or visualization area
4. Output / copy panel
5. Optional preset strip or example chooser

This keeps the tool readable when the user revisits it later.

## Interaction Patterns

Good playgrounds usually include:

- sliders for numeric range tuning
- toggles for mode switches
- text fields for labels or prompts
- preset buttons for common scenarios
- a copy button for the generated output

If the playground produces text, show the exact output the user would copy.
If it produces a structure or layout, show the preview and the serialized
version side by side.

## Visual Style

Prefer:

- clear contrast
- strong hierarchy
- subtle depth
- responsive spacing
- minimal chrome

Avoid:

- bland default form layouts
- too many panel borders
- dense controls without labels
- hidden state that the user cannot see

## Implementation Notes

- Keep everything in one HTML file unless the user explicitly asks for more.
- Inline CSS and JavaScript are usually enough.
- Use accessible labels and keyboard-friendly controls.
- Make the initial state useful without requiring tuning first.
- If the request is text-heavy, let the prompt output be the primary artifact.

## Quality Check

Before calling it done, verify:

- the file opens cleanly in a browser
- the controls actually change the preview
- the output can be copied
- the layout still works on a smaller screen
- the default state demonstrates the point of the tool

## What Not To Do

- Do not build a static mockup when the user asked for an interactive tool.
- Do not hide the generated output behind extra clicks.
- Do not make the controls so clever that they become hard to understand.
- Do not pull in a framework unless the task truly needs it.
