# Stack

One choice per concern. Each row links the decision that gives the reasons and the rejected options.

| Concern | Choice | Decision |
|---|---|---|
| Language and runtime | TypeScript strict, ESM only, on the newest Node.js LTS line | [0001](decisions/0001-typescript-on-node.md) |
| Package manager | pnpm in every JavaScript repository, pinned in `packageManager`; workspaces with catalogs, strict peers and a 3-day release cooldown; npm in a zero-build repository | [0002](decisions/0002-pnpm-workspaces.md), [0019](decisions/0019-zero-build-repositories.md) |
| Repository layout | One monorepo per product, split by toolchain; coarse packages; shared files as pinned npm packages, one `@<org>/brand` per organization | [0003](decisions/0003-monorepo-layout.md) |
| Build | Vite for apps; plain `tsc` per library package | [0001](decisions/0001-typescript-on-node.md), [0004](decisions/0004-tanstack-router-and-start.md) |
| Router and app framework | TanStack Router with TanStack Start | [0004](decisions/0004-tanstack-router-and-start.md) |
| UI kit | Mantine, themed from shared design tokens | [0005](decisions/0005-mantine-and-lucide.md) |
| Icons | Lucide | [0005](decisions/0005-mantine-and-lucide.md) |
| i18n | Lingui with explicit message ids and PO catalogs | [0006](decisions/0006-lingui.md) |
| API | REST on Fastify with OpenAPI 3.1; GraphQL only as a client of GitHub's API | [0007](decisions/0007-fastify-and-zod.md) |
| API versions | `/v1` path prefix, deprecation headers, breaking-change check in CI | [0008](decisions/0008-api-versioning.md) |
| Validation and contracts | zod, one schema per contract | [0007](decisions/0007-fastify-and-zod.md) |
| File and data formats | Integer format version; readers upgrade released versions of user data and refuse unknown ones | [0009](decisions/0009-versioned-formats.md) |
| User data in web apps | Local-first: on the device, export file as backup | [0010](decisions/0010-local-first-web.md) |
| Unit tests | Vitest with node and browser projects; `node:test` in a zero-build repository | [0011](decisions/0011-vitest-playwright-axe.md), [0019](decisions/0019-zero-build-repositories.md) |
| End-to-end tests | Playwright | [0011](decisions/0011-vitest-playwright-axe.md) |
| Accessibility checks | axe-core in Playwright, WCAG 2.2 AA | [0011](decisions/0011-vitest-playwright-axe.md) |
| Lint | Oxlint with type-aware rules, knip, jscpd; Biome for CSS and JSON | [0012](decisions/0012-oxlint-and-biome.md) |
| Format | Biome, line width 120 | [0012](decisions/0012-oxlint-and-biome.md) |
| Python | uv with `uv.lock`; ruff `ALL` and basedpyright `recommended`, no baseline | [0013](decisions/0013-python-ruff-basedpyright.md) |
| Dev containers | In every repository with a build or tests, except a zero-build one; Podman, digest-pinned, no host credentials | [0014](decisions/0014-dev-containers.md), [0019](decisions/0019-zero-build-repositories.md) |
| CI | Shared workflows from LandinHaus/workflows, one required check, every gate a job of `ci.yml`; workflows for one organization stay in its `.github` | [0015](decisions/0015-shared-ci-workflows.md) |
| CI operating systems | Linux on every pull request; Windows and macOS on the release pull request, where the tool supports them | [0018](decisions/0018-other-operating-systems-in-ci.md) |
| Releases | release-please, one version and one tag `v<version>` per repository | [0020](decisions/0020-release-process.md) |
| Dependencies | A pinned, maintained package over our own code | [0022](decisions/0022-dependencies-and-release-bundles.md) |
| Release refs | Built plugins and actions ship from a generated branch or tag; `main` is source only | [0023](decisions/0023-release-refs.md) |
| Merge queue | GitHub's merge queue where the plan offers it; GitLab uses merge trains | [0026](decisions/0026-merge-queue.md) |
| Docs sites | Docusaurus | [0016](decisions/0016-docusaurus.md) |
| Docs per repository | Each repository keeps its docs, versioned with its releases; the docs hub links them with a product switcher | [0032](decisions/0032-docs-per-repository.md) |
| READMEs and docs | README: what it is, install, quick start, docs link; everything else in the docs, which state what holds now | [0021](decisions/0021-lean-readmes.md) |

Testing practice: [Testing](testing.md). CI practice: [CI](ci.md).
