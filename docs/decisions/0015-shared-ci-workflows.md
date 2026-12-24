# 0015 Shared CI workflows

## Context

Many repositories need the same gates, scanning and publishing. Copies of the same workflow drift apart. A shared workflow that changes under its callers is a supply-chain risk.

## Decision

- One public repository, [LandinHaus/workflows](https://github.com/LandinHaus/workflows), holds every reusable workflow that other organizations can use, and the caller templates.
- A workflow that serves one organization only stays in that organization's `.github` repository.
- Callers pin each workflow by full commit SHA from an immutable release, with the version as a comment.
- Dependabot opens pin updates after a 3-day cooldown.
- Each repository has one required check, `check`. Every gate is a job of `ci.yml`. See [CI](../ci.md).
- A gate stays only when it catches a fault no other job catches, or the owner requires it. The [CI conventions](https://github.com/LandinHaus/workflows/blob/main/docs/ci-conventions.md#what-runs-and-why) list the gates with their reasons.
- Focused and skipped tests fail the linter: `no-focused-tests` and `no-disabled-tests` in Oxlint.
- release-please opens one release pull request through a GitHub App token. npm packages publish through trusted publishing with provenance, with no token.
- CodeQL runs in advanced setup. Dependency review fails on high severity and on a license outside the allow-list.
- The allow-list holds permissive licenses, the font license OFL-1.1, MPL-2.0 and LGPL. A repository adds GPL or AGPL only on purpose.
- Agents change workflow files only in a pull request. In LandinHaus/workflows it waits for the owner's merge, because every repository runs what it releases. Any other repository names the paths that wait.
- Dependabot pin updates of the shared workflows need no review. They merge like every other pull request once `check` is green.

## Consequences

- A CI fix is made once and reaches every caller as a pin update.
- A compromised release reaches every caller after the cooldown. Immutable releases, SHA pins, zizmor and the owner's merge of every change to the shared workflows limit that risk.

## Rejected

- Tag or branch pins: tags move.
- A workflow that merges pin updates by itself: its `GITHUB_TOKEN` cannot add a pull request to the merge queue.
- Copied templates kept in sync by hand: they drift.
- A gate as a workflow of its own: it starts a second run per push, and `check` cannot need it.
- Each organization's `.github` repository hosting its own copy of a general workflow: the copies drift apart.
- Shared workflows in a personal account: a renamed account breaks every caller.
- Renovate: an AGPL app with write access to every repository.
- A hosted code-quality scan as a gate: fork pull requests skip it and count as passed. It also needs a SaaS secret and overlaps CodeQL.
- Changesets: it works from changeset files, not from Conventional Commits.
- semantic-release: no release pull request to hold a release.
- CodeQL default setup: no manual build for compiled languages.
- typos and a tests guard as gates: typos only produced false positives. A tests guard blocks deleting test files, which works against pruning tests that catch nothing.
- A permissive-only allow-list: it blocks MPL-2.0 and LGPL dependencies such as axe-core and sharp.
