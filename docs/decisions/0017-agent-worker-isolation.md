# 0017 Agent worker isolation

## Status

Accepted.

## Context

Unattended agent workers run code, install packages and push branches with no person watching. A mistake or a hostile input in their context must stay inside a boundary. Each agent host also ships its own OS-level sandbox with its own rules.

## Decision

- Unattended agent workers run only inside a container or VM. That environment is the isolation boundary.
- No OS-level sandbox is required inside it. An agent host's own sandbox may stay on there, such as the workspace sandbox of Codex `auto` mode.
- The environment follows [0014](0014-dev-containers.md): only the project mounted, no host credentials, a non-root user.
- Tokens inside reach only the repositories the work needs. Server-side rules bind them (see [Principles](../principles.md#isolation)).

## Consequences

- The container or VM config is the one place to review what a worker can reach.
- Whatever the environment mounts, and wherever its network and tokens reach, a worker can change.
- Every agent host runs the same way, so one boundary covers them all.

## Rejected

- A required OS-level sandbox inside the container: it needs extra privileges or a weaker nested mode there, and it blocks git writes in linked worktrees.
- An OS-level sandbox on the host instead of a container: the host's home and credentials stay one rule away from the worker.
