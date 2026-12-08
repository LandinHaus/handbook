# Stack

One choice per concern. Each row links the decision that gives the reasons and the rejected options. Repositories that differ are listed in [Open questions](open-questions.md).

| Concern | Choice | Decision |
|---|---|---|
| Language and runtime | TypeScript strict, ESM only, on the current Node.js LTS line (`engines.node >=26`) | [0001](decisions/0001-typescript-on-node.md) |
| Package manager | pnpm workspaces with catalogs, strict peers and a 3-day release cooldown | [0002](decisions/0002-pnpm-workspaces.md) |
| Repository layout | One monorepo per product, split by toolchain; coarse packages | [0003](decisions/0003-monorepo-layout.md) |
| Build | Vite for apps; plain `tsc` per library package | [0001](decisions/0001-typescript-on-node.md), [0004](decisions/0004-tanstack-router-and-start.md) |
| Router and app framework | TanStack Router with TanStack Start | [0004](decisions/0004-tanstack-router-and-start.md) |
| UI kit | Mantine, themed from shared design tokens | [0005](decisions/0005-mantine-and-lucide.md) |
| Icons | Lucide | [0005](decisions/0005-mantine-and-lucide.md) |
| i18n | Lingui with explicit message ids and PO catalogs | [0006](decisions/0006-lingui.md) |
| API | Fastify with OpenAPI 3.1 | [0007](decisions/0007-fastify-and-zod.md) |
| API versions | `/v1` path prefix, deprecation headers, breaking-change check in CI | [0008](decisions/0008-api-versioning.md) |
| Validation and contracts | zod, one schema per contract | [0007](decisions/0007-fastify-and-zod.md) |
| File and data formats | Integer format version; readers refuse a version they do not read | [0009](decisions/0009-versioned-formats.md) |
| User data in web apps | Local-first: on the device, export file as backup | [0010](decisions/0010-local-first-web.md) |
| Unit tests | Vitest with node and browser projects | [0011](decisions/0011-vitest-playwright-axe.md) |
| End-to-end tests | Playwright | [0011](decisions/0011-vitest-playwright-axe.md) |
| Accessibility checks | axe-core in Playwright, WCAG 2.2 AA | [0011](decisions/0011-vitest-playwright-axe.md) |
| Lint | Oxlint with type-aware rules, knip, jscpd | [0012](decisions/0012-oxlint-and-biome.md) |
| Format | Biome | [0012](decisions/0012-oxlint-and-biome.md) |
| Python lint and types | ruff and basedpyright `recommended`, no baseline | [0013](decisions/0013-python-ruff-basedpyright.md) |
| Dev containers | Podman-compatible, digest-pinned, no host credentials | [0014](decisions/0014-dev-containers.md) |
| CI | Shared workflows from LandinHaus/workflows, one required check | [0015](decisions/0015-shared-ci-workflows.md) |
| Docs sites | Docusaurus | [0016](decisions/0016-docusaurus.md) |

Testing practice: [Testing](testing.md). CI practice: [CI](ci.md).
