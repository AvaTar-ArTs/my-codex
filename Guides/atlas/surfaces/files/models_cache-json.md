# `models_cache.json`

## What It Is
Cached model metadata and selection hints.

## Why It Matters
This cache can influence what the runtime thinks is available or preferred.

## What To Notice
- It is cache data, so the useful question is whether it still matches reality.
- Compare it with the live config if model availability looks surprising.
- It belongs in the state/provenance layer, not in the human-authored docs layer.

## When To Use It
Use it when model selection looks off or you want to verify cached availability.

## Example
If a model choice seems stale, inspect the cache before rewriting the higher-level docs.

## Related Surfaces
- ../sections/state.md
- ../sections/artifacts.md
- ../config-toml.md
- ../README.md
