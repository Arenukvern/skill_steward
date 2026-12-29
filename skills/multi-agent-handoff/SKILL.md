---
name: multi-agent-handoff
description: >-
  For baton handoffs, one-obligation moves between agents, and parent-lane or parallel-batch contracts when multiple subagents share work.
  Not for repo adopt, ADRs, ecology cleanup, or product implementation—use repo-quality-system-lifecycle, repository-governance-lifecycle, or native work.
license: MIT
type: governance
metadata:
  author: skill-steward
  version: "1.2.0"
  category: multi-agent
---

# Multi-agent handoff

Structure work so multiple agents can execute sequentially without losing context.

## When to use

- Splitting a large task across explorer, implementer, and reviewer agents
- Foreman/worker or parent/subagent patterns
- Need a written baton between chat sessions or tools

## One obligation

Name one outcome. Baton rules: [work discipline](references/work-discipline.md) §2–§3
(hand off with evidence and non-claims; MoE findings do not authorize writes).
A handoff does not create an owner. Skill Steward does not schedule claims or
presence. Do not add more baton fields.

The full baton template is [handoff-template.md](references/handoff-template.md):
`Goal`, `Done`, `Next` (≤7 steps), `Constraints`, `Verification`, `Validation
status`, `Partial results`, `Context links`, `Artifact capture`.

## Concepts (read on demand)

This package is self-contained: every relative link resolves inside the copied
skill directory, so it works in any repo without a Skill Steward checkout.
**Capability ladder:** native gate (this repo's own validation command) -> optional Steward CLI/MCP -> named refusal. This skill completes its loop without the CLI; see [work discipline](references/work-discipline.md).

| Concept | Digest |
| --- | --- |
| Work discipline, compression credited, rewrite lane | [work-discipline.md](references/work-discipline.md) |
| Product-impact prefixes, batch gate questions | [batch-contract.md](references/batch-contract.md) |
| Baton template | [handoff-template.md](references/handoff-template.md) |
| Client-specific subagent hints | [subagent-hints.md](references/subagent-hints.md) |
| T1 routing cases | [evals.md](references/evals.md) |

Full concept essays: https://docs.page/arenukvern/skill_steward

## Parallel batch contract

For broad decomposable work, the parent may use a disposable batch section
instead of a new plan format. Keep only enough contract to move safely:
original goal and user acceptance check; default native gate and aggregate gates;
product impact check; detour budget and stop condition; integration capacity,
merge order and conflict policy; claim ceiling and non-claims; acceleration note;
and a hot-path promotion check for repeated verification work.

Use this compact shape before dispatching parallel lanes:

```markdown
## Parallel Batch
Original goal: {user-visible outcome}
Acceptance check: {how the parent will know the original goal is satisfied}
Product impact check: {source-owned product behavior/API/UI/perf/doc-user workflow that must change or be proven unchanged}
Default native gate: {repo-native command or reason none exists}
Aggregate gate: {final validation before claiming completion}
Detour budget: {when to stop repairing tools and return to the goal}
Claim ceiling: {strongest claim allowed if all lanes pass}
Non-claims: {adjacent claims this batch cannot prove}
Acceleration note:
- Product impact line: {recognized prefix plus proof; use support_only: Steward scaffolding only when no product surface moved}
- Saved: {time, uncertainty, or risk reduced by running lanes in parallel}
- Cost/duplication: {duplicated work, integration cost, or coordination drag caused or avoided}
- Future hot path: {command, check, skill, script, deletion, or native route created for the next run}

| Lane | Agent/role | Scope | Write set | Forbidden paths | Native gate | Direct fix? | Terminal state |
|------|------------|-------|-----------|-----------------|-------------|-------------|----------------|
| L1 | {owner} | {bounded work} | `{paths}` | `{paths}` | `{command}` | yes/no | pending |
```

Delete or collapse this batch section after synthesis unless it becomes a
review artifact. Do not preserve lane maps as project management state.
Prefixes for the product impact line live in
[product-impact prefixes](references/batch-contract.md); unused lanes close as
`leave_native`, `rejected`, `blocked_to_current_ledger` or the next terminal state.

## Parent lane contract

Parent-assigned lane contracts are the only write-authority surface. Advisory
routes, MoE findings, A2A notes and reviewer comments are inputs only. Each
assigned lane states `lane_id`, agent/role, scope, exact `write_set`,
`forbidden_paths`, inherited rules, native and aggregate gate responsibility,
`direct_fix_allowed: true|false`, claim ceiling, non-claims, escalation triggers
and a terminal state (`integrated_to_owner`, `rejected`,
`blocked_to_current_ledger`, `promoted_to_durable_owner`, `deleted`,
`reported_to_parent`, `accepted_as_input`, `partial`, `timed_out`,
`superseded`). Only a parent lane contract may set `direct_fix_allowed: true`,
and only for bounded low-risk work with exact write sets and available
validation. A2A artifacts never authorize writes or launder steward judgment.

## Landing phase

When a lane proves a fix in a temp clone, fork, worktree or external checkout,
that proof is `accepted_as_input` until the owner checkout carries the
source-owned diff **the rewrite lane declares** and reruns the native gate. Do
not treat temp proof as repo-owned evidence by default.

Before claiming integration: apply only that diff, rerun the lane's native gate
in the owner checkout, update the current ledger only if the claim changed, and
record `source_owner_status` (`temp_only`, `owner_landed_pending_gate`,
`owner_gate_passed`, `blocked_owner_dirty`) with a terminal state. If the source
checkout is dirty, keep the temp proof as a candidate and the stronger claim
unproven. A declared rewrite lane keeps one claimant, frozen legacy oracles and
one terminal verdict — local reds from unrelated breakage are not attempts.
Compression and deletion are credited with before/after numbers
([work discipline](references/work-discipline.md) §5); a rewrite is not a third
patch on the same repair.

## Workflow

1. **Decompose** — independent slices where possible; one obligation per claimant.
2. **Assign roles** — Explore (read-only), Implement (write), Review (critique).
3. **Write baton** — fill the template, keep "Next" ≤7 concrete steps; include the compact batch section before parallel dispatch.
4. **Execute one slice** — receiving agent does only "Next"; updates "Done".
5. **Record proof** — validation status before claiming completion. Skipped checks and blocked generators are non-proof, not quiet success.
6. **Land source-owned changes** — convert temp or worker proof into the owner checkout and rerun the native gate before strengthening the claim.
7. **Measure and close** — fill the acceleration note with what was saved, what duplicated work appeared and what future hot path exists. If nothing was saved, say so and keep the claim ceiling low; assign a terminal state to every lane, then delete or archive the baton.

## Product impact and anti-patterns

For product repos, name the **source-owned product** delta or product-native
gate reached. If the batch only improved Steward scaffolding, proof artifacts or
tools-about-tools, claim orientation or harness maintenance only.
**Not product acceleration**: Green Steward gates without a product delta, a native
gate, **screenshot/perf proof**, an API change or a user-facing workflow
improvement do not support an acceleration claim. When cost exceeds the saved
uncertainty, default to `leave_native`, `rejected` or a low-confidence support
claim. Route durable learning to ADR, FAQ, skill, evidence note, validator,
test or check.

Avoid: vague "continue working on X" without paths or acceptance criteria;
handoffs longer than one screen; duplicate conflicting instructions across
parent and child; subagents that repeat the parent plan instead of finding
contradiction, stale assumptions or smaller deletable designs; clean temp proof
presented as source-owned adoption; vanished subagents silently absorbed into
parent synthesis without a terminal state.

Client-specific subagent hints: [subagent-hints.md](references/subagent-hints.md).
T1 eval cases: [evals.md](references/evals.md).

## Install

```bash
npx skills add arenukvern/skill_steward --skill multi-agent-handoff
```

## Sources

See [references/sources.md](references/sources.md). When researching, follow `skill-authoring-lifecycle`.
