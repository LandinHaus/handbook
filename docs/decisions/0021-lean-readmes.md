# 0021 Lean READMEs

## Context

A README is the first page a visitor reads, on GitHub and on npm. Feature lists and status notes in a README repeat the docs and fall out of step with them. Text that tells how something used to work misleads a reader who wants to know how it works today.

## Decision

- A README holds four things: what the project is, how to install it, a quick start, and a link to the docs.
- Feature lists, status tags such as Experimental, configuration and technical detail live in the docs. The docs are the GitHub Pages site (see [0016](0016-docusaurus.md)) and the Markdown files under `docs/`.
- Docs are short and plain, so a reader grasps them fast. They state what holds now. They carry no history, no "previously" and no dates of changes. Release notes and git history keep the past.

## Consequences

- Each fact about a project has one home, so a change updates one page.
- A repository without a docs site keeps its detail in Markdown files under `docs/` and links them from the README.

## Rejected

- Feature lists and status tags in the README: a second copy of the docs that drifts from them.
- A changelog or history section in the docs: release notes already hold it, and readers take old behavior for current.
