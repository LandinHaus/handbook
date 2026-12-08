# Open questions

This page lists what is not decided and where repositories differ from a decision. Each entry closes with a decision page or a change in the repository.

## Undecided

| Question | Current state |
|---|---|
| Do unattended agent workers run under an OS-level sandbox inside their isolated environment? | Open. |
| Which Biome line width holds? | 120 in CedarLoom/app, CedarLoom/directory and LandinHaus/ownpulse; 100 in RangeFoundry/workbench. |
| Which Python package manager holds? | uv in filamend/filamend and the Python part of RangeFoundry/workbench; pip with a lockfile in RangeFoundry/autolever and RangeFoundry/feeder. |
| Does a web app use TanStack Query or TanStack Form? | No decision. CedarLoom/app fetches through a client generated from its OpenAPI document. |
| Which table library serves very large data grids? | No decision. Small tables use Mantine `Table`. |
| Why Podman as the container engine? | Dev containers are written for Podman (see [0014](decisions/0014-dev-containers.md)). No reason is recorded. |
| Where is the pnpm version pinned: `packageManager` or a pinned installer in CI? | Repositories differ. The shared npm publish workflow reads `packageManager`. |
| Is GraphQL ever an option for an API? | REST with OpenAPI is the practice. No reason against GraphQL is recorded. |

## Repositories that differ from a decision

| Decision | Repositories that differ |
|---|---|
| [pnpm workspaces](decisions/0002-pnpm-workspaces.md) | npm in LandinHaus/buildguide (workspaces), CedarLoom/cedarloom, CedarLoom/cedarloom.github.io, the CedarLoom Orca plugins and the filamend docs site. The CedarLoom/app docs site uses npm outside its pnpm workspace. |
| [pnpm catalogs and strict peers](decisions/0002-pnpm-workspaces.md) | RangeFoundry/workbench sets `strictPeerDependencies: false` and does not set `catalogMode: strict`. |
| [Monorepo layout](decisions/0003-monorepo-layout.md) | RangeFoundry/autolever holds `cad/` and `firmware/` beside its software. |
| [Vitest](decisions/0011-vitest-playwright-axe.md) | `node:test` in CedarLoom/cedarloom (plugin and CLI) and in the Docusaurus site scripts of CedarLoom/cedarloom, CedarLoom/app and filamend/filamend. LandinHaus/buildguide runs every unit test on `node:test`: core, the Docusaurus plugin and the site. |
| [Coverage floors](testing.md#coverage) | The `AGENTS.md` of CedarLoom/cedarloom and RangeFoundry/workbench states "no coverage thresholds". RangeFoundry/autolever gates one floor for the whole suite. RangeFoundry/feeder gates one floor per package. LandinHaus/buildguide gates fixed floors in its core package through `node:test`: lines 95, branches 85, functions 95. Every repository confirms its changed-line floor. |
| [Node.js LTS only](decisions/0001-typescript-on-node.md) | CedarLoom/cedarloom `cli/` allows `>=22.18.0 <23 \|\| >=24.3.0`. CedarLoom/cedarloom.github.io and the filamend docs site allow Node 22. The RangeFoundry/workbench packages `catalog` and `svg-drawings` allow Node 22. |
| [Oxlint as linter](decisions/0012-oxlint-and-biome.md) | RangeFoundry/workbench runs Biome lint and eslint-plugin-regexp beside Oxlint. LandinHaus/buildguide and LandinHaus/ownpulse lint with Biome only. |
| [ruff `ALL`](decisions/0013-python-ruff-basedpyright.md) | RangeFoundry/autolever and RangeFoundry/feeder select an explicit rule list instead of `ALL` and set no PLR0917 limit. |
| [basedpyright recommended, no baseline](decisions/0013-python-ruff-basedpyright.md) | RangeFoundry/autolever and RangeFoundry/feeder use `standard` with a baseline. The Python part of RangeFoundry/workbench uses mypy strict. |
| [Shared CI workflows](decisions/0015-shared-ci-workflows.md) | CedarLoom/.github hosts its own reusable workflows for several CedarLoom repositories. CedarLoom/cedarloom, LandinHaus/buildguide, RangeFoundry/autolever, RangeFoundry/feeder and filamend/filamend run their own copies. CedarLoom/app and RangeFoundry/workbench call only the publish workflow. CedarLoom/directory and LandinHaus/ownpulse pin the shared workflows to a commit on `main`, not to a release. |
| [Dev containers](decisions/0014-dev-containers.md) | None in CedarLoom/app, CedarLoom/directory, LandinHaus/ownpulse and filamend/filamend. |
| [Docusaurus](decisions/0016-docusaurus.md) | RangeFoundry/autolever and RangeFoundry/feeder build their docs with MkDocs. |
