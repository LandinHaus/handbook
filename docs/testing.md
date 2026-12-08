# Testing

Few tests, each one earning its place, plus coverage floors that only rise. Tools: [0011](decisions/0011-vitest-playwright-axe.md).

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

- Each package has a coverage floor. A change that drops below it fails.
- The floor ratchets: it rises with coverage and never falls.
- Changed lines have their own floor. The default is 80%. Each repository confirms or sets its value.
- The test runner measures coverage itself. No hosted coverage service.
- Mutation testing measures test strength weekly, on core modules, never on a pull request.

## Layers

- Pure functions get closed-form unit tests. Logic packages add property tests.
- Components get browser tests, and every base component gets a server-render test.
- Pages get Playwright tests.
- Accessibility sweeps run axe at 320, 390 and 1280 px, in light, dark and forced-colors mode. Each known finding carries a reason and a review date.
- Screenshot and SVG baselines run only inside the pinned Playwright image.
- An import-rule test or lint rule guards the package layers.
- Numeric results compared across engines match by tolerance, never bit for bit.

## Fast and reliable

- Tested code takes time, randomness and I/O as parameters.
- CI runs several times slower than a laptop. A test that takes more than 5 seconds locally needs a smaller fixture.
- Committed fixtures are synthetic. Real user files feed local-only tests.

## Measured data and models

- Measured data is the reference. Other programs are only cross-checks, or a model learns their errors.
- The hold-out set, the metric and the pass rule are fixed before any fit.
- Accuracy reports keep a baseline per metric with unit, direction and tolerance. A worse value fails; a changed definition fails until recorded.
