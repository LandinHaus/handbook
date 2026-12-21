# Testing

Few tests, each one earning its place, plus fixed coverage floors. Tools: [0011](decisions/0011-vitest-playwright-axe.md).

## When to add a test

- Do not add tests by default.
- Add a test only when all three hold:
  - it fails if your change is reverted;
  - it hardcodes its expected values, never computed by production code, locale files or mocks;
  - it runs at the single layer that owns the behavior.
- Never test copy or translations, CSS classes, constants, third-party libraries, private state, timing or call counts.
- When you touch such a test, delete it instead of updating it.
- A test written only to raise coverage breaks these rules.

## Coverage

- Each package has a coverage floor: 80% of lines, statements and functions, 70% of branches. A change that drops below it fails.
- A package measured below that has its measured value rounded down to a multiple of 5 as its floor, until it reaches the standard.
- Floors are fixed, not set to the measured value. Coverage differs between machines and CI runs, so a floor at the measured value fails builds that lost nothing.
- Changed lines have their own floor of 80%.
- The test runner measures coverage itself. No hosted coverage service.
- Mutation testing measures test strength weekly, on core modules, never on a pull request.

## Layers

- Pure functions get closed-form unit tests. Logic packages add property tests.
- Components get browser tests, and every base component gets a server-render test.
- Pages get Playwright tests.
- Screenshot and browser end-to-end tests run on every pull request that changes the UI, in every browser that gates a release. No browser runs only on release pull requests.
- Accessibility sweeps run axe at 320, 390 and 1280 px, in light, dark and forced-colors mode. Each known finding carries a reason and a review date.
- Screenshot and SVG baselines run only inside the pinned Playwright image.
- An import-rule test or lint rule guards the package layers.
- Numeric results compared across engines match by tolerance, never bit for bit.

## Fast and reliable

- Tested code takes time, randomness and I/O as parameters.
- CI runs several times slower than a laptop. A test that takes more than 5 seconds locally needs a smaller fixture.
- Committed fixtures are synthetic. Real user files feed local-only tests.
- A test that fails without a code change is fixed or deleted the same day. Only the merge queue retries a failing test, once. A flaky test goes on the quarantine list with an issue and an expiry ([CI](ci.md#flaky-tests)). CI never retries a whole run.

## Measured data and models

- Measured data is the reference. Other programs are only cross-checks, or a model learns their errors.
- The hold-out set, the metric and the pass rule are fixed before any fit.
- Accuracy reports keep a baseline per metric with unit, direction and tolerance. A worse value fails; a changed definition fails until recorded.
