# Eval cases (release-changelog-harness)

Two static routing cases under `evals/cases/`. They pin the release legibility
contract and keep the skill dormant for skill-authoring work. Run with
`pnpm run eval`; `pnpm run validate` checks the package shape.

| Case | Routing | What it pins |
| --- | --- | --- |
| `release-changelog-changeset-shape-trigger` | should_trigger | Description mentions Changesets/CHANGELOG/release CI; body keeps the legibility contract and install-trust rule |
| `release-changelog-skill-authoring-dormant` | should_not_trigger | Description excludes badge/catalog authoring; body still carries the contract |

Cases are static routing checks, not runtime or release-path proof. Adding a
case without rerunning `pnpm run eval` is a claim without a gate.
