---
name: skill-creator-advanced
description: This skill should be used when the user wants a deeper skill-authoring workflow, including drafting skills, writing evals, comparing baseline vs improved behavior, and recording iteration-by-iteration change logs.
---

# Advanced Skill Creator

Use this skill when the user wants to build a skill that is robust enough to
survive real use, not just look good on paper. The focus is on turning a rough
idea into a well-triggered skill, then proving that the skill actually changes
behavior.

## What Makes This Different

This is the more operational version of skill creation:

- It treats a skill as a product, not just a document.
- It asks for concrete triggers, edge cases, and failure modes.
- It checks the skill against real prompts before declaring it ready.
- It keeps a changelog-style record of what changed between iterations.

## Workflow

### 1. Capture intent

Understand the target behavior before writing anything.

- What should the skill enable?
- When should it trigger?
- What output should it produce?
- What should it refuse or avoid?

If the user already provided examples in chat, treat those as the initial
specification.

### 2. Draft the skill

Write the smallest skill that:

- triggers reliably
- tells the model when to use it
- explains the workflow clearly
- keeps the body under control and easy to skim

Prefer a direct, imperative style. Put trigger conditions in the frontmatter
description and keep the body focused on operating behavior.

### 3. Add verification prompts

Write 2-3 realistic prompts that a real user would actually say.

Good prompts are concrete, slightly messy, and likely to expose a weak trigger
or a missing edge case.

For each prompt, capture:

- the prompt itself
- what success looks like
- what failure would look like

### 4. Run a baseline comparison

Compare the new skill against a baseline so you can see whether it actually
changes behavior.

- New skill: compare against no skill if this is the first draft.
- Existing skill: snapshot the previous version and compare against that.

Track the output shape, the reasoning quality, and whether the skill triggers
at the right time.

### 5. Record evaluation artifacts

Keep the work durable by saving artifacts alongside the skill.

Recommended files:

- `evals/evals.json` for the prompt set
- `evals/<iteration>/...` for run outputs
- `timing.json` for run duration and token counts
- `grading.json` for structured scoring
- `benchmark.json` and `benchmark.md` for the aggregate comparison

These files make it much easier to review a skill later without rerunning
everything.

### 6. Refine and repeat

After each run, ask:

- What triggered correctly?
- What failed to trigger?
- Which prompts were ambiguous?
- Which guardrails were too weak?
- Which sections are still redundant?

Then tighten the skill and try again.

### 4. Compare baseline vs improved behavior

If the skill is brand new, compare against no skill. If it is an update,
compare against the previous version.

Look for:

- whether the skill triggers when it should
- whether it avoids triggering when it should not
- whether it produces the expected shape of output
- whether the reasoning is actually improved, not just longer

### 5. Record assertions and results

Write down objective checks when the output can be measured.

Examples:

- file exists
- frontmatter parses
- directory names match skill names
- output contains required sections
- output avoids forbidden content

Keep human judgment for subjective cases like tone, clarity, or design.

### 6. Refine and repeat

If the skill still has loopholes:

- tighten the description
- add a missing guardrail
- simplify a confusing section
- move heavy reference material into a separate file

Repeat until the skill is both useful and stable.

## Change Log Discipline

For each iteration, write a short change log entry with:

- what changed
- why it changed
- what the comparison showed
- what remains risky

Suggested format:

```md
## Iteration 3
- Updated the trigger description to mention both skills and benchmarks.
- Added a JSON artifact list so runs are reproducible.
- Baseline now triggers correctly on prompt X but still misses prompt Y.
- Remaining risk: the eval set is too small to judge rare edge cases.
```

This makes future maintenance much easier, especially when the skill is shared
across multiple ecosystems.

## Quality Checklist

Before you call the skill done, confirm:

- the name is clean and hyphenated
- the trigger description is specific
- the body is not bloated with unrelated examples
- the workflow is reproducible
- the edge cases are named explicitly
- the skill can be reused without the original conversation
- there is a durable log of what changed between versions

## Good Fit

Use this skill when the work is bigger than a single draft and you want the
result to be durable across sessions, not just helpful once.

## What Not To Do

- Do not write a skill that only sounds good in prose.
- Do not skip the baseline comparison.
- Do not treat vague praise as evidence that the skill works.
- Do not let the changelog become a novel; keep it specific and scannable.
