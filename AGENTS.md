# AGENTS.md

This repository holds the handbook in Markdown, plus workflow, Dependabot and dev container configuration. It has no build and no tests.

## Commands

Run these locally:

- `actionlint` checks the workflows.
- `typos` checks spelling. CI does not run it.

CI runs:

- The shared gates of [LandinHaus/workflows](https://github.com/LandinHaus/workflows): actionlint and zizmor on the workflows.
- The same gates: an em dash and emoji scan on the text, dependency review and the pull request title (Conventional Commits).
- The CodeQL job of [ci.yml](.github/workflows/ci.yml) on the workflows.
- [Scorecard](.github/workflows/scorecard.yml), weekly and on branch protection rule changes.

## Before you push

- Wait for CI with `gh pr checks --watch --interval 30`. Do not poll.
- Never use `--no-verify`.

## Add or change a decision

- One decision per page: `docs/decisions/NNNN-slug.md`. `NNNN` is the next free number, four digits. The slug names the choice in a few words.
- Each page has these sections, in this order: Status, Context, Decision, Consequences, Rejected.
  - Status: `Accepted` or `Proposed`.
  - Context: the problem and the constraints, in a few sentences.
  - Decision: what holds, stated as rules.
  - Consequences: what the decision costs and what it requires.
  - Rejected: one line per option, with the reason.
- A changed decision is edited in place. The page states what holds and keeps no history.
- A decision that is replaced is deleted in the same pull request, with every link to it.
- Add or update its row in [docs/stack.md](docs/stack.md).
- A decision without a written reason goes to [docs/open-questions.md](docs/open-questions.md), not to a decision page.
- A new decision, or a change to one, needs the owner's yes.

## Public text

This repository is public. Every sentence follows these rules:

- Write the reasoning in your own words. Never copy text from private notes.
- Never name a private repository, its paths, issues or decision ids. Public repositories of CedarLoom, RangeFoundry, LandinHaus and filamend can be named and linked.
- Never name people, accounts, hosts, IP addresses, internal URLs, money, unreleased products or security weaknesses.
- No history: no "previously", no dates of changes. State what holds and why.
- Tracker references appear only in [docs/open-questions.md](docs/open-questions.md), one issue link per open row.
- A repository that differs from a decision goes to [docs/open-questions.md](docs/open-questions.md), stated as a fact without blame, with a link to its tracking issue.

## Style

- Open each page with the result.
- One topic per sentence, at most 25 words. Active voice.
- No em dashes, emojis or hedges. US English.
- Keep pages short. Link another page instead of repeating it.

## Every change considers

- Scope: the handbook states what every repository shares. A rule for one repository belongs in that repository.
- First-class target: the text on github.com, read by people and agents. Relative links resolve there.
- Links: a renamed or removed page or heading breaks links. Search for its name.
- A workflow change waits for the owner's merge. Dependabot pin updates of the shared workflows do not ([0015](docs/decisions/0015-shared-ci-workflows.md)).

## Pointers

- [Docs index](docs/README.md): every page of the handbook.
- [Principles](docs/principles.md): how code is chosen, cut and layered.
- [Testing](docs/testing.md): when to write a test.
- [CI](docs/ci.md): the required check, pins and gates.
- [Agents](docs/agents.md): the `AGENTS.md` layout, risk classes and flows.
