# 0018 Other operating systems in CI

## Context

Most code here behaves the same on every operating system, and development happens mostly on macOS. Hosted macOS and Windows runners are scarcer and slower than Linux runners. Hosted macOS runners often never start a job at all. A job that never gets a runner is cancelled, the required check fails, and the branch turns red without a fault in the code. Some code still differs by platform, such as case-folding volumes, Unicode file names and PowerShell hook commands.

## Decision

- Every pull request and every push to the default branch runs on Linux. Other systems run only by the rules below.
- macOS jobs run only for a tool that supports macOS: on its release pull request, and on a pull request that changes a Mac-only test. They never run in the merge queue.
- Windows jobs run on the release pull request, and a failure there holds the release. A repository that ships a Windows app may also run them in the merge queue.
- A repository without a release pull request runs its Windows jobs once a week on the default branch, on a schedule.
- A smoke test of a published package on Linux and Windows stays in the release workflow.
- The required check `check` allows the Windows and macOS jobs to be skipped, so a pull request passes without them.

## Consequences

- Without Windows jobs in the queue, a Windows fault shows on the release pull request or in the weekly run, not on the pull request that caused it. Finding the cause means searching the changes since the last such run.
- Outside those jobs, a macOS fault shows only in a local run on a Mac.
- Scarce hosted runners never turn the default branch red. A macOS job without a runner can hold a release until it runs again.
- Pull requests finish faster and use fewer runner minutes.

## Rejected

- Every operating system on every pull request: scarce runners cancel jobs and hold every merge.
- macOS on every push to the default branch: a cancelled job still turns the branch red.
- macOS in the merge queue or weekly: the job often never starts, which fails the run without a fault in the code.
- Linux only: Windows-specific code, such as PowerShell hook commands, would reach users untested.
