# 0018 Other operating systems in CI

## Status

Accepted.

## Context

Most code here behaves the same on every operating system, and development happens mostly on macOS. Hosted macOS and Windows runners are scarcer and slower than Linux runners. A job that never gets a runner is cancelled, the required check fails, and the default branch turns red without a fault in the code. Some code still differs by platform, such as case-folding volumes, Unicode file names and PowerShell hook commands, so it needs a run on those systems before users get it.

## Decision

- Every pull request and every push to the default branch runs on Linux only.
- A repository with a release pull request runs its macOS and Windows jobs on that pull request only. A failure there holds the release.
- A repository without a release pull request runs its macOS and Windows jobs once a week on the default branch, on a schedule.
- A smoke test of a published package on every operating system stays in the release workflow.
- The required check `check` allows the operating system jobs to be skipped, so a pull request passes without them.

## Consequences

- A platform fault shows on the release pull request or in the weekly run, not on the pull request that caused it. Finding the cause means searching the changes since the last such run.
- Hosted runner capacity no longer turns the default branch red or holds merges.
- Pull requests finish faster and use fewer runner minutes.
- Changes made on macOS are tested there locally before they are pushed.

## Rejected

- Every operating system on every pull request: scarce runners cancel jobs and hold every merge.
- macOS on every push to the default branch: a cancelled job still turns the branch red.
- Linux only: platform-specific code would reach users untested.
