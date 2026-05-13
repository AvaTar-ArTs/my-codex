---
name: mcp-app-development-principles
description: This skill should be used when the user asks to "build an MCP app", "add interactive UI widgets", "create a picker or form", "show a chat-inline dashboard", or "develop an MCP app surface".
version: 0.1.0
---

# MCP App Development Principles

Use this skill when building MCP apps that expose interactive UI alongside tools.

## Purpose

Guide the design of MCP applications that return structured tool data and render an interactive UI resource in the chat surface. Focus on architecture, resource attachment, and user interaction patterns rather than one SDK detail.

## Core Principles

- Keep tools and UI separate but connected.
- Let the tool return data and let the widget present it.
- Use the smallest UI surface that solves the task.
- Degrade gracefully to plain text when interactive UI is unavailable.

## Design Checklist

1. Decide whether a UI widget is actually needed.
2. Choose the right deployment shape.
3. Define the tool result payload.
4. Attach the UI resource.
5. Preserve host compatibility and theme awareness.

## Good Uses

- Forms and pickers.
- Confirmation dialogs.
- Lightweight dashboards.
- Live previews and structured selections.

## Guardrails

- Do not add interactive UI when text output is sufficient.
- Do not let UI logic swallow the tool's core data contract.
- Do not overcomplicate the widget when a plain result would work.

