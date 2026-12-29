# Verification budget (portable digest)

**Canonical:** https://docs.page/arenukvern/skill_steward/core/verification-budget
**Status:** concept digest for installed skills · full essay stays on docs.page

A verification surface is a product surface, not a pile: declare, cap and own
its cost. **The cap is an invariant; the moves are the strategy.**

## Cap as invariant

```yaml
schema: steward/verify/v1
budget:
  total_ms: 900000          # hard ceiling for the whole surface
  max_cases: 400
  max_tools: 96
  max_skipped: 8
  ratchet: never_increase_without_supersede
lanes:
  - id: unit
    adapter: native_test
    selection: affected
    budget_ms: 240000
    supersedes: [unit_legacy_*]
```

One run emits one receipt (`lane, wall_ms, cases, skipped, red, budget_used,
cache_hits, superseded, non_claims`). Exceeding a cap fails closed at the lane;
growth without a `supersedes` entry fails the ratchet. A soft warning is not a
cap. One budget owner approves growth. The contract is plain data, runner- and
language-neutral: `steward verify` is an optional accelerator; where the CLI is
absent, the repo's native runner or a one-line check enforces the same data
([capability ladder](work-discipline.md)).

## Moves as strategy

Hitting a cap triggers a **disposition choice**, not a deletion instruction. Use
the full [evolutionary simplicity](evolutionary-simplicity.md) set and the
[generational ladder](generational-architecture-ladder.md):

| Move | On a verification surface |
|------|---------------------------|
| Stay native | The language's own test runner; no wrapper |
| Split | Fast vs acceptance lanes when owner, proof, cadence or audience diverge |
| Compress | N overlapping cases -> one frozen oracle pack or conformance suite; child truths inspectable |
| Promote | Repeated friction -> a check, generator or adapter conformance suite |
| Demote | A custom runner back to a native command |
| Delete | Stale or extracted surface once durable truth lives elsewhere |

Generational architecture licenses **large** changes: replacing an accumulated
test/tool layer with contract-as-data and a conformance suite is a rewrite lane
with frozen legacy oracles and one terminal verdict, not a cleanup sprint. The
objective is stability, architecture, AX/DX and end-user/agent experience — not
a smaller number. Refactor, move and rewrite are credited delivery with
before/after numbers and a green native gate.

## Coverage without accumulation

Freeze behavioral oracles from the live implementation before replacing checks;
a case adding no new oracle is redundant. Select affected contracts by default
(import closure); `--all` only on a scheduled or owner-declared rewrite lane,
under the same cap. Cache by content hash; declare `sample: N` with a falsifier
for expensive lanes. `max_skipped` forces "run or delete with a history line".

**Adoption check:** before adding a test, eval case or tool, name the move, the
contract it serves, the budget it consumes and the surface it supersedes. If no
move applies and no supersede exists, leave the surface native. Do not add
shards to hide growth, or a watcher tool: the cap belongs to the contract,
checked by one existing check.
