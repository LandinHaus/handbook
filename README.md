# Handbook

The engineering handbook of the CedarLoom, RangeFoundry, LandinHaus and filamend repositories. It states the architecture principles, the stack per concern with the reasons behind each choice, and the testing, CI and agent practices. People and coding agents read it before they change a repository.

## Use it in a repository

Link the handbook from the Pointers section of the repository's `AGENTS.md`:

```markdown
## Pointers

- [Handbook](https://github.com/LandinHaus/handbook): principles, stack decisions, testing, CI and agent practices.
```

The repository's own `AGENTS.md` holds its commands, layers and exceptions. The handbook holds what every repository shares. A repository that departs from a decision names the departure in its `AGENTS.md`, and the handbook lists it in [Open questions](docs/open-questions.md).

## Pages

| Page | What it answers |
|---|---|
| [Principles](docs/principles.md) | How code is chosen, cut and layered |
| [Stack](docs/stack.md) | Which tool serves each concern, with a link to its decision |
| [Decisions](docs/decisions/) | One record per stack decision: context, decision, consequences, rejected options |
| [Testing](docs/testing.md) | When to write a test, at which layer, and the coverage floors |
| [CI](docs/ci.md) | The required check, pins, gates and releases |
| [Agents](docs/agents.md) | How coding agents work in these repositories |
| [Open questions](docs/open-questions.md) | Undecided points and repositories that differ from a decision |

## License

See [LICENSE](LICENSE).
