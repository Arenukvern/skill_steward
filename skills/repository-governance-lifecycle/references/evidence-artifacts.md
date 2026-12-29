# Evidence artifacts (portable digest)

**Canonical:** https://docs.page/arenukvern/skill_steward/core/evidence-artifacts
**Status:** concept digest for installed skills · full essay stays on docs.page

Evidence artifacts are **claim-proof records**: observations, proof, blockers,
limitations and non-claims from real work. They are not ADRs (durable decisions),
not plans (scratch/coordination), and not a diary. Keep proof levels, limitations,
blockers and non-claims inspectable when compressing to one current truth path.

## When to create or keep evidence

Only when it protects a claim from overstatement; preserves a blocked state
future agents must not misread; records a real run with commands, results,
limitations and non-claims; justifies a durable change to docs, skills, schemas,
CLI, harness contracts or governance; or teaches a shorter, safer path without
lowering the evidence bar. Do not create evidence for a normal implementation
note, a completed checklist, a homeless template, or a chat summary that does
not change future behavior.

## Bootstrap router (any repo)

| Durable value | Route |
| --- | --- |
| Decision or trade-off | ADR |
| Standing why/how | FAQ or docs |
| Repeated deterministic drift | Check, schema, validator, test, CLI diagnostic, probe |
| Weakest true current status | Current ledger |
| Real proof or blocked proof | Evidence artifact |
| Completed plan | Extract and remove |

New repos need no evidence archive: start with the claim router in `AGENTS.md`,
and a `docs/evidence/current-status.mdx` only when a current claim needs a
durable pointer.

## Canonical envelope

```yaml
status: current | historical | superseded | template | retired
evidence_type: benchmark | adoption_run | pdsa | pattern_review | postmortem | unknown_case | ledger | reference
date: YYYY-MM-DD
scope:
claim_tested:
proof_level:
commands_or_sources:
result:
limitations:
non_claims:
next_disposition:
current_status_pointer:
```

Statuses: `current` (status pointer), `historical` (provenance, not current
proof), `superseded` (newer artifact replaces the claim), `template` (reusable
shape — move to a skill/reference when stable), `retired` (truth extracted
elsewhere; remove or explicitly ignore). For cleanup turns add `commands_skipped`
and `skip_reason` without changing the shared envelope.
