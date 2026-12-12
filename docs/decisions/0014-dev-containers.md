# 0014 Dev containers

## Status

Accepted.

## Context

Contributors and unattended agents need the same toolchain, and agents need a boundary around what they run (see [0017](0017-agent-worker-isolation.md)). A container image that changes under a tag breaks that sameness. Host credentials inside a container widen what a mistake can reach.

## Decision

- Every repository ships `.devcontainer/devcontainer.json`, except a zero-build one by [0019](0019-zero-build-repositories.md).
- Podman runs the containers: rootless, with no daemon, and with no Docker Desktop license.
- The config works with Podman. It maps the host user into the container with `--userns=keep-id`.
- Base images are pinned by digest. CLIs and tools inside are pinned to exact versions.
- Commands run as a non-root user.
- The container mounts only the project and the data it needs. No host home, no container engine socket, no privileged mode.
- No credentials enter the container. Git credential helpers and SSH agent forwarding stay off, also in editors that forward them by default.
- Git commits happen on the host, so the signing key never enters the container.
- Core dumps are off (`--ulimit core=0`).
- Browser tools for tests and agents, such as Playwright, run inside the container at exact versions.
- Agents start a container only from the config on the default branch, because `initializeCommand` runs on the host.
- Each checkout uses its own compose project name.

## Consequences

- A repository with only text still ships a container, so it starts the same way as a repository with a build.
- A tool bump changes the image tag and digest together, by hand where Dependabot cannot see it.
- After a change to the image or its creation settings, the container is rebuilt, not reused.
- A branch cannot try a new container config through an agent; a person tests it first.

## Rejected

- Docker: a daemon that runs as root, and Docker Desktop needs a license.
- Floating image tags: a tag can move, so two builds of one commit can differ.
- Core dumps on: one crash can fill the disk.
