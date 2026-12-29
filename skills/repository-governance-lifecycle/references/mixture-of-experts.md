# Mixture of Experts (MoE) audit

Compact procedure restored from the retired standalone `mixture-of-experts` skill. Use MoE as critical input for ADR-level `amends` / `conflicts`, architecture or surface-shape questions, duplicated guidance, and evidence-retention audits. It is optional critique, not a preflight for ordinary fixes and not authority to write.

## When to use

- A durable decision claims to amend or conflict with the North Star.
- A design needs independent critique from orthogonal lenses (security, cost, accessibility, generational architecture, evidence).
- You suspect duplicated intent or stale evidence in a repo or skill surface.
- You need a bounded review of a multi-step plan or benchmark claim.

Skip MoE for routine repairs, single-owner implementation work, or shipping-feature delivery; parent synthesis owns those loops.

## Workflow

1. **Identify the topic** — one sentence naming what is audited and what decision it could change.
2. **Define 2–4 orthogonal expert personas** (default maximum 4; more only when the user asks for broad coverage or domains are truly independent). Do not spawn agents that merely restate the parent plan. Give each a short ownership contract:
   - `Role`: the critical lens.
   - `Scope`: evidence or subsystem inspected.
   - `Out of scope`: what the lens must not decide or edit.
   - `Expected output`: findings, contradiction, or artifact recommendation.
   - `Fallback`: what to do if the lens times out or returns partial evidence.
   - `Integration contract`: exact docs, checks, skills, or code surfaces affected.
3. **Choose lenses by risk**. Useful defaults:
   - **Generational Architecture Skeptic** — what can be deleted, collapsed, kept native, moved to docs/FAQ, extracted, generated, or promoted? Name the smallest useful layer and deletion/collapse option before recommending new tools. Uses [generational-architecture-ladder.md](generational-architecture-ladder.md) and [evolutionary-simplicity.md](evolutionary-simplicity.md).
   - **Evidence / Validation QA** — what claim is made, what proves exactly that claim, what source freshness or validation is required, and what remains a non-claim? Use for platform support, benchmarks, compatibility, and external APIs. Uses [evidence-ladder.md](evidence-ladder.md).
   - **Evidence / Retention QA** — is this an ADR, current ledger, historical evidence, template, check candidate, or deletion candidate? Name artifact status, claim protected, limitations/non-claims, and next disposition.
   - **Harness QA** — when behavior, actions, or benchmarks change, capture scope, commands exercised, evidence level reached, and remaining non-proof. Uses [stewardship-loop.md](stewardship-loop.md).
   - **Loop Compression / Pain Tutor** — what original goal is delayed, which owner can be fixed now, which native gate proves it, and which surface can disappear?
4. **Run lenses independently** — use host subagents when available and keep read-only lenses read-only unless implementation was explicitly approved. Without subagents, run lenses sequentially and label the output as non-parallel MoE.
5. **Cross-reference findings** — synthesize contradictions, missed edge cases, maintenance traps, and duplicated intent. If a lens times out or returns unusable evidence, label it `missing_lens`, `partial_lens`, `timed_out_lens`, or `superseded_lens`; retry, downgrade confidence, or state that the gap blocks a stronger claim. Include a lens-status summary when the result affects implementation, evidence, or a readiness claim:

   | Lens | Status | Integration |
   |------|--------|-------------|
   | Evidence QA | integrated | limited the claim ceiling |
   | Operations QA | partial | accepted as input, not proof |
   | Skeptic | timed_out | no stronger claim based on this lens |

   If the critique would change durable docs, skills, contracts, or tooling, recommend a Pattern Promotion Review under `docs/evidence/`. MoE findings are advisory: they do not authorize writes, assign workers, accept results, or replace parent synthesis. Execution authority and lane contracts belong to `multi-agent-handoff`.
6. **Choose output mode** — read-only critique (chat only, no created files), planning (concise plan or learning artifact), or execution (smallest scoped change plus validation; record skipped checks and what they do not prove).
7. **Present and dispose** — lead with critical findings, contradictions, and actionable recommendations. End with exactly one disposition:
   - `chat_only` — useful critique, no durable change.
   - `promote_to_artifact` — update an ADR, FAQ, evidence note, skill, docs map, or Pattern Promotion Review.
   - `convert_to_check` — repeated deterministic truth becomes a test, validator, freshness check, or harness probe.
   - `compress_existing` — merge overlapping guidance or navigation while preserving child truths.
   - `delete_or_retire` — remove stale guidance, evidence, or scaffolding after useful truth lands elsewhere.
   - `leave_native` — keep the work in the repo's existing command, framework, or owner surface.

Compact rule: **spawn for independence, synthesize for contradiction, persist only what changes future behavior.**
