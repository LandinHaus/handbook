# 0026 Merge queue

## Status

Accepted.

## Context

When many pull requests are ready at once, merging one by one forces branch updates and fresh CI runs. Each merge waits on the last and reruns the checks of every other ready pull request. A merge queue tests ready pull requests together on top of the default branch, so nothing waits on an update.

GitHub offers the queue only in public repositories of an organization, unless the organization has Enterprise Cloud ([GitHub](https://docs.github.com/en/pull-requests/how-tos/merge-and-close-pull-requests/merging-a-pull-request-with-a-merge-queue)). A personal-account repository cannot use it, and a private organization repository cannot on the Free plan. The Free plan also allows 20 concurrent jobs ([limits](https://docs.github.com/en/actions/reference/limits)).

## Decision

- The default branch of every public repository of an organization requires GitHub's merge queue in its default-branch ruleset.
- Queue settings: squash merges, every entry must pass (`ALLGREEN`), groups of 1 to 5, build concurrency 2, a 60-minute check timeout.
- Build concurrency stays at 2 because a CI run of a large repository starts about 20 jobs. More builds would ask for more jobs than the Free plan runs at once.
- A personal-account repository and a private repository keep auto-merge: it merges on `check` once the pull request is ready.
- A merge adds a ready pull request to the queue instead of merging it. The queue merges a group once its checks pass on top of the default branch. Each pull request still closes its own issues.
- Every workflow that defines a required check also runs on `merge_group`. See [CI](../ci.md#events).
- The owner turns the queue on with a script that adds the rule to the ruleset. Agents never change a ruleset.
- The merge script and CedarLoom add the pull request to the queue and follow it until it merges. They never merge directly where a queue is required.
- If the queue removes the pull request, they treat it as a failed check and report the reason.
- GitLab uses merge trains. A forge without a queue gets merges in order, updates a branch only when its base moved, and limits concurrent CI runs.

## Consequences

- A repository whose workflow lacks `merge_group` never reports its check, so the queue times out after 60 minutes and drops every queued pull request. The workflow change comes before the ruleset rule.
- A pull request needs no branch update before it merges, and a burst of ready pull requests costs one run per group.
- A merge takes as long as a group's checks. The 60-minute timeout bounds a check that never reports.
- Every commit on the default branch passed on its own, so bisect stays clean.
- The ruleset holds the queue, so a repository without a default-branch ruleset has none.
- A repository that cannot use the queue merges on a branch tip that was not tested on top of the default branch. Its push run on the default branch runs the full gate ([0027](0027-ci-in-layers.md)).

## Rejected

- Merging one by one with a branch update first: each merge reruns every other ready pull request.
- A queue only in busy repositories: one rule for every eligible repository is simpler to check and to explain.
- Auto-merge instead of a queue where a queue exists: it merges each pull request on its own branch tip. It does not test it on top of the default branch.
- Checking only the group head (`HEADGREEN`): a failed entry could still land.
- Build concurrency above 2 on the Free plan: the job limit would hold the extra builds anyway.
- A paid plan only to get the queue in private repositories: the owner's choice, not a default.
