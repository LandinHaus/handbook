# 0009 Versioned formats

## Context

Files and stored data outlive the code that wrote them. A reader that skips unknown keys shows part of the data and drops the rest without a word. [LandinHaus/buildguide ADR 0005](https://github.com/LandinHaus/buildguide/blob/main/docs/adr/0005-format-version.md) shows one applied case.

## Decision

- Every file format and stored record carries an integer version: `formatVersion` or `schemaVersion`.
- An added key, a removed key, a new value of a closed set or a changed meaning raises the version.
- A reader upgrades every version of user data that a release has written. It refuses a newer or unknown version as a whole, and reports the version it found and the versions it reads.
- The zod schema of each format version is the single source. JSON Schema is generated from it (see [0007](0007-fastify-and-zod.md)).
- Identifiers that other data points to stay stable across versions.

## Consequences

- A new version ships its schema, its check and its readers together.
- An older app shows a clear refusal for newer data instead of a partial view.

## Rejected

- Readers that ignore unknown keys: data loss without a message.
- A semantic version string: every addition raises the version, so one integer says it all.
