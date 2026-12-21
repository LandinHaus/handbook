# 0029 Bundling pull requests

## Status

Accepted.

## Context

When many pull requests are open at once, each one waits for its turn in the queue and every merge moves the base under the rest. Combining a long list into one integration pull request clears it in one run. The risk is losing review comments or leaving an issue open.

## Decision

- When the list of open pull requests is long, they may be combined into one integration pull request.
- It carries over every review comment of its sources, each answered or fixed.
- It closes every issue its sources close: one `Closes` line per issue.
- Before it is queued, a script compares those lines with the pull request's closing references. A missing issue is added first.

## Consequences

- The queue runs one entry instead of many, and the base moves once.
- One failure holds every combined change.
- The pull request is larger than the change budget normally allows, so the owner lifts the limit with a label ([Agents](../agents.md#change-budget)).

## Rejected

- Merging all open pull requests one by one: each merge reruns the others.
- Bundling by default: a bundle hides which change broke what. It is a tool for a long queue.
- Dropping a source's comments in the bundle: a fix a reviewer asked for would be lost.
