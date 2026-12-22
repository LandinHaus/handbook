# Open questions

This page lists what is not decided and where repositories differ from a decision. Each row links the issue that tracks it and closes with that issue.

## Undecided

Nothing is undecided.

## Repositories that differ from a decision

| Repository | Differences |
|---|---|
| LandinHaus/buildguide ([#58](https://github.com/LandinHaus/buildguide/issues/58)) | [pnpm](decisions/0002-pnpm-workspaces.md): it installs with npm. [Vitest](decisions/0011-vitest-playwright-axe.md): it tests with `node:test`. [Node.js LTS only](decisions/0001-typescript-on-node.md): its packages state no `engines`. [Oxlint and Biome](decisions/0012-oxlint-and-biome.md): it lints with Biome only and does not format with it. [Shared CI workflows](decisions/0015-shared-ci-workflows.md): its `release.yml` and `pages.yml` run jobs of their own instead of calling the shared release-please, npm publish and Pages workflows. |
