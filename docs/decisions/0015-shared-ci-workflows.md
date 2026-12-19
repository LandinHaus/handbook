# 0015 Shared CI workflows

## Status

Accepted.

## Context

Many repositories need the same gates, scanning and publishing. Copies of the same workflow drift apart. A shared workflow that changes under its callers is a supply-chain risk.

## Decision

- One public repository, [LandinHaus/workflows](https://github.com/LandinHaus/workflows), holds every reusable workflow that other organizations can use, and the caller templates.
- A workflow that serves one organization only stays in that organization's `.github` repository.
- Callers pin each workflow by full commit SHA from an immutable release, with the version as a comment.
- Dependabot opens pin updates after a 3-day cooldown.
- Each repository has one required check, `check`. Every gate is a job of `ci.yml`. See [CI](../ci.md).
- No merge queue. The push run on `main` checks the merged tree.
- A gate stays only when it catches a fault no other job catches, or the owner requires it. The gates are zizmor, actionlint and the em dash and emoji check in one job, dependency review, the pull request title and CodeQL. Jobs that need a pull request do not start on other events.
- Focused and skipped tests fail the test framework's lint rules in each repository's own linter (`no-focused-tests` and `no-skipped-tests`, or Biome's `noFocusedTests` and `noSkippedTests`).
- release-please opens one release pull request through a GitHub App token. npm packages publish through trusted publishing with provenance, with no token.
- CodeQL runs in advanced setup. Dependency review fails on high severity and on a license outside the allow-list.
- The allow-list holds permissive licenses, the font license OFL-1.1, MPL-2.0 and LGPL. A repository adds GPL or AGPL only on purpose.
- Agents change workflow files only in a pull request. Every such pull request waits for the owner's merge.
- One exception: Dependabot pin updates of the shared workflows merge through auto-merge once `check` is green. Nobody else reviews them.

## Consequences

- A CI fix is made once and reaches every caller as a pin update.
- A compromised release reaches every caller after the cooldown. Immutable releases, SHA pins, zizmor and the owner's merge of every workflow change limit that risk.

## Rejected

- Tag or branch pins: tags move.
- Copied templates kept in sync by hand: they drift.
- A gate as a workflow of its own: it starts a second run per push, and `check` cannot need it.
- A merge queue: with one maintainer, it adds a full run to every merge and catches little the push run on `main` misses.
- Each organization's `.github` repository hosting its own copy of a general workflow: the copies drift apart.
- Shared workflows in a personal account: a renamed account breaks every caller.
- Renovate: an AGPL app with write access to every repository.
- A hosted code-quality scan as a gate: fork pull requests skip it and count as passed. It also needs a SaaS secret and overlaps CodeQL.
- Changesets: it works from changeset files, not from Conventional Commits.
- semantic-release: no release pull request to hold a release.
- CodeQL default setup: no manual build for compiled languages.
- typos and a tests guard as gates: typos only produced false positives, and a tests guard blocks deleting test files, which works against pruning tests that catch nothing.
- A permissive-only allow-list: it blocks MPL-2.0 and LGPL dependencies such as axe-core and sharp.
