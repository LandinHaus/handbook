# 0031 Agents on a shared machine

## Status

Accepted.

## Context

Several agents often share one machine. A stop by name or pattern kills other agents' processes along with leftovers, and a test that leaves a process running slows every other run.

## Decision

- A worker stops only processes it started, by their PIDs or process group.
- Nobody runs `pkill -f` or `killall` by name or pattern.
- A test stops every process it starts.
- A scheduled cleanup removes leftovers and records each cause as a mishap, so it is fixed at the root.

## Consequences

- One worker's cleanup cannot break another worker's run.
- A leftover process points to a test or script that needs a fix.
- A worker that loses track of a PID must find it by its parent, not by its name.

## Rejected

- Stopping by name: it matches other workers' processes.
- A cleanup without a record: the same leak returns.
- One machine per worker: it costs more than the rule does. Unattended workers still run in their own container or VM ([0017](0017-agent-worker-isolation.md)).
