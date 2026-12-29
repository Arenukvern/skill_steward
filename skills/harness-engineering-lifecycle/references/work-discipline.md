# Work discipline (portable digest)

Canonical essay: [docs.page work discipline](https://docs.page/arenukvern/skill_steward/core/work-discipline). Skills link here; they do not restate this list.

1. Name the outcome: a product use-path **or** a compression/refactor target with a measured before/after (rules, always-read bytes, files, gate time, latency, AX/DX).
2. Two attempts on the same repair with no new evidence, then rewrite, delete, or hand off. A declared rewrite lane keeps one claimant, frozen legacy oracles and one terminal verdict.
3. One obligation per claimant. Adjacent finds go in the handoff. Do not absorb them.
4. Run the native gate you will rerun. A suite too slow to run on the edit is the bug.
5. **Compression is delivery.** Deleting rules, files, stale evidence or duplicate surfaces, or a measured performance/AX-DX win, is credited with before/after numbers and a green native gate — no live-adoption proof, no ADR when no decision changes.
6. Keep the plan a spine. Fold into the open item, or extract and delete. One rewrite-lane item is not a parallel queue.

Before editing a shipping repo (`app`, `library`, `cli_tool`, `plugin`, `harness`), name the outcome. Governance-only diffs are allowed when they **reduce** the compliance surface; otherwise leave work native. A rule that adds no check and no decision is debt — delete it.
In a repo that has not adopted the `steward` CLI, `quality.validate` is simply that repo's own native validation command, and `steward map`/`adopt`/`claim check` apply only where installed; the numbered rules are repo-agnostic.

**Capability ladder (any repo):** native gate (the repo's own validation command) -> optional accelerator (Steward CLI/MCP, if installed) -> named refusal (record the gap, use the native path). The loop completes at the first rung; the CLI is an optional promotion, never authority or a precondition. Capability ladder concept: https://docs.page/arenukvern/skill_steward/core/capability-ladder
