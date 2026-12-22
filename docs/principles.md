# Principles

These rules decide how code is chosen, cut and layered. The goal is a stack that one maintainer working with agents can keep healthy for years.

## Choosing

- **Merit over migration cost.** Each concern gets the best maintained option on its merits. "Already built" and "costly to move" are not reasons. Existing code moves in only where it meets the chosen standard.
- **One pick per concern.** Each concern has one decision with its rejected options and their reasons. See [Stack](stack.md).
- **The owner approves new kinds.** A new language, framework, build tool or runtime needs the owner's yes before the first line.
- **Strict typing everywhere.** TypeScript strict, strict type checking in Python, warnings as errors in C++. Schemas, message ids and configuration are typed too.
- **Full gates from the first commit.** Lint, types, tests, contract checks, CodeQL and dependency review gate every change. Pull requests run fast, targeted checks, and the merge queue runs the full gate. Where no queue exists, the push runs the full gate after the merge ([0027](decisions/0027-ci-in-layers.md)). A release pull request that changes only versions skips tests and builds but keeps CodeQL ([0020](decisions/0020-release-process.md)). See [CI](ci.md).
- **Fix failures at the cause.** Nobody loosens, skips or disables a check to turn a build green.

## Reuse order

Take the first option that does the whole job:

1. Code the repository already has. Extend it. Never write a parallel version.
2. The standard library or the platform.
3. A dependency the repository already installs.
4. A well-proven, maintained package: recent releases, a license on the allow-list, a size that fits, pinned. Name it and the reason in the pull request.
5. New code.

A Node.js built-in beats a package when it does the job. A pinned package beats our own code for a solved problem, such as CPU and memory readings. A few lines of own code beat a new dependency.

Code from an outside package comes in as a pinned dependency. Never copy it by hand or commit a copy into a repository, generated file or shipped artifact. The one exception is a release bundle built in CI ([0022](decisions/0022-dependencies-and-release-bundles.md)). Shared files of our own come in as pinned dependencies (see [0003](decisions/0003-monorepo-layout.md)).

## Shaping code

- **Abstract at the second caller.** The first caller gets plain code. The second caller turns it into a shared unit.
- **One owner per value.** Each fact lives in one place: one constant, one schema, one copy of each dataset, one stored unit per quantity. Others derive from it.
- **Deep modules.** A module hides much behind a small interface. Callers learn the interface, not the internals.
- **One job per unit.** Each function, module and file does one job and carries its name. Never `utils`, `helpers`, `common`, `misc` or `shared`.
- **Validate at the edges.** Check data where it enters: user input, files, the network, another process. Inside, trust the types. An error you cannot handle propagates.
- **Providers.** Interchangeable integrations are called providers. Their folders group them by capability.
- **Comments say why.** One line, only where the code cannot say it.
- **US spelling** in identifiers and prose, so code and docs use the same word.

## UI

- No layout shift anywhere. Content that loads, appears or changes later holds its space from the first render.

## Layers

- Domain logic lives in pure packages with no UI, server, CLI, database or framework dependency.
- The UI, the API and the CLI are thin layers over those packages.
- Imports point down, never up or across. Lint rules enforce the direction (see [0012](decisions/0012-oxlint-and-biome.md)).
- Each package sets the `lib` and `types` of its layer, so a logic package cannot call Node or DOM APIs.
- Code under test follows the rules in [Testing](testing.md#fast-and-reliable).

## Package split rule

- Packages start coarse and split by the rule in [Monorepo layout](decisions/0003-monorepo-layout.md).
- A package name is a bare noun only when that noun has one meaning in its scope.

## Clean slate

- A change that replaces something removes the old form in the same pull request, with every reference to it.
- No shims, aliases, fallbacks to old names or formats, migration code, deprecation notes or commented-out code.
- Nothing from before a project's first release is supported after it. Each store and format starts fresh at that release.
- A published interface others call follows its own deprecation rule instead. See [API versioning](decisions/0008-api-versioning.md).

## Guards

- A security hook or guard fails closed. When it cannot load or cannot decide, it refuses the action and states the reason.

## Isolation

- Unattended agents run only in a container or VM that can be restored. That environment is the boundary (see [0017](decisions/0017-agent-worker-isolation.md)).
- Their tokens carry the fewest rights that work, so a leak is cheap to rotate.
- Server-side rules bind what a token can do. Client-side deny lists are a second layer, not the boundary.
