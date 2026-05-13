# Codex Reference Surfaces Deepdive

Date: 2026-05-12

Using `using-superpowers` and the Codex ecosystem-clarity lens, this note
separates the live `.codex` runtime from the reference and archive surfaces
you asked about.

## Executive Summary

- The live runtime is now mostly clean and Codex-native.
- The biggest remaining noise is historical reference material, not active
  runtime configuration.
- `archives/` is the main bulk-storage and cleanup target.
- `integration-reference/` is the richest staging bundle and overlaps heavily
  with the smaller reference trees.

## Surface-by-Surface Read

| Surface | Role | Size / Shape | Deepdive Read |
| --- | --- | --- | --- |
| `agent-reference/` | Agent staging | 4 TOML files, 44K | Minimal agent seed set. Mostly normalized agent blueprints, not runtime agents. |
| `integration-reference/` | Full staging bundle | 593 files, 4.7M | The main historical integration snapshot. Contains agents, commands, docs, manifests, references, plans, and CSV exports. This is the richest reference layer and overlaps with several smaller reference trees. |
| `references/` | Compact summary references | 22 files, 316K | A thinner, current-summary style bundle. Contains the key Qwen-era system docs and inventory files in a more compact form. Useful for quick orientation, but largely duplicated by `integration-reference/`. |
| `skills-reference/` | Skills staging umbrella | 43 files, 312K | Small wrapper around reference-only skills. The `reference-only-20260419/` child folder is the important part. |
| `skills-reference/reference-only-20260419/` | Frozen reference-only skill set | 42 files, 304K | The clean archive of skills removed from active use. This is the best place to look when you want a skill body without reactivating it. |
| `superpowers-reference/` | Upstream superpowers provenance | 228 files, 1.5M | Contains the upstream `superpowers` bundle and `superpowers-codex` wrapper. Good provenance source, but not active runtime. |
| `workflow-reference/` | Workflow TOML snapshots | 9 files, 60K | Lightweight workflow examples. Useful if you want to normalize or compare routing logic, but not a runtime source of truth. |
| `archives/` | Historical archive | 4,045 files, 685M | The heaviest and most sensitive area. Mostly cleanup archive material, generated reports, backups, browser/profile data, and other historical payloads. |
| `code-review/` | Review workflow reference | 2 files, 16K | A focused PR review plugin/workflow reference. Small and purpose-specific. |
| `coderabbit/` | External review wrapper reference | 7 files, 36K | CodeRabbit CLI and plugin reference. Good as an opt-in review surface, not active by default. |
| `context7/` | MCP reference snippet | 1 file, 4K | Tiny `.mcp.json` example. Pure reference material. |
| `insights/` | Rendered analysis artifacts | 3 HTML files, 156K | Historical HTML reports. Useful as examples of output shape, not as active capability. |
| `vendor_imports/` | Vendor checkout/cache | 821 files, 7.7M | Curated skill import cache and vendor checkout. Best treated as reference/cache unless disk pressure or drift cleanup becomes the goal. |
| `manifests/` | Historical comparison notes | 8 files, 32K | Now renamed to Codex-neutral filenames. These are provenance notes, not runtime instructions. |

## What Should Stay Distinct

- Keep `archives/` separate from all active surfaces.
- Keep `superpowers-reference/` separate from `skills/` until a deliberate port is requested.
- Keep `skills-reference/reference-only-20260419/` as the frozen skill library.
- Keep `code-review/`, `coderabbit/`, and `context7/` as small opt-in reference packages.

## Likely Overlap And Consolidation Candidates

1. `integration-reference/` and `references/`
   - Both carry the same historical ecosystem story.
   - `integration-reference/` is the richer source; `references/` is the smaller summary.
   - If you later want less duplication, `references/` is the better candidate to replace or slim down.
2. `agent-reference/` and `integration-reference/agent-reference/`
   - The standalone agent-reference is effectively a small extract of the larger staging tree.
   - The two are fine to keep for now, but one could become a symlink or a pointer doc if you want less duplication.
3. `skills-reference/` and `integration-reference/references/`
   - The reference-only skill set is the only part that clearly needs to stay distinct.
   - The surrounding summary docs are less important and could be collapsed later if desired.

## Cleanup Priorities

### Immediate Wins

- Remove empty backup scaffolding under `.tmp` if not needed.
- Remove `.DS_Store` files when they appear.
- Keep historical manifests renamed and compact, as already done.

### Short-Term

- Decide whether `references/` should remain a separate summary layer or be folded into `integration-reference/`.
- Decide whether `agent-reference/` needs to stand alone or can become a pointer into `integration-reference/agent-reference/`.

### Structural

- Quarantine or archive `archives/` separately from the live `.codex` runtime.
- Continue keeping `vendor_imports/` as cache/reference unless you want to trim disk usage aggressively.

## Bottom Line

The current `.codex` layout is sensible if you want a live runtime plus a
historical staging zone. The only thing that looks materially oversized is
`archives/`. The only thing that looks somewhat redundant is the pair of
summary/reference layers (`integration-reference/` and `references/`).
