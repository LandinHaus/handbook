# 0005 Mantine and Lucide

## Status

Accepted.

## Context

Several React apps need one component kit with a theme, forms, dates and tables. Non-React surfaces, such as Docusaurus sites and plain browser scripts, share the same colors and spacing.

## Decision

- Mantine is the one component kit for every React app.
- The Mantine theme is generated from the shared design tokens. The tokens stay CSS variables for non-React surfaces.
- `@mantine/dates` handles dates. A date library handles time zones, because Mantine date values carry no zone.
- `@rjsf/mantine` renders forms that a JSON Schema drives.
- Mantine is pinned exactly. All repositories move to a new major together, in one coordinated upgrade.
- Lucide provides icons: `lucide-react` in React and `lucide-static` elsewhere. Own icons follow Lucide's grid.

## Consequences

- Every app shares one look, one theme source and one upgrade path.
- Mantine has one main author. The project accepts that risk.
- Density for coarse pointers comes from CSS variables, set in the theme.

## Rejected

- react-aria-components: every style is own code, there is no theme or form renderer, and its i18n provider breaks hydration under TanStack Start.
- shadcn/ui: its Tailwind classes do not work on non-React surfaces, and copied components are merged by hand.
- HeroUI: Tailwind-bound, own token names, no density variable.
- React Spectrum: the vendor's look, with colors and padding not customizable.
- Base UI and Radix: no date, time or table components.
- MUI: the free data grid limits pages to 100 rows.
- Tailwind on own components: a second vocabulary, and its reset conflicts with Docusaurus.
- Astryx: beta, frequent breaking changes, far heavier bundles, no server rendering under TanStack Start.
- Phosphor icons: no release for more than a year.
- Tabler icons: maintained and close, but Lucide wins on release cadence, typed props and its static package.
