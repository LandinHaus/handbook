# 0006 Lingui

## Status

Accepted.

## Context

Every app ships English first and adds languages later. UI, CLI and server messages share one library. A copy edit to the English text must not lose a translation.

## Decision

- Lingui handles every message in UI, CLI and server code.
- Every message has an explicit `id` and its English `message` beside it in the code.
- Catalogs are PO files, one per language, changed through pull requests.
- ICU MessageFormat is the only message syntax.
- The Vite plugin compiles catalogs with `failOnMissing`. Message ids are typed.
- Logic packages return typed codes with parameters. The app maps each code to a message, and the compiler checks the mapping is complete.
- A check flags a translation as outdated when the English text under its id changes.

## Consequences

- A translator sees stable ids and the English source in standard PO tooling.
- Logic packages hold no user-facing text.
- Plugin catalogs loaded at run time and CLI catalogs built without the Vite macro need their own wiring.

## Rejected

- i18next: a second message library, ICU only through a plugin, own plural suffixes.
- Lingui with generated ids: a copy edit changes the id and drops the translation.
- FormatJS: frequent majors, untyped values, and run-time parsing unless precompiled.
- Paraglide: the English text does not sit beside the key, and build-time keys block plugin catalogs.
- An own message layer: no ICU select or rich text, and a private format with no translator tooling.
