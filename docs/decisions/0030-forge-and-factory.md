# 0030 What the forge owns

## Status

Accepted.

## Context

A software factory such as CedarLoom builds, reviews and merges changes. Branch protection, secrets and access decide what is allowed at all. If the same tool sets and follows those rules, a mistake in the tool can widen its own rights.

## Decision

- The forge and the team own these, kept as code where the forge allows it:
  - branch protection and rulesets;
  - required checks;
  - secrets and environments;
  - releases;
  - access.
- The software factory reads these settings and respects them. It never changes them.
- A change to one of them is a pull request that the owner merges, or an owner-run script.
- Bringing your own setup is fine. CedarLoom works alongside it: see [Working alongside your setup](https://cedarloom.github.io/cedarloom/alongside).

## Consequences

- A team can swap the tool and keep its rules.
- A rule changes in review, in one place, with a history.
- A setting that is not in code is a gap to close, not a reason for an agent to change it.

## Rejected

- Agents that set up rulesets and secrets: a leak or an error in the agent would change the rules it follows.
- Rules held only in the factory's settings: a team that leaves the tool loses them.
