# 0003 Monorepo layout

## Status

Accepted.

## Context

One maintainer changes schemas, logic, data and UI together. With one repository per library, each such change becomes cross-repository work with version drift and duplicated data.

## Decision

- Each product's software lives in one monorepo.
- Repositories split by toolchain, not by library. Hardware and firmware with their own toolchains get their own repository.
- A hardware repository keeps `cad/` and `firmware/` at its top level, beside the software that serves that hardware.
- A generic tool with outside consumers keeps its own repository and is consumed by version.
- Inside a monorepo: pure logic packages at the bottom, a use-case layer above them, thin web, API and CLI apps on top.
- Packages start coarse. A package splits only when a second consumer needs part of it on its own release cycle.
- A pull request builds and tests only what it touches plus its dependents. See [CI](../ci.md).
- Shared source files, such as design tokens, shared configs and brand assets, live once upstream. The upstream repository ships them as a package.
- Each organization has one brand package, `@<org>/brand` from its repository `<Org>/brand`: design tokens as CSS and typed constants, fonts and logos. Glue for one app, such as a Mantine theme, stays in that app and builds on the brand package.
- Shared packages come from npm: the upstream repository publishes each release with provenance, and a consumer pins its exact version.

## Consequences

- A schema change and its callers merge in one pull request.
- The repository needs an affected-areas plan and one aggregate required check.
- Each toolchain of a hardware repository owns one top-level folder, so its CI job filters by path.
- A consumer takes a change to a shared file by raising its pinned version.

## Rejected

- One repository per library: every schema change spans repositories, and each library must publish before an app can use it.
- One repository for software and hardware: an affected-paths plan, merged sites and releases and four toolchains, for little shared change.
- Fine-grained packages: more release units, and internal types become public interfaces.
- One engine package: unrelated changes share one version.
- A copy of shared files pinned to an upstream commit: each consumer needs its own fetch script, and copies get edited by hand.
- A git submodule for shared files: every clone and CI checkout must fetch it.
- A path outside the repository for shared files: it fails in CI.
