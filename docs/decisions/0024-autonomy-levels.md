# 0024 Autonomy levels

## Status

Accepted.

## Context

Owners differ in how much they want to decide. Agents need defaults that fit one owner's level, and some actions need more care than others, whatever the level.

## Decision

- One autonomy level sets how much human involvement a repository or user expects. It sets the defaults.
- Per-action settings override the level. A user, an owner or a repository can set each one:
  - removals;
  - merge;
  - release;
  - closing issues;
  - owner labels;
  - config edits;
  - new dependencies;
  - workflow dispatch.
- Agents never change an autonomy setting.
- Risk classes stay routine, elevated and critical ([Agents](../agents.md#risk-classes)).

## Consequences

- One setting moves all defaults. An exception is one per-action line.
- A person must edit each autonomy setting. An agent that needs a change asks the owner.
- The level and the risk class are separate: a high level never lowers a class.

## Rejected

- Per-action settings only: every repository repeats the full list.
- One level with no overrides: one risky action drags the whole level up or down.
- Agents that tune their own settings: an agent could widen its own rights.
