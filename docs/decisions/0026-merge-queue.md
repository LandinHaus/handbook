# 0026 Merge queue

## Status

Accepted.

## Context

When many pull requests are ready at once, merging one by one forces branch updates and fresh CI runs. Each merge waits on the last and reruns the checks of every other ready pull request. A merge queue tests ready pull requests together on top of `main`, so nothing waits on an update.

## Decision

- The default branch of every repository requires GitHub's merge queue in its default-branch ruleset. Queue settings: squash merges, groups of up to 5, 60-minute check timeout.
- A merge adds a ready pull request to the queue instead of merging it. The queue merges a group once its checks pass on top of `main`. Each pull request still closes its own issues.
- Every workflow that defines a required check also runs on `merge_group`. See [CI](../ci.md#events).
- The owner turns the queue on by adding the rule to the ruleset. Agents never change a ruleset.
- The merge script and CedarLoom add the pull request to the queue and follow it until it merges. They never merge directly where the base requires a queue.
- If the queue removes the pull request, they treat it as a failed check and report the reason.
- GitLab uses merge trains. A forge without a queue gets merges in order, updates a branch only when its base moved, and limits concurrent CI runs.

## Consequences

- A repository whose workflow lacks `merge_group` never reports its check, so the queue times out after 60 minutes and drops every queued pull request. The workflow change comes before the ruleset rule.
- A pull request needs no branch update before it merges, and a burst of ready pull requests costs one run per group.
- A merge takes as long as a group's checks. The 60-minute timeout bounds a check that never reports.
- The ruleset holds the queue, so a repository without a default-branch ruleset has none.

## Rejected

- Merging one by one with a branch update first: each merge reruns every other ready pull request.
- A queue only in busy repositories: one rule everywhere is simpler to check and to explain.
- Auto-merge instead of a queue: it merges each pull request on its own branch tip, without testing it on top of `main`.
