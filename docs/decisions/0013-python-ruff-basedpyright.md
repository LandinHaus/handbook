# 0013 Python: ruff and basedpyright

## Status

Accepted.

## Context

CAD, simulation and data repositories use Python. Strict typing and simplicity limits apply there as in TypeScript.

## Decision

- uv manages every Python project. It commits `uv.lock`, and CI installs with `uv sync --locked`.
- ruff lints and formats. It selects `ALL` minus an ignore list, with one reason per ignored rule.
- Complexity limits are set explicitly: C901 10, PLR0911 6, PLR0912 12, PLR0913 5, PLR0915 50, PLR0917 5.
- Preview rules join only by exact code.
- basedpyright checks types in `recommended` mode, with no baseline file.
- ruff is pinned to an exact version.
- pytest runs the tests, with the coverage floors of [Testing](../testing.md#coverage).

## Consequences

- Existing type errors are fixed, not recorded.
- A new ruff release changes results only through a deliberate pin bump.

## Rejected

- pip with pip-compile or `uv pip compile` lockfiles: one lock per requirements file, kept in step by hand, and a second tool beside uv.
- basedpyright `standard` with a baseline: it tolerates existing errors.
- mypy strict: slower, and it has no baseline tool.
