# Testing

Few tests, each one guarding against a failure that would be costly and silent. Tools: [0011](decisions/0011-vitest-playwright-axe.md).

## When to add a test

- Do not add tests by default, and never to raise coverage.
- Add or keep a test only when all four hold:
  - a silent failure would be costly, and no type, lint rule, schema, build or other test catches it;
  - it fails if your change is reverted;
  - it hardcodes its expected values, never computed by production code, locale files or mocks;
  - it runs at the single layer that owns the behavior.
- Never test copy or translations, CSS classes, constants, third-party libraries, private state, timing or call counts.
- When you touch a test that breaks these rules, delete it instead of updating it. That does not loosen a check.

## Coverage

- The test runner reports coverage. No floor fails a build, and no hosted service reads it.

## Layers

- Where a test is due: a unit test for a pure function, a browser test for a component, a Playwright test for a page.
- Browser and screenshot tests run in the merge queue, in every browser that gates a release. A pull request may run the Chromium tests its change reaches. No browser runs only on release pull requests.
- Accessibility checks run axe at a phone and a desktop width, in light and dark mode. Each known finding carries a reason and a review date.
- Screenshot and SVG baselines run only inside the pinned Playwright image.
- Numeric results compared across engines match by tolerance, never bit for bit.

## Fast and reliable

- Tested code takes time, randomness and I/O as parameters.
- CI runs several times slower than a laptop. A test that takes more than 5 seconds locally needs a smaller fixture.
- Each run gets its own home and temp folder and a clean environment. A test stops every process it starts.
- Committed fixtures are synthetic. Real user files feed local-only tests.
- A test that fails without a code change is fixed or deleted the same day. CI does not retry it.

## Measured data and models

- Measured data is the reference. Other programs are only cross-checks, or a model learns their errors.
- The hold-out set, the metric and the pass rule are fixed before any fit.
- Accuracy reports keep a baseline per metric with unit, direction and tolerance. A worse value fails; a changed definition fails until recorded.
