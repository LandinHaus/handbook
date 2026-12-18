# CI

Every repository has one required check, pins everything by SHA and calls the shared workflows. The details, inputs and setup checklist live in [LandinHaus/workflows](https://github.com/LandinHaus/workflows) and its [CI conventions](https://github.com/LandinHaus/workflows/blob/main/docs/ci-conventions.md). The decision: [0015](decisions/0015-shared-ci-workflows.md).

## Required check

- One required job, `check`, built with `re-actors/alls-green` and `if: always()`. It needs every gate and product job.
- No workflow-level `paths:` filter on a required workflow. A skipped workflow leaves its check pending and blocks the merge.
- Every gate also runs on `merge_group`.

## Affected-only builds

- A monorepo computes its changed areas in an early job, with `dorny/paths-filter` or pnpm's changed-since filter.
- Area jobs run by `if:` and appear in `allowed-skips`. A job skipped by `if:` reports success.
- A dependency map in the repository lists which areas depend on which.
- Weekly runs build everything, so a wrong map hides a break for a week at most.
- A release pull request that changes only versions and changelogs skips tests, builds and site builds. CodeQL and the jobs that run only on release pull requests still run. See [0020](decisions/0020-release-process.md).

## Workflow hygiene

- Every workflow starts with `permissions: {}`. Each job grants only what it needs.
- `actions/checkout` runs with `persist-credentials: false`.
- Every job sets `timeout-minutes`.
- Every `uses:` names a full commit SHA with the version as a comment.
- typos, actionlint and zizmor check text and workflows. There is no link checker.

## Dependencies

- Dependabot updates every ecosystem, GitHub Actions included, weekly with a 3-day cooldown. Minor and patch updates come in grouped pull requests. A major update gets a pull request of its own.
- pnpm holds back releases younger than 3 days (see [0002](decisions/0002-pnpm-workspaces.md)).
- Dependency review gates licenses and vulnerabilities. A license exception names one package and its reason.

## Merging and releasing

- `main` is the only long-lived branch and stays releasable. A red `main` is fixed before anything else merges.
- Pull requests merge by squash only. Titles follow Conventional Commits.
- The default branch ruleset requires linear history, signed commits, resolved threads, `check` and CodeQL results.
- release-please opens one release pull request. Merging it releases. Titles, tags, names, notes and versions follow [0020](decisions/0020-release-process.md).
- npm packages publish through trusted publishing with provenance.
- Scorecard runs weekly.

## Public text

- Before text goes into a public repository, a scan checks it for private names and fails closed on unreadable input.
- Squash bodies carry no hidden Unicode characters.

## Waiting on CI

- Wait with `gh run watch <run-id> --interval 30 --compact --exit-status` or `gh pr checks --watch --interval 30`.
- Never poll in a short loop. It burns the shared API quota.
