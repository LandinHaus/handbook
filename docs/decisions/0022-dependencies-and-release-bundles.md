# 0022 Dependencies and release bundles

## Status

Accepted.

## Context

Own code for a solved problem, such as CPU and memory readings for PC monitoring, needs tests and upkeep that a maintained package already has. A shipped plugin or action also needs its dependencies inside the artifact. A copy of a package's code, made by hand or committed, drifts from upstream and escapes dependency review.

## Decision

- A maintained, well-proven open-source package, pinned as a dependency, wins over our own code. A Node.js built-in wins over a package when it does the job.
- A release build may bundle pinned packages into the shipped artifact, resolved from the lockfile.
- CI generates the bundle. No source branch commits it.
- The artifact ships the license texts of the bundled packages and a manifest of each package, version and integrity hash.
- A hand copy of an external package's code, and a committed copy of it, stay forbidden in every repository, generated file and artifact.

## Consequences

- Upkeep of a solved problem moves to upstream, and Dependabot and dependency review cover it.
- Every dependency brings a license check, a cooldown and an update stream.
- A reader checks a shipped bundle against the manifest and the lockfile.
- [0019](0019-zero-build-repositories.md) holds: a zero-build repository ships no bundle.

## Rejected

- Own code for a solved problem: it needs tests and upkeep that upstream already carries.
- A committed bundle: it hides a change to a dependency inside a large generated diff.
- A hand copy of a package: it drifts from upstream and skips every dependency check.
- A bundle without a manifest: a reader cannot tell which versions it holds.
