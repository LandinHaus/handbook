#!/bin/sh
# initializeCommand: runs on the host before the container starts and writes .devcontainer/.env for compose.yaml.
set -eu
# physical paths, so the mounts match the workspaceFolder the devcontainer CLI resolves
workspace=$(pwd -P)
common=$(cd "$(git rev-parse --git-common-dir)" && pwd -P)
# one compose project per checkout; COMPOSE_PROJECT_NAME in the environment still wins
project=handbook-$(printf %s "$workspace" | cksum | cut -d ' ' -f 1)
env=.devcontainer/.env
# The container can write .env. Remove it rather than write through a link it planted; noclobber fails if one reappears.
rm -f "$env"
set -C
printf 'PROJECT=%s\nWORKSPACE=%s\nGIT_COMMON=%s\n' "$project" "$workspace" "$common" > "$env"
