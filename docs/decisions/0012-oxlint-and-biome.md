# 0012 Oxlint and Biome

## Status

Accepted.

## Context

The linter must run type-aware rules on the current TypeScript. The formatter must cover every file type. Simple code stays simple only when limits hold from the first commit.

## Decision

- Oxlint with `oxlint-tsgolint` is the linter. Type-aware rules are errors.
- Biome is the formatter for every file type it supports, with a line width of 120.
- Biome lints only CSS and JSON, which Oxlint does not cover.
- Simplicity limits are errors from the first commit, with no suppression file:
  - `complexity` 10 (McCabe, after NIST SP 500-235)
  - `max-depth` 3
  - `max-lines-per-function` 50, blank lines and comments skipped
  - `max-params` 4
- Rules such as `no-nested-ternary`, `no-explicit-any`, `no-non-null-assertion` and `ban-ts-comment` are errors. Unused disable comments are reported.
- Oxlint `import/no-cycle` and `no-restricted-imports` enforce the layers (see [Principles](../principles.md#layers)).
- knip reports dead code and unused dependencies with `--max-issues 0`.
- jscpd finds duplicated code. New repositories run it without a baseline.
- stylelint checks component CSS: no raw colors, no undefined tokens.

## Consequences

- One line width in every repository, so a file moved between repositories keeps its format.
- Biome flattens nested Markdown front matter, so a repository with such files excludes `.md` and `.mdx` from formatting.
- A rule in a nursery group joins once it is stable.

## Rejected

- typescript-eslint: when evaluated, its peer range did not cover the TypeScript in use.
- Line width 100: long type signatures and schema chains wrap into more lines.
- Biome as TypeScript linter: when evaluated, its type-aware promise rules sat in the nursery group.
- Prettier: a second formatter beside Biome.
- oxfmt: not yet 1.0.
- eslint-plugin-sonarjs through Oxlint plugins: alpha, no typed rules, source-available license.
- `max-statements`: no evidence for a useful limit.
- dependency-cruiser: built against an older TypeScript, and Oxlint import rules cover the same checks.
- Baseline files in new repositories: they hide the first violations.
