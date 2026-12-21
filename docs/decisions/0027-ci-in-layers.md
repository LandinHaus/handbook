# 0027 CI in layers

## Status

Accepted.

## Context

With a merge queue, one pull request runs CI twice: when it changes and when it is queued. Running the full suite both times, and again on the default branch, wastes the runners. On the Free plan the limit is 20 concurrent jobs, so a large run can spend more time waiting for a runner than running ([limits](https://docs.github.com/en/actions/reference/limits)). The proven pattern is to test the merged result once, fully, before the default branch moves, and to keep per-push CI fast ([GitHub](https://github.blog/engineering/engineering-principles/how-github-uses-merge-queue-to-ship-hundreds-of-changes-every-day/)).

## Decision

- Each event has one purpose.

| Event | Runs |
|---|---|
| Pull request | Fast, targeted feedback: lint, type check, tests of the affected areas, title, body, dependency review, CodeQL |
| Merge queue | The one full gate: type check, tests of every area the group changes on every supported runtime version, build, pack, contract |
| Default branch | Ships: release, publish, Pages and the CodeQL baseline. Where a queue exists, no repeat of its gate |
| Schedule | Audits and slow suites: extra browsers and platforms, flaky-test reports |

- The queue never skips the type check: two clean pull requests can combine into a type error.
- A repository without a queue cannot test the merge before it lands. Its push run on the default branch runs the full gate.
- Each repository has one `check` aggregate that reports on every event. It runs with `if: always()`, and its skip list is built per event.
- A skip is a job-level `if:`. A required workflow never uses `on.paths`: a skipped workflow leaves its check pending forever.
- A job that detects changed files in the queue compares against the merge group's base SHA, not the previous commit.
- A repository whose full CI takes under 10 minutes at p90 does not split it.
- A flaky test gets one retry of the test, never of the run, and only in the queue.
- A quarantine list in the repository holds the known flaky tests. They run but do not gate. Each entry has an issue and an expiry date, and the fix removes it.

## Consequences

- A pull request gets its answer in minutes, and the queue proves the combination once.
- A fault only the full gate sees, such as a break on one runtime version, ejects the pull request from the queue.
- Heavier jobs moved to a schedule find a break later. The next scheduled run catches it.
- Every `check` skip needs an entry in its per-event list. A skip that is not listed fails the aggregate.
- An ejection rebuilds the entries behind it, so a retry of the test keeps ejections rare.

## Rejected

- The full suite on every pull request push and again in the queue: it runs the same work twice and fills the runner limit.
- A full CI run again on the default branch where a queue exists: the queue already tested that tree.
- `on.paths` on a required workflow: the check never reports.
- Retrying a whole run or job automatically: it hides flaky tests and doubles the cost of a real failure.
- Checking only the group head to save cost: a failed entry could land.
