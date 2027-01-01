# AGENTS.md

This repository holds the handbook in Markdown, plus workflow and Dependabot configuration. It has no build and no tests.

## Commands

- `actionlint` checks the workflows. CI runs it too, with the other shared gates. One of them fails on an em dash or an emoji ([ci.yml](.github/workflows/ci.yml)).

## Before you push

- Wait for CI with `gh pr checks --watch --interval 30`. Do not poll.
- Never use `--no-verify`.

## Add or change a decision

- One decision per page: `docs/decisions/NNNN-slug.md`. `NNNN` is the next free number, four digits. The slug names the choice in a few words.
- Each page has these sections, in this order: Context, Decision, Consequences, Rejected.
  - Context: the problem and the constraints, in a few sentences.
  - Decision: what holds, stated as rules.
  - Consequences: what the decision costs and what it requires.
  - Rejected: one line per option, with the reason.
- A changed decision is edited in place. The page states what holds and keeps no history.
- A decision that is replaced is deleted in the same pull request, with every link to it.
- When the decision picks a tool, add or update its row in [docs/stack.md](docs/stack.md).
- An undecided point is an issue of this repository, not a decision page.
- A new decision, or a change to one, needs the owner's yes.

## Public text

This repository is public. Every sentence follows these rules:

- Write the reasoning in your own words. Never copy text from private notes.
- Never name a private repository, its paths, issues or decision ids. Public repositories of CedarLoom, RangeFoundry, LandinHaus and filamend can be named and linked.
- Never name people, accounts, hosts, IP addresses, internal URLs, money, unreleased products or security weaknesses.
- No history: no "previously", no dates of changes. State what holds and why.
- No tracker references.
- A repository that differs from a decision says so in its own `AGENTS.md`, not here.

## Style

- Open each page with the result.
- One topic per sentence, at most 25 words. Active voice.
- No hedges. US English.
- Keep pages short. Link another page instead of repeating it.

## Every change considers

- Scope: the handbook states what every repository shares. A rule for one repository belongs in that repository.
- First-class target: the text on github.com, read by people and agents. Relative links resolve there.
- Links: a renamed or removed page or heading breaks links. Search for its name.

## Pointers

- [Docs index](docs/README.md): every page of the handbook.
- [Principles](docs/principles.md): how code is chosen, cut and layered.
- [Testing](docs/testing.md): when to write a test.
- [CI](docs/ci.md): the required check, pins and gates.
- [Agents](docs/agents.md): the `AGENTS.md` layout, risk classes and flows.
