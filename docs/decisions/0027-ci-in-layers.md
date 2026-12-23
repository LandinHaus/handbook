# 0027 CI in layers

## Context

With a merge queue, one pull request runs CI twice: when it changes and when it is queued. Running the full suite both times, and again on the default branch, wastes the runners. On the Free plan the limit is 20 concurrent jobs, so a large run can spend more time waiting for a runner than running ([limits](https://docs.github.com/en/actions/reference/limits)). The proven pattern is to test the merged result once, fully, before the default branch moves, and to keep per-push CI fast ([GitHub](https://github.blog/engineering/engineering-principles/how-github-uses-merge-queue-to-ship-hundreds-of-changes-every-day/)).

## Decision

- Each event has one purpose. The rules are in [CI](../ci.md#layers).
- The queue never skips the type check: two clean pull requests can combine into a type error.
- A repository without a queue runs the full gate on the pull request, and nothing repeats it on the default branch.

## Consequences

- A pull request gets its answer in minutes, and the queue proves the combination once.
- A fault only the full gate sees, such as a break on one runtime version, ejects the pull request from the queue.
- Heavier jobs moved to a schedule find a break later. The next scheduled run catches it.
- Every `check` skip needs an entry in its per-event list. A skip that is not listed fails the aggregate.

## Rejected

- The full suite on every pull request push and again in the queue: it runs the same work twice and fills the runner limit.
- A full CI run again on the default branch where a queue exists: the queue already tested that tree.
- `on.paths` on a required workflow: the check never reports.
- Retrying a test, a job or a run automatically: it hides flaky tests and doubles the cost of a real failure.
- Checking only the group head to save cost: a failed entry could land.
