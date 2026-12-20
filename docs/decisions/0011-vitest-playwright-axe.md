# 0011 Vitest, Playwright and axe

## Status

Accepted.

## Context

Logic packages, UI components, Web Workers and whole pages need tests. Components need real layout and media queries. Accessibility is a requirement, not a review item.

## Decision

- Vitest is the one test runner, scripts and docs sites included, with two projects. A zero-build repository uses `node:test` by [0019](0019-zero-build-repositories.md).
  - `node` runs logic packages and a server-render test of every base component.
  - `browser` runs component tests in Chromium through Playwright.
- Vitest is a dev dependency. A package that ships no dependencies keeps shipping none.
- Logic packages add fast-check property tests.
- Coverage comes from Vitest's v8 provider. Floors follow [Testing](../testing.md#coverage).
- StrykerJS runs weekly on core modules, never on a pull request.
- Playwright runs end-to-end tests on a fixed matrix: the full suite on desktop Chromium, a gating subset on phone and other engines.
- Screenshot and browser end-to-end tests run on every pull request that changes the UI, in every browser that gates a release. No browser is checked only on release pull requests.
- axe-core is the one accessibility engine, with the WCAG 2.2 AA rule tags, inside Playwright.
- Screenshot tests use Playwright `toHaveScreenshot` only, inside the pinned Playwright container image.
- Python code uses pytest.

## Consequences

- One runner, one config style and one coverage report per package.
- Screenshot baselines render the same on every machine, because the image is pinned.
- A browser regression shows on the pull request that caused it, at the cost of more CI time on UI changes.
- axe brings an MPL-2.0 dependency, which the license allow-list permits.

## Rejected

- `node:test`: no browser or Worker tests.
- jsdom and happy-dom: no layout and no media queries.
- Playwright component testing: removed upstream.
- Stryker on pull requests: too slow for a pull request gate.
- Vitest screenshots: experimental, and a second baseline store.
- Chromatic: a hosted account.
- Lost Pixel: archived.
- IBM Equal Access: a second engine with less adoption.
- The full suite on every engine: it multiplies CI time with no added contract.
