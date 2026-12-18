# Dev containers

Start a repository's dev container with the devcontainer CLI on Podman. It forwards no host credentials. The decision: [0014](decisions/0014-dev-containers.md).

## Start

```sh
devcontainer up --workspace-folder . --docker-path podman --docker-compose-path podman-compose
```

The handbook's own container mounts the checkout. It mounts the checkout's `.git` and the shared git directory read-only, so it cannot change their hooks or config. Commits run on the host.

## Review what the container changed

Host tools still run some files the container can change. Review its changes to `.devcontainer/`, hook configs, install scripts and `.vscode/` before you commit or start the container again. Host git run in a subfolder uses a `.git` the container planted there. Check that `find . -mindepth 2 -name .git` prints nothing.

## VS Code

VS Code Dev Containers forwards the host's git and Docker credentials, copies its `.gitconfig` and mounts its Wayland socket. Turn this off in your VS Code user settings:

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
