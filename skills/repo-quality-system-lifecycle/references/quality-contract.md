# Repo quality contract (portable digest)

**Canonical:** https://docs.page/arenukvern/skill_steward/repo-quality-contracts
**Status:** concept digest for installed skills · full spec stays on docs.page

An **ecology disposition aid, not a paperwork gate**.

## Seven questions

1. What is this repo for? Charter, archetype, boundaries, non-goals.
2. Where is truth? Behavior SSOT, docs lattice, decisions, schemas.
3. How is quality proven? Native gate, tests, evals, probes, or truthful blocked evidence with status, scope, limitations, non-claims and a status pointer.
4. How can agents act safely when actions exist? Effects, limits, redaction, permissions, rollback, owner review.
5. How does learning persist? Failures become ADRs, FAQs, tests, eval cases or harness improvements.
6. What layer should change? Native code, repo grammar, API, schema/codegen, harness, skill, or deletion/collapse.
7. What **boldest useful path** should the repo ecology take next? Keep, compress, merge, update, remove, create, defer, move to check, move to evidence, or leave native.

Name goal, owner, native gate, bold outcome, proof, minimal controls, deleted or
compressed surface and hot-path residue first.

## Verification budget

The cap is an invariant; evolutionary-simplicity/generational moves are the
strategy inside it, including large rewrite lanes. See
[verification-budget.md](verification-budget.md).

## Anti-bureaucracy gate

Defined and shipped in [ecology-review.md](ecology-review.md): do not add a
doc, check, schema, skill, evidence artifact, command or tool unless it reduces
future uncertainty, automates repeated judgment, prevents a demonstrated
failure, enables an honest claim, or deletes/compresses an older surface. Each
new safeguard names the one it replaces.

## Baseline

Charter/scope pointer; agent map; docs map with canonical owners; ADR policy;
behavior SSOT (docs link inward); one native validation command or documented
blocked state; release path even if unreleased; for executable actions effects,
limits and redaction; where validation output persists; evidence retention.

## Owner rule and claims to avoid

**The producer repo owns architecture, public contract, release provenance, and compatibility claims.** Consumer repos own adoption proof, local deltas, blocked state and cutover commands.

**Command surface evolution:** split when ownership, proof, effects, cadence or audience diverge; compress when user intent, CI flow or navigation converges. **Doc retirement dispositions:** keep, merge, move to ADR/FAQ/skill/check/evidence/consumer proof, Move to check, or Delete.

Avoid: harness-ready from docs alone; stewarded with no validation command; a
static eval proving agent behavior; `durability_blocked` as H2 proof; H5/S5 from
one proof; a harness action when a native command or deletion would do; higher
abstraction as maturity; a green fixture or longer plan as a product use-path;
`steward doctor` as the delivery gate; a third local patch on the same owner;
forcing architecture review on a shipping repo.
