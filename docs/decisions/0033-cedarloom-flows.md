# 0033 CedarLoom flows

## Status

Accepted.

## Context

A full flow of plan, build, review and fix suits risky work. For a small, clear change the plan and review steps cost more than the risk they remove. CI, the queue and the watcher on the pull request still catch faults.

## Decision

- The plain flow is the default: ticket to agent to pull request, with no plan or review step. The pull request is still watched and fixed until it merges.
- Critical work keeps the full flow ([Agents](../agents.md#risk-classes)).
- A trigger that lets an agent pick the flow for a ticket is planned.

## Consequences

- Most tickets reach a pull request sooner and cost fewer agent runs.
- A fault that review would have found shows in CI or after the merge.
- The risk class still sets the care: a critical change never takes the plain flow.

## Rejected

- The full flow for every ticket: it adds cost where the risk is low.
- The plain flow for critical work: it drops the spec and the deeper review that such work needs.
