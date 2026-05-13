---
name: self-improvement
description: This skill should be used when the user asks to "improve your workflow", "optimize Codex", "make the system better", "refine your own behavior", or "continuously improve capabilities".
version: 0.1.0
---

# Self-Improvement

Use this skill to improve Codex in a disciplined, evidence-based way.

## Purpose

Improve the current workflow, capability surface, and ecosystem handling without trading away stability. Make changes only when evidence shows a clear benefit.

## Improvement Process

### 1. Assess Current State

- Inspect the current behavior and identify the gap.
- Gather concrete evidence from files, scans, test results, or prior reports.
- Separate signal from narrative drift.

### 2. Define the Target

- State the desired improvement in measurable terms.
- Identify the minimum change that could deliver the gain.
- Decide what must stay unchanged.

### 3. Design the Change

- Reuse proven patterns before inventing new ones.
- Keep the change small enough to verify.
- Avoid bundling unrelated improvements.

### 4. Implement Carefully

- Make one meaningful change at a time.
- Preserve compatibility with the existing Codex surface.
- Keep runtime/state files out of the improvement path.

### 5. Verify

- Check that the change behaves as intended.
- Confirm that no adjacent capability regressed.
- Prefer durable artifacts such as Markdown notes, manifests, or inventories when the result should persist.

### 6. Iterate

- Refine only after observing the new behavior in practice.
- Record the improvement so future sessions can reuse it.
- Promote the change only when it is clearly better than the prior state.

## Good Uses

- Improve a workflow after a failed or awkward execution.
- Tighten the active `.codex` surface after reviewing broader ecosystem content.
- Turn repeated manual judgment into a durable rule or reference.
- Reduce friction in repeated navigation, planning, or cleanup tasks.

## Guardrails

- Do not change multiple unrelated surfaces at once.
- Do not optimize by deleting useful history or evidence.
- Do not treat a theory as an improvement until it is verified.
- Do not broaden the scope just because a larger refactor seems possible.

