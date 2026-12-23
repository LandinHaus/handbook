# Docs

The handbook holds what every repository shares. A repository's own `AGENTS.md` holds its commands, layers and exceptions, and names each departure from a decision with its reason. An undecided point is an issue of this repository.

| Page | What it answers |
|---|---|
| [Principles](principles.md) | How code is chosen, cut and layered |
| [Stack](stack.md) | Which tool serves each concern, with a link to its decision |
| [Decisions](decisions/) | One record per stack decision: context, decision, consequences, rejected options |
| [Testing](testing.md) | When to write a test, and at which layer |
| [CI](ci.md) | The required check, layers, pins, gates and releases |
| [Agents](agents.md) | How coding agents work in these repositories: flows, stacks, bundles and shared machines |
| [Dev containers](dev-containers.md) | How to start a dev container without host credentials |

## New repository

1. Follow the [checklist](https://github.com/LandinHaus/workflows/blob/main/docs/ci-conventions.md#checklist-for-a-new-public-repository) for CI, releases and settings.
2. Commit `AGENTS.md` ([layout](agents.md#agentsmd-layout)) and a `CLAUDE.md` with `@AGENTS.md`.
3. Copy the lint, format, knip and pnpm settings from [LandinHaus/buildguide](https://github.com/LandinHaus/buildguide).
4. The owner turns on the merge queue once `check` has passed.
