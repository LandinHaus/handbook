# CI

Every repository has one required check, pins everything by SHA and calls the shared workflows. Every job catches a fault that no other job catches. The details, inputs and setup checklist live in [LandinHaus/workflows](https://github.com/LandinHaus/workflows) and its [CI conventions](https://github.com/LandinHaus/workflows/blob/main/docs/ci-conventions.md). The decision: [0015](decisions/0015-shared-ci-workflows.md).

## Layers

Each event has one purpose ([0027](decisions/0027-ci-in-layers.md)):

- Pull request: fast and targeted. Lint, type check, tests of the affected areas, title, body, dependency review and CodeQL.
- Merge queue: the one full gate. The type check is never skipped. Tests run for every area the group changes, on every supported runtime version, plus build, pack and contract.
- Default branch: ships. Release, publish and Pages, plus the CodeQL baseline. Where a queue tested the merge, the push run does not repeat its gate. A repository without a queue runs the full gate on the push, because nothing else tested the merged tree.
- Schedule: audits and slow suites, such as extra browsers and platforms.
- A repository whose full CI takes under 10 minutes at p90 does not split it.

## Required check

- One required job, `check`, built with `re-actors/alls-green` and `if: always()`. It needs every gate and product job, reports on every event and gets a per-event skip list.
- A skip is a job-level `if:`. Never use `on.paths` for a required check.
- Every gate is a job of `ci.yml`: the shared gates, the title check, dependency review and CodeQL. No gate runs as a workflow of its own.
- No workflow-level `paths:` filter on a required workflow. A skipped workflow leaves its check pending and blocks the merge ([GitHub](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/collaborating-on-repositories-with-code-quality-features/troubleshooting-required-status-checks#handling-skipped-but-required-checks)).

## Events

- `ci.yml` runs on pull requests when opened, reopened or synchronized, in the merge queue (`merge_group`), and weekly. Where a queue exists, a push to `main` runs the release, publish and Pages jobs and CodeQL, not the full gate.
- It does not run on `edited`. Bots and release-please edit pull request bodies, and each edit would rerun every job.
- After a fix to a title or body, rerun the failed jobs. The title and body checks read the live pull request.
- A pull request run cancels the older run of the same pull request. A run on `main` or `merge_group` never cancels. This holds for every workflow that runs on pull requests, CodeQL included.
- Every workflow that defines a required check also runs on `merge_group`. The queue waits for a check that never reports.
- A gate that needs a pull request (title, body, dependency review) skips on `merge_group`. A skipped job passes `check`.
- A job that filters by changed files compares the merge group's base and head SHAs, so it covers every entry ahead. A pull request's files come from the API.
- A concurrency group keeps `merge_group` and `pull_request` runs apart, and only a pull request run cancels. No pull request run cancels a merge group.
- CodeQL runs on pull requests and on the default branch. The ruleset checks its results before a pull request enters the queue, and the rule does not apply to merge groups. The light CI of a release pull request applies to its pull request run; its merge group runs full CI.
- The decision: [0026](decisions/0026-merge-queue.md).

## Flaky tests

- The queue retries a failing test once, never a whole run or job.
- A quarantine list holds known flaky tests. They run but do not gate. Each entry has an issue and an expiry date, and the fix removes the entry.
- A weekly run reports the tests that needed a retry.

## Lean runs

Standard runners are free in public repositories ([billing](https://docs.github.com/en/billing/concepts/product-billing/github-actions)). The limits are wall time and 20 concurrent jobs per account on GitHub Free ([limits](https://docs.github.com/en/actions/reference/limits)).

- A job that repeats another job's check is removed. A job that fails only when another job fails too is merged into it.
- Checks that take seconds share one job. Each job pays for its own runner start.
- A job that needs a pull request runs only on pull requests, so a push or scheduled run starts no runner for it.
- A step whose result does not depend on a matrix value runs in one leg only.
- A build or image that several jobs need is built once and passed on as an artifact.
- The Pages workflow builds on a pull request only where `ci.yml` builds no site.
- A dev container image builds when its files change and in the weekly run.
- CI jobs cache package downloads. A workflow that publishes or deploys restores no cache, so a poisoned cache cannot reach a release ([caching](https://docs.github.com/en/actions/reference/workflows-and-actions/dependency-caching)).

## Affected-only builds

- A monorepo computes its changed areas in an early job, with `dorny/paths-filter` or pnpm's changed-since filter.
- Area jobs run by `if:` and appear in `allowed-skips`. A job skipped by `if:` reports success.
- A dependency map in the repository lists which areas depend on which.
- Weekly runs build everything, so a wrong map hides a break for a week at most.
- A release pull request that changes only versions and changelogs skips tests, builds and site builds. CodeQL and the jobs that run only on release pull requests still run. See [0020](decisions/0020-release-process.md).

## Workflow hygiene

- Every fork pull request from an outside contributor waits for the owner's approval before any workflow runs. See [0025](decisions/0025-fork-pull-request-approval.md).
- Every workflow starts with `permissions: {}`. Each job grants only what it needs.
- `actions/checkout` runs with `persist-credentials: false`.
- Every job sets `timeout-minutes`.
- Every `uses:` names a full commit SHA with the version as a comment.
- actionlint and zizmor check the workflows, and one scan fails on an em dash or emoji in tracked text, all in one job. There is no spelling, link or tests-guard check: focused and skipped tests are caught by the lint rules of each repository's own linter ([0015](decisions/0015-shared-ci-workflows.md)).

## Dependencies

- Dependabot updates every ecosystem, GitHub Actions included, weekly with a 3-day cooldown. Minor and patch updates come in grouped pull requests. A major update gets a pull request of its own.
- pnpm holds back releases younger than 3 days (see [0002](decisions/0002-pnpm-workspaces.md)).
- Dependency review gates licenses and vulnerabilities. A license exception names one package and its reason.

## Merging and releasing

- `main` is the only long-lived branch and stays releasable. A red `main` is fixed before anything else merges.
- Pull requests merge by squash only. Titles follow Conventional Commits.
- A public organization repository merges through the merge queue ([0026](decisions/0026-merge-queue.md)). The queue uses squash, requires every entry to pass, groups 1 to 5, builds 2 at a time and times out checks after 60 minutes. A personal-account repository cannot use the queue, and a private organization repository cannot on the Free plan. Both keep auto-merge.
- The default branch ruleset requires linear history, signed commits, resolved threads, `check` and CodeQL results, plus the queue where it exists. The owner turns the queue on with a script; agents never change a ruleset, a required check or a secret. The forge and the team own those, kept as code ([0030](decisions/0030-forge-and-factory.md)).
- release-please opens one release pull request. Merging it releases. Titles, tags, names, notes and versions follow [0020](decisions/0020-release-process.md).
- npm packages publish through trusted publishing with provenance.
- A built plugin or action ships from a protected release ref, with an attestation that the publish step checks. See [0023](decisions/0023-release-refs.md).
- Scorecard runs weekly and on branch protection rule changes, not on every push.

## Public text

- Before text goes into a public repository, a scan checks it for private names and fails closed on unreadable input.
- Squash bodies carry no hidden Unicode characters.

## Waiting on CI

- Wait with `gh run watch <run-id> --interval 30 --compact --exit-status` or `gh pr checks --watch --interval 30`.
- Never poll in a short loop. It burns the shared API quota.
