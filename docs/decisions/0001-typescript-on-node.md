# 0001 TypeScript on Node.js

## Context

The logic packages, servers, CLIs and web apps share one language. One maintainer runs CI for several repositories. Each extra runtime line multiplies that matrix.

## Decision

- TypeScript strict is the only language for JavaScript-platform code. Sources are ESM only.
- Every `tsconfig` passes `tsconfig-standard` of [LandinHaus/workflows](https://github.com/LandinHaus/workflows), which holds the required strict flags, and sets `exactOptionalPropertyTypes`. Code that Node.js runs directly also sets `erasableSyntaxOnly`, `verbatimModuleSyntax` and `rewriteRelativeImportExtensions`.
- Everything builds, tests and runs on the newest Node.js LTS line, now 26.
- A package that runs on its users' machines, such as a CLI or a plugin, supports every Node.js LTS line its users' tools still support. Its `engines.node` states that range, and CI tests its oldest and newest line.
- Every other package states `>=26` in `engines.node`.
- Node strips types in development and tests. Published packages ship `tsc` output.
- Each library builds with plain `tsc`.
- Published packages pass publint and Are The Types Wrong.

## Consequences

- CI tests one Node line, two for a package that runs on its users' machines.
- A tool that cannot read the current TypeScript runs on a compatibility package until it catches up.
- Node refuses to strip types under `node_modules`, so packages always publish built output.

## Rejected

- A second supported Node LTS line for code that only runs in our own builds and servers: it doubles the CI matrix.
- tsup: unmaintained, by its own README.
- tsdown: not yet 1.0.
- Dual ESM and CommonJS output: it doubles the output and the checks.
- JavaScript with JSDoc types: weaker inference in the current compiler.
- Bun and Deno: partial Node APIs and a second runtime beside Node.
- Rust or WebAssembly kernels for logic: a second language and toolchain with no measured need.
