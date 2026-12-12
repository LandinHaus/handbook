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

The container mounts the checkout and, read-only, its git directory. It cannot write git hooks or git config. Commits run on the host.

Host tools still run some files the container can change. Review its changes to hook configs, install scripts and `.vscode/` before you commit on the host.

The devcontainer CLI forwards no credentials into the container. VS Code Dev Containers forwards the host's git and Docker credentials and copies its `.gitconfig`. Turn this off in your VS Code user settings:

```json
{
  "dev.containers.gitCredentialHelperConfigLocation": "none",
  "dev.containers.dockerCredentialHelper": false,
  "dev.containers.copyGitConfig": false
}
```

VS Code also forwards the SSH agent whenever `SSH_AUTH_SOCK` is set in its environment. No setting turns this off. Start VS Code without `SSH_AUTH_SOCK`, or use the devcontainer CLI.

## License

See [LICENSE](LICENSE).
