# CI

Every repository has one required check, pins everything by SHA and calls the shared workflows. Every job catches a fault that no other job catches. The details, inputs and setup checklist live in [LandinHaus/workflows](https://github.com/LandinHaus/workflows) and its [CI conventions](https://github.com/LandinHaus/workflows/blob/main/docs/ci-conventions.md). The decision: [0015](decisions/0015-shared-ci-workflows.md).

## Layers

Each event has one purpose ([0027](decisions/0027-ci-in-layers.md)):

- Pull request: fast and targeted. Lint, type check, tests of the affected areas, title, body, dependency review and CodeQL.
- Merge queue: the one full gate. The type check is never skipped. Tests run for every area the group changes, on every supported runtime version, plus build, pack and contract.
- Default branch: ships. Release, publish, Pages and the CodeQL baseline. It repeats no test.
- Schedule: audits and slow suites, such as extra browsers and platforms.
- A repository without a queue runs the full gate on the pull request.

## Required check

- One required job, `check`, built with `re-actors/alls-green` and `if: always()`. It needs every gate and product job except CodeQL, which the ruleset's code scanning rule checks.
- `check` runs on pull requests, merge groups and the weekly run, not on a push to `main`. It passes a skipped job only when its skip list for that event names it.
- Skip a job with a job-level `if:`, never with `paths:` on a required workflow. A skipped workflow leaves its check pending and blocks the merge ([GitHub](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/collaborating-on-repositories-with-code-quality-features/troubleshooting-required-status-checks#handling-skipped-but-required-checks)).

## Events

- Start `ci.yml` from the [template](https://github.com/LandinHaus/workflows/blob/main/templates/ci.yml). It sets the events, the concurrency and the skips.
- Do not add `edited`. Bots edit pull request bodies, and each edit would rerun every job. After a fix to a title or body, rerun the failed jobs.
- Every workflow that defines a required check also runs on `merge_group`. The queue waits for a check that never reports.
- A job that filters by changed files compares the merge group's base and head SHAs, so it covers every entry ahead.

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
- Area jobs run by `if:` and appear in `allowed-skips`.
- A dependency map in the repository lists which areas depend on which.
- Weekly runs build everything, so a wrong map hides a break for a week at most.

## Workflow hygiene

- Every fork pull request from an outside contributor waits for the owner's approval before any workflow runs. See [0025](decisions/0025-fork-pull-request-approval.md).
- Every job sets `timeout-minutes`.
- actionlint and zizmor check the workflows, and each repository's own linter catches focused and skipped tests ([0015](decisions/0015-shared-ci-workflows.md)).

## Dependencies

- Dependabot updates every ecosystem, GitHub Actions included, weekly with a 3-day cooldown. Minor and patch updates come in grouped pull requests. A major update gets a pull request of its own.
- pnpm holds back releases younger than 3 days (see [0002](decisions/0002-pnpm-workspaces.md)).
- Dependency review gates licenses and vulnerabilities. A license exception names one package and its reason.

## Merging and releasing

- `main` is the only long-lived branch and stays releasable.
- Pull requests merge by squash only. Titles follow Conventional Commits.
- A public organization repository merges through the merge queue. What holds elsewhere is in [0026](decisions/0026-merge-queue.md).
- The default branch ruleset requires linear history, signed commits, resolved threads, `check` and CodeQL results, plus the queue where it exists. Only the owner changes it ([0030](decisions/0030-forge-and-factory.md)).
- Auto-merge turned on with a workflow's `GITHUB_TOKEN` never enters the merge queue ([GitHub](https://docs.github.com/en/code-security/tutorials/secure-your-dependencies/automate-dependabot-with-actions)). Use the release App's token.
- release-please opens one release pull request. Merging it releases. Titles, tags, names, notes and versions follow [0020](decisions/0020-release-process.md).
- npm packages publish through trusted publishing with provenance.
- A built plugin or action ships from a protected release ref, with an attestation that the publish step checks. See [0023](decisions/0023-release-refs.md).

## Waiting on CI

- Wait with `gh run watch <run-id> --interval 30 --compact --exit-status` or `gh pr checks --watch --interval 30`.
- Never poll in a short loop. It burns the shared API quota.
