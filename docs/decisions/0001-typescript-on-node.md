# 0001 TypeScript on Node.js

## Status

Accepted.

## Context

The logic packages, servers, CLIs and web apps share one language. One maintainer runs CI for several repositories. Each extra runtime line multiplies that matrix.

## Decision

- TypeScript strict is the only language for JavaScript-platform code. Sources are ESM only.
- The base `tsconfig` adds `noUncheckedIndexedAccess`, `exactOptionalPropertyTypes`, `verbatimModuleSyntax` and `erasableSyntaxOnly`.
- Everything builds, tests and runs on the newest Node.js LTS line, now 26.
- Published packages state their supported range in `engines.node`: `>=26`.
- Node strips types in development and tests. Published packages ship `tsc` output.
- Each library builds with plain `tsc`. Logic packages set `isolatedDeclarations`.
- Published packages pass publint and Are The Types Wrong, and commit an API Extractor report.

## Consequences

- CI tests one Node line, not two.
- A tool that cannot read the current TypeScript runs on a compatibility package until it catches up.
- Node refuses to strip types under `node_modules`, so packages always publish built output.

## Rejected

- A second supported Node LTS line: it doubles the CI matrix.
- tsup: unmaintained, by its own README.
- tsdown: not yet 1.0.
- Dual ESM and CommonJS output: it doubles the output and the checks.
- JavaScript with JSDoc types: weaker inference in the current compiler.
- Bun and Deno: partial Node APIs and a second runtime beside Node.
- Rust or WebAssembly kernels for logic: a second language and toolchain with no measured need.
