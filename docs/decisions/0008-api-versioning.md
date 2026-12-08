# 0008 API versioning and deprecation

## Status

Accepted.

## Context

Outside clients depend on a public API. They need warning before a field or route goes away, and CI must catch a breaking change nobody announced.

## Decision

- Every public route sits under a version prefix: `/v1`. Each client holds the prefix in one constant.
- The liveness probe and the OpenAPI document sit outside the prefix. The document carries the contract version in `info.version`.
- An unversioned route answers 404.
- A breaking change adds `/v2` beside `/v1`.
- A deprecated field, parameter or route keeps working for at least 6 months after the release that announces it.
- Deprecated routes send a `Deprecation` header (RFC 9745) and a `Sunset` header (RFC 8594) with the removal date.
- Not breaking: a new route, a new optional input, a new response field, a wider numeric range.
- Breaking: a removed or retyped route, method, parameter or field; a new required input; a removed request enum value; a new response enum value.
- CI compares the generated OpenAPI document with the baseline of the last release. A breaking difference without a major version bump fails.
- The baseline changes only at a release.

## Consequences

- The version shows in logs, links and cache keys.
- Clients see removals in headers before they happen.
- Before the first public release, breaking changes are allowed. The deprecation period starts with that release.

## Rejected

- A version header instead of a path segment: it does not show in logs, links or cache keys.
