# 0025 Fork pull request approval

## Status

Accepted.

## Context

A pull request from a fork runs the repository's workflows with code the contributor wrote. GitHub can hold those runs until a maintainer approves them. Its default holds them only for first-time contributors. After one merged pull request, a contributor's later fork pull requests run without anyone looking.

## Decision

- Every fork pull request from an outside contributor waits for the owner's approval before any workflow runs, on every repository.
- An outside contributor is neither a member or owner of the repository nor a member of its organization.
- A public repository requires approval for all external contributors. Each repository holds the setting, and each organization too.
- A private repository runs no fork pull request workflows. One that needs them runs each only after approval, without a write token or secrets.
- The settings live as code in [LandinHaus/workflows](https://github.com/LandinHaus/workflows) ([Settings as code](https://github.com/LandinHaus/workflows/blob/main/docs/ci-conventions.md)).
- The nightly plan lists every repository of each owner. It fails on a public repository missing from the settings with a weaker policy. It reports a weaker policy of a listed or private repository, and the next apply sets it back.
- Public text never names a private repository. The settings file covers private repositories by a rule, and CI output shows each by its position and the count only.
- A hash of a name does not hide it, since guessing likely names reverses it. Names show only in a local run by the owner.

## Consequences

- An approved first pull request does not let that contributor's later ones run unattended.
- The owner approves each fork pull request from an outside contributor before its CI runs.
- Members and Dependabot open pull requests from branches in the repository, not forks, so their CI runs without approval.
- A new public repository needs its entry in the settings file, or the nightly plan reports it.
- A plan finding about a private repository names no repository. The owner runs the plan locally to see which one.

## Rejected

- Approval for first-time contributors only: one merged pull request lets later ones run unattended.
- Approval for first-time contributors who are new to GitHub: an older account skips approval on its first pull request.
- Fork pull request workflows off on public repositories: outside contributions would get no CI, even after approval.
- Private repositories named in the settings file or by a hash in CI output: the file and the runs are public.
