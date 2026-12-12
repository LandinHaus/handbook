# 0019 Zero-build repositories

## Status

Accepted.

## Context

Some TypeScript repositories have no build step and ship no runtime dependencies. Orca plugins are such repositories. Orca loads their TypeScript sources as committed. They have no package graph to order, no browser tests and no toolchain beyond Node.js and a few dev tools. pnpm workspaces, Vitest and a dev container add setup and upkeep there without adding a check.

## Decision

- A zero-build repository holds TypeScript that runs as committed through Node.js type stripping. It has no build or bundle step and no `dependencies` in its `package.json`.
- Dev tools, such as TypeScript and Oxlint, are `devDependencies`.
- Tests run on `node:test`.
- Coverage comes from `node --test --experimental-test-coverage`, with the line, branch and function floors of [Testing](../testing.md#coverage) as `--test-coverage-lines`, `--test-coverage-branches` and `--test-coverage-functions`.
- npm, which ships with Node.js, installs the dev tools from `package-lock.json` with `npm ci --ignore-scripts`.
- `.npmrc` sets `min-release-age=3`, the same 3-day cooldown as pnpm and Dependabot.
- The repository ships no dev container.
- Every other decision holds, such as [0001](0001-typescript-on-node.md), [0012](0012-oxlint-and-biome.md) and [0015](0015-shared-ci-workflows.md).
- A repository that gains a build step or a runtime dependency follows [0002](0002-pnpm-workspaces.md), [0011](0011-vitest-playwright-axe.md) and [0014](0014-dev-containers.md).

## Consequences

- This covers CedarLoom/orca-cedarloom, CedarLoom/orca-cswap and CedarLoom/orca-ponytail.
- npm has no catalogs. Each repository bumps its few dev tools on its own.
- Unattended agent workers still run inside a container or VM by [0017](0017-agent-worker-isolation.md). The agent host provides it, because the repository ships none.
- A test that needs a browser moves the repository to Vitest by [0011](0011-vitest-playwright-axe.md).

## Rejected

- pnpm, Vitest and a dev container in these repositories: tooling and upkeep for checks that Node.js already runs.
- A departure row per repository in [Open questions](../open-questions.md): agents read a departure as work and migrate the repository.
- Plain JavaScript without dev tools: [0001](0001-typescript-on-node.md) keeps TypeScript strict, and Oxlint still checks the code.
