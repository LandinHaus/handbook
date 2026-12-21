# 0028 Stacked pull requests

## Status

Accepted.

## Context

A ticket that waits on another ticket's open pull request sits idle until that pull request merges. GitHub's native stacks let the second pull request build on the first, and they work with the merge queue ([GitHub](https://docs.github.com/en/pull-requests/reference/stacked-pull-requests)). Stacks also cost restacks after a fix and a failed part takes every part above it out of the queue. Independent work gains nothing from them.

## Decision

- Stacks use GitHub's native feature (`gh stack`), opened ready for review, never as drafts. No third-party stack tool.
- A stack is allowed in three cases only:
  - a ticket whose one blocker already has an open pull request in the same repository;
  - a large ticket split into sequential parts;
  - an ordered refactor series.
- A stack has at most 3 parts.
- Everything else stays parallel pull requests plus the merge queue.
- After a fix to a lower part, a script restacks the parts above with a signed local rebase. A conflict goes to an agent.
- Each part closes only its own issue, with one `Closes` line for it. GitHub links a part's keyword only once the part targets the default branch, so the merge step checks that the issue closed.
- Each part is reviewed on its own diff.

## Consequences

- A blocked ticket does not wait for its blocker to merge.
- A stalled lower part blocks every part above it.
- A restack rewrites the branches of the parts above the fix.
- A forge without native stacks gets the same shape by basing each pull request on the lower branch and retargeting it after the merge.

## Rejected

- Stacks for all work: parallel pull requests plus the queue need no restacks, and they cost less to repair.
- Third-party stack and queue tools: a paid second system, and some bring a queue that cannot run beside GitHub's.
- Stacks taller than 3: a restack and a failed part cost more with each part.
