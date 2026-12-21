# 0032 Docs per repository

## Status

Accepted.

## Context

A product's docs must match the version a user installed. One shared docs site for all products drifts from each release.

## Decision

- Each repository keeps its own docs, versioned with its releases.
- The docs hub links them. It lists the products as a pinned package and offers a product switcher.
- The hub rebuilds on each release of a product.
- A link check runs across the sites.

## Consequences

- A change to a product and to its docs ship in one pull request and one release.
- The hub shows only what a product has released.
- A broken link between sites shows in the check, not in a user's browser.

## Rejected

- All docs in the hub: they drift from the releases.
- A hub that follows each default branch: it would show unreleased docs.
