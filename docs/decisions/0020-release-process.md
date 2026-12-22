# 0020 Release process

## Status

Accepted.

## Context

Every repository that releases runs release-please. A reader should tell the project and version from a title alone and scan the notes at a glance. Notes in sections, with commit links and one collapsed section per package, are hard to scan. release-please sets titles, tags and changelog types from its configuration ([manifest releaser](https://github.com/googleapis/release-please/blob/main/docs/manifest-releaser.md)). It cannot name a release `<repository> v<version>` or print the notes as one flat list.

## Decision

- release-please opens one release pull request from the Conventional Commits on `main`. The owner merges it, and the merge releases.
- release-please leaves `always-update` and `separate-pull-requests` unset. A merge that leaves the notes unchanged does not rewrite the release pull request ([manifest releaser](https://github.com/googleapis/release-please/blob/main/docs/manifest-releaser.md)).
- CedarLoom/cedarloom, CedarLoom/directory and LandinHaus/workflows merge to `main` several times a day. They refresh the release pull request once a day and on a manual run.
- Their push run opens and updates no release pull request. It only releases a merged one, so the merge still releases at once.
- Before merging there, the owner runs the release workflow by hand and waits for the checks. The release then lists every change on `main`.
- Every other repository refreshes the release pull request on each push to `main`.
- Only the release App writes to the release branch. A file derived for a release is written on `main`, in the release run or by that App.
- The caller names each file the App derives onto the release branch in the `derived` input of `release-pr.yml`. A job on the light path checks its content.
- One version per repository. Every package, app, plugin and manifest of a repository carries it, and all of them release together.
- release-please has one package, the root `.`. Every other versioned file of the repository is in its `extra-files`.
- Repositories do not share a version. Each one releases when it has changes.
- Release pull request title: `chore(main): release <repository> v<version>`, set by `pull-request-title-pattern`.
- Tag: `v<version>`, set by `include-component-in-tag: false`.
- Release name: `<repository> v<version>`.
- Release notes: one flat bullet list of user-visible changes. Breaking changes come first, each marked `**Breaking:**`. Each entry links its pull request. The notes have no headings, commit links or collapsed sections.
- The `finish-release` action of [LandinHaus/workflows](https://github.com/LandinHaus/workflows) sets the name and the notes after release-please creates the release. It runs in a job of its own.
- Changelog types are the same everywhere. `feat`, `fix`, `perf`, `revert` and `docs` reach the notes and start a release. `refactor`, `test`, `build`, `ci`, `chore` and `style` stay hidden.
- A breaking change carries `!` in the pull request title, such as `feat!:`. A footer alone gives a notes entry without its pull request link.
- Dependabot commits as `chore(deps)` and `chore(deps-dev)`: `commit-message: { prefix: chore, include: scope }` on every ecosystem. A dependency update alone releases nothing.
- The shared configuration is `templates/release-please-config.json` of LandinHaus/workflows, with the caller workflows `templates/release.yml` and `templates/release-npm.yml`.
- A release pull request that changes only versions and changelogs runs a light CI. The `release-pr.yml` workflow of [LandinHaus/workflows](https://github.com/LandinHaus/workflows) decides it.
- It is light only when the release App opened it and made its last change, on release-please's own branch.
- Every changed file must be the manifest, a changelog, a version file or a derived file named by the base's `release-please-config.json` or the caller.
- Outside derived files, each changed line may only swap the old version for the new one. Changelogs may only gain lines.
- Anything else runs full CI, including a push by a person onto the release branch.
- The light run skips tests, builds and site builds by a job-level `if`, so required checks still report.
- The light run keeps CodeQL, the shared gates, dependency review, the title check and checks of generated files.
- CodeQL runs on every pull request, release pull requests included. The ruleset's code scanning rule blocks a merge without its results.
- The light run also keeps every job that runs only on the release pull request, such as the Windows jobs of [0018](0018-other-operating-systems-in-ci.md).
- In a run the release App started, CI fails when a version does not increase or the changelog lacks the version's heading.
- A repository that changes its tag format keeps its old tags. It sets `last-release-sha` to the commit of its last release, so release-please finds where to start. It removes the setting once the first release in the new format is merged.

## Consequences

- `CHANGELOG.md` and the release pull request keep release-please's sections and commit links. Only the GitHub Release is flat.
- Every repository runs one more job, pinned like the shared workflows. An owner with the Actions policy `selected` allows `LandinHaus/workflows/actions/*@*`.
- A repository whose packages had their own versions moves them to one version in a major release.
- A release of one package of a repository releases every package of it, unchanged ones included.
- release-please rewrites the release pull request when its notes change, at each push or at the daily refresh. The light run keeps each rewrite cheap: it runs the gates, CodeQL and the release-only jobs, not full CI.
- With the daily refresh, a merged change reaches the release pull request up to a day later. A manual run of the release workflow refreshes it at once.
- A version-only change reaches the tag without the tests the light run skips. A test that breaks on the new version shows in the merge group of the release pull request, which runs full CI. Where no queue exists, it shows on `main`.
- Each workflow with heavy jobs calls `release-pr.yml` once and gates those jobs. Its required jobs skip only by `if`, never by a path filter.

## Rejected

- One version across all repositories: unrelated projects would release without changes, and a version would no longer say what changed.
- Separate versions per package, also with the `linked-versions` plugin: each package keeps its own component, tag and collapsed section in the release pull request.
- release-please's `github` changelog type: it lists every merged pull request with its author, chores and CI changes included.
- The default release name `v<version>`: in a feed or a notification, the name alone does not say which project released.
- Full CI on every release pull request: release-please rewrites it whenever its notes change, and each rewrite reruns tests that version lines rarely break.
- A refresh after every push where `main` gets several merges a day: each rewrite reruns the light run and CodeQL many times a day.
- Any second commit on the release branch: the light check cannot tell a derived file it was not told about from a new script.
- `always-update`: it rewrites the release pull request after every push to `main`, also when the notes stay the same.
- Skipping CodeQL on a light release pull request: the code scanning rule then blocks its merge.
- Path filters for release pull requests: a workflow skipped by a filter leaves its required checks pending and blocks the merge.
- The branch name or the file list alone as the test: anyone with push access can use that branch name. A version file can also carry a new script.
- A component in the tag, such as `<repository>-v<version>`: the repository already names the project, and tools that pick the newest release expect `v<version>`.
