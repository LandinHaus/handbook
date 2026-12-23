# 0016 Docusaurus

## Context

Projects publish documentation sites with guides, API reference and search. The sites deploy as static files and build without network access.

## Decision

- Docusaurus builds every project documentation site. GitHub Pages hosts it.
- TypeDoc renders library reference. Scalar renders the REST reference from the OpenAPI document.
- Code examples are real `.ts` files that CI type-checks and runs.
- KaTeX renders math with `strict: "error"`, and the build fails on a render error.
- Pagefind provides search, built with the site.
- The navbar shows the repository link with star and fork counts, read once at build time. A build without network access leaves them out.

## Consequences

- Search and repository facts work offline and send no request to a third party from the browser.
- TypeDoc runs on a TypeScript compatibility package until it reads the current compiler.

## Rejected

- MkDocs Material: its maintainers have announced the end of its maintenance.
- Starlight: not yet 1.0.
- Algolia search: a third party, and online only.
