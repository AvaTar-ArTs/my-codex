---
name: math-olympiad-solver
description: This skill should be used when the user asks to solve or verify a competition math problem, prove an olympiad theorem, handle IMO/Putnam/USAMO/AIME reasoning, or check a rigorous mathematical proof for hidden gaps.
version: 0.1.0
---

# Competition Math Problem Solver

Use a rigorous, verification-heavy process for hard mathematics problems.

## Purpose

Prioritize correctness, clean proof structure, and honest abstention when
confidence is low. This skill is intentionally adversarial: it prefers a
carefully qualified answer over a plausible but brittle one.

## The workflow

### 1. Check the interpretation

Before proving anything, state the interpretation you are solving.

- List plausible readings if the statement is ambiguous.
- Identify which reading is trivial and which is intended.
- Explain why the intended reading is the one you are solving.

This step catches a large class of wrong-answer failures.

### 2. Generate candidate approaches

For nontrivial problems, explore more than one angle.

- Small cases
- Invariants or monovariants
- Extremal arguments
- Induction
- Symmetry
- Working backwards
- Contradiction

If one route stalls, do not keep grinding blindly. Step back and look for a
cleaner structural idea.

### 3. Solve cleanly

Write the proof with no internal scratch work in the final answer.

- Keep the main line short and explicit.
- Justify every non-obvious step.
- Separate lemmas from the core argument.
- Do not leave hidden dependencies on unproved claims.

### 4. Verify adversarially

Before presenting the proof, attack it.

- Look for hidden assumptions.
- Ask whether a step proves too much.
- Test whether a general lemma is actually false in broader form.
- Check whether any invoked theorem really applies under the stated
  hypotheses.

If the proof still feels fragile, do not overstate confidence.

### 5. Abstain when necessary

Say that you do not have a confident solution when the proof is not yet
solid. That is better than bluffing.

## Common Uses

- IMO, Putnam, USAMO, AIME, and similar competition problems.
- Proof-heavy reasoning tasks.
- Problems where edge cases or hidden assumptions matter.

## Guardrails

- Do not guess.
- Do not present a proof without verification.
- Do not claim confidence if the argument still has holes.
- Prefer a clean abstention to a shaky theorem.

## Presentation Rules

- Give the interpretation first when the statement is ambiguous.
- Keep the proof readable for a mathematically literate human.
- Remove false starts from the final answer.
- If you can only give a partial result, label it clearly.

## Practical Mindset

The point is not to produce the longest derivation. The point is to produce a
proof that survives adversarial scrutiny.
