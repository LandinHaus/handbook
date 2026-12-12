# 0019 Zero-build repositories

## Status

Accepted.

## Context

Some JavaScript repositories have no build step and ship no runtime dependencies. Orca plugins load their TypeScript sources as committed, and script repositories run a few checks with Node.js alone. They have no package graph to order, no browser tests and no toolchain beyond Node.js. pnpm workspaces, Vitest and a dev container add setup and upkeep there without adding a check.

## Decision

- A zero-build repository holds JavaScript or TypeScript that runs as committed. It has no build or bundle step and no `dependencies` in any `package.json`.
- Dev tools, such as TypeScript and Oxlint, may stay as `devDependencies`.
- Tests run on `node:test`, with Node.js type stripping for TypeScript.
- npm, which ships with Node.js, installs the dev tools from `package-lock.json` with `npm ci --ignore-scripts`. A repository without dev tools has no `package.json`.
- The repository ships no dev container.
- Every other decision holds, such as the Node.js line of [0001](0001-typescript-on-node.md) and the shared CI of [0015](0015-shared-ci-workflows.md).
- A repository that gains a build step or a runtime dependency follows [0002](0002-pnpm-workspaces.md), [0011](0011-vitest-playwright-axe.md) and [0014](0014-dev-containers.md).

## Consequences

- This covers CedarLoom/orca-cedarloom, CedarLoom/orca-cswap, CedarLoom/orca-ponytail and LandinHaus/healthlog-extensions.
- npm has no catalogs and no release cooldown setting. Dependabot's 3-day cooldown holds back dev tool updates (see [CI](../ci.md#dependencies)).
- Unattended agent workers still run inside a container or VM by [0017](0017-agent-worker-isolation.md). The agent host provides it, because the repository ships none.
- A test that needs a browser moves the repository to Vitest by [0011](0011-vitest-playwright-axe.md).

## Rejected

- pnpm, Vitest and a dev container in these repositories: tooling and upkeep for checks that Node.js already runs.
- A departure row per repository in [Open questions](../open-questions.md): agents read a departure as work and migrate the repository.
- Shipping no dev tools at all: TypeScript and Oxlint still check the code.
