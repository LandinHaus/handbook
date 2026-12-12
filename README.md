# Handbook

The engineering handbook of the CedarLoom, RangeFoundry, LandinHaus and filamend repositories. It states the architecture principles, the stack per concern with the reasons behind each choice, and the testing, CI and agent practices. People and coding agents read it before they change a repository.

## Use it in a repository

Link the handbook from the Pointers section of the repository's `AGENTS.md`:

```markdown
## Pointers

- [Handbook](https://github.com/LandinHaus/handbook): principles, stack decisions, testing, CI and agent practices.
```

The repository's own `AGENTS.md` holds its commands, layers and exceptions. The handbook holds what every repository shares. A repository that departs from a decision names the departure in its `AGENTS.md`, and the handbook lists it in [Open questions](docs/open-questions.md).

## Pages

| Page | What it answers |
|---|---|
| [Principles](docs/principles.md) | How code is chosen, cut and layered |
| [Stack](docs/stack.md) | Which tool serves each concern, with a link to its decision |
| [Decisions](docs/decisions/) | One record per stack decision: context, decision, consequences, rejected options |
| [Testing](docs/testing.md) | When to write a test, at which layer, and the coverage floors |
| [CI](docs/ci.md) | The required check, pins, gates and releases |
| [Agents](docs/agents.md) | How coding agents work in these repositories |
| [Open questions](docs/open-questions.md) | Undecided points and repositories that differ from a decision |

## Dev container

This repository ships a dev container by [decision 0014](docs/decisions/0014-dev-containers.md). Podman runs it. Start it with the [devcontainer CLI](https://github.com/devcontainers/cli):

```sh
devcontainer up --workspace-folder . --docker-path podman --docker-compose-path podman-compose
```

The container mounts the checkout. It mounts the checkout's `.git` and the shared git directory read-only, so it cannot change their hooks or config. Commits run on the host.

Host tools still run some files the container can change. Review its changes to `.devcontainer/`, hook configs, install scripts and `.vscode/` before you commit or start the container again. Host git run in a subfolder uses a `.git` the container planted there. Check that `find . -mindepth 2 -name .git` prints nothing.

The devcontainer CLI forwards no credentials into the container. VS Code Dev Containers forwards the host's git and Docker credentials, copies its `.gitconfig` and mounts its Wayland socket. Turn this off in your VS Code user settings:

```json
{
  "dev.containers.gitCredentialHelperConfigLocation": "none",
  "dev.containers.dockerCredentialHelper": false,
  "dev.containers.copyGitConfig": false,
  "dev.containers.mountWaylandSocket": false,
  "dev.containers.forwardWSLServices": false
}
```

VS Code also forwards the host's SSH agent, found through `SSH_AUTH_SOCK` or the Windows OpenSSH agent, and its X11 display. No setting turns these off. Use the devcontainer CLI for a container without them.

## License

See [LICENSE](LICENSE).
