# Docs lattice (portable digest)

**Canonical:** https://docs.page/arenukvern/skill_steward/core/doc-lattice
**Status:** concept digest for installed skills · full essay stays on docs.page

The docs lattice keeps different kinds of truth from collapsing into one giant
README. **When a topic appears in several places, one page must be the canonical
owner and the others link to it.**

| Layer | Owns |
| --- | --- |
| Charter | Scope, boundaries, success, maturity |
| Why | Standing decisions and rationale (FAQ, ADRs) |
| How | Commands and contributor workflows |
| Spec | Normative rules |
| Map | Where to go first (agent entrypoint, docs map) |
| Evidence | Claim-proof records, current ledgers, blocked states, templates, provenance |
| Behavior | Runtime truth: code, schemas, validators, tests |
| Procedure | Agent workflow: skills |

Keep decisions, evidence and current truth separate: ADRs own durable choices,
evidence artifacts own real runs or blockers, and current ledgers own the weakest
claim true now. Historical evidence is provenance unless a current ledger points
to it. Never duplicate implementation behavior in prose when code, schemas,
tests or generated artifacts already own the truth.

For producer/consumer chains, the producer owns architecture, public contracts,
release provenance and compatibility claims; the consumer owns adoption proof,
local integration deltas, blocked state and cutover commands. Link to the
producer's canonical truth instead of copying it.

## Dispositions

When a document stops being the canonical owner choose one: **keep, merge,
move to ADR, move to FAQ, move to skill, move to check, move to consumer proof,
or delete**. For broader cleanup across docs, plans, specs, skills, tools,
schemas and evidence, this lattice supplies owner and disposition rules — it is
not the whole repository ecology review.

**Adoption check:** use this concept when a reader or agent could update the
wrong document. Minimum artifact: one canonical owner plus links from every
secondary mention.
