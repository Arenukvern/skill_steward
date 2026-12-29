# Evidence ladder (portable digest)

**Canonical:** https://docs.page/arenukvern/skill_steward/core/evidence-ladder
**Status:** concept digest for installed skills · full essay stays on docs.page

Pair each exact claim with the **weakest** evidence that truthfully proves it; the
"does not prove" column is part of the claim boundary.

| Exact claim | Minimum evidence | Does not prove |
| --- | --- | --- |
| Skill is structurally valid | native validate command | Runtime behavior |
| T1 routing covered | native eval + `evals/cases/*.yaml` | Production agent behavior |
| Docs site wired | docs link check or documented blocked state | Repo correctness |
| Quality contract proven | type-native gate passes, or blocked evidence explains why | Harness readiness |
| Cleanup turn is useful evidence | scope, commands run, commands skipped, skip reason, non-claims | Merge readiness or maturity |
| Generated surface is fresh | owning generator/check runs cleanly | Runtime correctness |
| H2 smoke loop proven | doctor, actions list, inspect, probe, benchmark `result: pass` | H4 fresh-agent workflow |
| H2 smoke loop blocked | benchmark `result: blocked`, `blocked_by: durability_blocked` | H2 proof |
| H4 workflow proven | fresh-agent run completes one repo-specific workflow without hidden context | Product-wide correctness |
| Public reproducibility claimed | durable URL, fetchable commit SHA, exact portable command, artifact hash | Current status or product correctness |

Rule-based evals are narrow: they prevent obvious drift, not production agent
behavior. Skipped validation, blocked generators, manually synced generated
files and blocked benchmarks are work notes only when disclosed — they cannot
upgrade a readiness claim. If generated assets, registry tables, docs indexes,
manifests or skill bundles change, run the owning freshness check or label the
result unvalidated cleanup evidence.

**Adoption check:** before any readiness claim, write the exact claim next to the
weakest evidence that proves it. Never use a green skill eval, docs check or
smoke benchmark to claim product runtime correctness or H4 workflow proof.
