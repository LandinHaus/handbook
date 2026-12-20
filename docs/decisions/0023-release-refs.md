# 0023 Release refs

## Status

Accepted.

## Context

A plugin or action that runs from git needs its built files at the ref a consumer pins. A build committed to `main` buries source changes in generated diffs. A ref that anyone can move lets a consumer's pin change under it.

## Decision

- `main` holds source only.
- CI writes the build to a generated release ref, a release branch or a tag. Consumers pin that ref.
- A ruleset covers release branches and tags:
  - only the identity of the release workflow creates or updates them;
  - no force push and no deletion;
  - tags are immutable.
- GitHub immutable releases are on where available.
- A release carries build provenance, an artifact attestation. The publish step checks it.

## Consequences

- A consumer that pins a release ref gets the same files every time.
- A change to a release ref needs the release workflow. A person cannot push to it.
- The release workflow needs an identity the ruleset can name.
- A failed attestation check stops the publish.

## Rejected

- Built files on `main`: generated diffs hide source changes.
- A movable tag or branch without a ruleset: a consumer's pin can change after review.
- Provenance without a check at publish: a missing or wrong attestation goes unnoticed.
