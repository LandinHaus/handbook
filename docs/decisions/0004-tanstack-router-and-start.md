# 0004 TanStack Router and Start

## Status

Accepted.

## Context

The web apps deploy as static sites under a base path and prerender their main pages. Some tools are one large interactive tree.

## Decision

- Vite builds every web app.
- TanStack Router routes every app: file-based routes and a generated, typed route tree.
- Each route validates its search parameters with a zod schema.
- TanStack Start serves static apps in SPA mode with a prerender list. Start can also serve full server rendering.
- Code stays safe for server rendering: nothing touches `window` at import time.

## Consequences

- Links and search parameters fail at compile time when a route changes.
- One router serves static and server-rendered apps on the same packages.

## Rejected

- React Router: an open upstream issue breaks base path plus prerender in its current major, and search parameters are untyped.
- Next.js static export: it cannot route records that are not listed at build time.
- Astro: each main tool is one interactive tree, so islands add nothing.
