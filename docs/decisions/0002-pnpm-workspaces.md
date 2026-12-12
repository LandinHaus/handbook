# 0002 pnpm workspaces

## Status

Accepted.

## Context

Monorepos hold many packages. They need one version per dependency, a build order that follows the package graph, and runs that touch only changed packages.

## Decision

- pnpm manages every JavaScript repository, docs sites included. Monorepos use pnpm workspaces. A zero-build repository uses npm by [0019](0019-zero-build-repositories.md).
- Catalogs hold each shared dependency version once, with `catalogMode: strict`.
- Peer dependencies are strict.
- CI installs with `--frozen-lockfile --ignore-scripts`.
- `minimumReleaseAge: 4320` holds back any release younger than 3 days. Dependabot uses the same cooldown (see [CI](../ci.md)).
- `packageManager` in the root `package.json` pins the exact pnpm version. It is the single source, and CI reads it.
- A separate installer lock, such as one for the dev container, pins the same version.
- pnpm's own recursive run is the task runner. Every package uses the same script names: `build`, `typecheck`, `lint`, `test`.
- Pull requests run only changed packages and their dependents: `pnpm --filter "...[origin/main]"`.

## Consequences

- A dependency bump is one line in the catalog.
- A fresh release reaches a repository only after the cooldown, which gives the ecosystem time to catch a compromised version.
- Weekly and release runs build every package, so a missed dependency edge surfaces within a week.

## Rejected

- npm for single packages with a build and for docs sites: a second package manager and lockfile format, with no catalogs.
- A pnpm version set only in CI: local installs and the dev container drift from it.
- npm workspaces: hoisting, no topological run order, version alignment by hand, no changed-since filter.
- Bun: a second runtime beside Node.
- Turborepo: a cache hit with an undeclared input can hide a failing test.
