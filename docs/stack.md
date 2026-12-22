# Stack

One choice per concern. Each row links the decision that gives the reasons and the rejected options. Repositories that differ are listed in [Open questions](open-questions.md).

| Concern | Choice | Decision |
|---|---|---|
| Language and runtime | TypeScript strict, ESM only, on the newest Node.js LTS line (`engines.node >=26`) | [0001](decisions/0001-typescript-on-node.md) |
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
| File and data formats | Integer format version; readers refuse a version they do not read | [0009](decisions/0009-versioned-formats.md) |
| User data in web apps | Local-first: on the device, export file as backup | [0010](decisions/0010-local-first-web.md) |
| Unit tests | Vitest with node and browser projects; `node:test` in a zero-build repository | [0011](decisions/0011-vitest-playwright-axe.md), [0019](decisions/0019-zero-build-repositories.md) |
| End-to-end tests | Playwright; UI pull requests run every browser that gates a release | [0011](decisions/0011-vitest-playwright-axe.md) |
| Accessibility checks | axe-core in Playwright, WCAG 2.2 AA | [0011](decisions/0011-vitest-playwright-axe.md) |
| Lint | Oxlint with type-aware rules, knip, jscpd; Biome for CSS and JSON | [0012](decisions/0012-oxlint-and-biome.md) |
| Format | Biome, line width 120 | [0012](decisions/0012-oxlint-and-biome.md) |
| Python | uv with `uv.lock`; ruff `ALL` and basedpyright `recommended`, no baseline | [0013](decisions/0013-python-ruff-basedpyright.md) |
| Dev containers | In every repository except a zero-build one; Podman, digest-pinned, no host credentials | [0014](decisions/0014-dev-containers.md), [0019](decisions/0019-zero-build-repositories.md) |
| Agent isolation | The container or VM is the boundary; no OS-level sandbox inside it | [0017](decisions/0017-agent-worker-isolation.md) |
| CI | Shared workflows from LandinHaus/workflows, one required check, every gate a job of `ci.yml`; workflows for one organization stay in its `.github` | [0015](decisions/0015-shared-ci-workflows.md) |
| CI layers | Pull request CI is fast and targeted; the merge queue runs the one full gate. The default branch only ships; schedules hold audits and slow suites | [0027](decisions/0027-ci-in-layers.md) |
| CI operating systems | Linux on every pull request; Windows on the release pull request, or weekly where a repository has none; no macOS | [0018](decisions/0018-other-operating-systems-in-ci.md) |
| Releases | release-please, one version per repository. Release pull request `chore(main): release <repository> v<version>`, tag `v<version>`, release `<repository> v<version>` with one flat list of notes. Light CI on a release pull request that changes only versions; a daily release pull request where `main` gets several merges a day | [0020](decisions/0020-release-process.md) |
| Dependencies | A pinned, maintained package over our own code; Node.js built-ins first. Release builds may bundle pinned packages, generated in CI only, with license texts and a manifest | [0022](decisions/0022-dependencies-and-release-bundles.md) |
| Release refs | Built plugins and actions ship from a generated release branch or tag; `main` is source only; a ruleset and an attestation protect the ref | [0023](decisions/0023-release-refs.md) |
| Autonomy | One level sets defaults; per-action settings override it; agents never change them | [0024](decisions/0024-autonomy-levels.md) |
| Fork pull requests | Every fork pull request from an outside contributor waits for the owner's approval before any workflow runs; private repositories run none | [0025](decisions/0025-fork-pull-request-approval.md) |
| Merge queue | Every public organization repository requires GitHub's merge queue. The queue uses squash, requires every entry to pass, groups 1 to 5, builds 2 at a time and times out checks after 60 minutes. Personal-account and private repositories keep auto-merge; GitLab uses merge trains | [0026](decisions/0026-merge-queue.md) |
| Stacked pull requests | GitHub's native stacks for three cases only, at most 3 parts; everything else is parallel pull requests plus the queue | [0028](decisions/0028-stacked-pull-requests.md) |
| Bundled pull requests | A long list of open pull requests may become one integration pull request that keeps every review comment and closes every source issue | [0029](decisions/0029-bundling-pull-requests.md) |
| Forge and factory | Protection, rulesets, required checks, secrets, environments, releases and access live in the forge as code; CedarLoom reads and respects them | [0030](decisions/0030-forge-and-factory.md) |
| Shared machines | A worker stops only its own processes; a scheduled cleanup records each leftover as a mishap | [0031](decisions/0031-agents-on-a-shared-machine.md) |
| CedarLoom flows | The plain flow is the default; critical work keeps the full flow | [0033](decisions/0033-cedarloom-flows.md) |
| Docs sites | Docusaurus | [0016](decisions/0016-docusaurus.md) |
| Docs per repository | Each repository keeps its docs, versioned with its releases; the docs hub links them with a product switcher | [0032](decisions/0032-docs-per-repository.md) |
| READMEs and docs | README: what it is, install, quick start, docs link; everything else in the docs, which state what holds now | [0021](decisions/0021-lean-readmes.md) |

Testing practice: [Testing](testing.md). CI practice: [CI](ci.md).
