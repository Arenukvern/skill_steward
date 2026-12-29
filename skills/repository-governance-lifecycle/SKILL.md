---
name: repository-governance-lifecycle
description: >-
  For ADRs, DESIGN/DX FAQ edits, north_star_impact, stale-plan hygiene, ethics, brand tone, MoE on governance conflicts, and doc-lattice changes that outlive one repair.
  Not for repo adopt/baseline, ecology compress/merge/retire, or product feature work—use repo-quality-system-lifecycle or native gates.
license: MIT
type: governance
metadata:
  author: skill-steward
  version: "1.3.0"
  category: governance
---

# Repository Governance Lifecycle

## Concept bridge (read before procedural steps)

Skill Steward procedures assume three portable lenses. If you only have this skill installed, load the digests in `references/` (they ship with the skill). Full essays live on docs.page.

| Lens | One-line | When to apply | Digest | Full |
|------|----------|---------------|--------|------|
| **Engineering Stewardship** | Keep the repo ecology understandable and improvable via observe → decide → update → prove → preserve | Friction repeats or survives one session | [stewardship-loop.md](references/stewardship-loop.md) | [docs.page](https://docs.page/arenukvern/skill_steward/core/stewardship-loop) · [North Star](https://docs.page/arenukvern/skill_steward/NORTH_STAR) |
| **Evolutionary simplicity** | Evolve toward lower future confusion (split / compress / promote / demote / delete / stay native) — not always fewer parts | Before adding, splitting, merging, or deleting a surface | [evolutionary-simplicity.md](references/evolutionary-simplicity.md) | [docs.page](https://docs.page/arenukvern/skill_steward/core/evolutionary-simplicity) |
| **Generational architecture** | Choose the smallest useful layer (G0–G5); higher is not automatically better; mature stewardship can move down | Before promoting codegen, harness actions, or new abstractions | [generational-architecture-ladder.md](references/generational-architecture-ladder.md) · [structure-grammar.md](references/structure-grammar.md) | [docs.page](https://docs.page/arenukvern/skill_steward/core/generational-architecture-ladder) |

**Install-world rule:** never rely on checkout-relative docs paths alone — they only work inside a skill_steward checkout. Prefer the shipped digests and absolute docs.page URLs. Every relative link in this package resolves inside the copied skill directory, so it works in any repo.
**Capability ladder:** native gate (this repo's own validation command) -> optional Steward CLI/MCP -> named refusal. This skill completes its loop without the CLI; see [work discipline](references/work-discipline.md).

Other shipped concepts: [evidence ladder](references/evidence-ladder.md), [evidence artifacts](references/evidence-artifacts.md), [docs lattice](references/doc-lattice.md), [North Star rules](references/north-star-rules.md), [charter and ethics](references/charter-and-ethics.md), [applicable science](references/applicable-science.md), [mixture of experts](references/mixture-of-experts.md), [storytelling ethics](references/storytelling-ethics.md).

These lenses are not a new doctrine skill (see [DESIGN_FAQ](https://docs.page/arenukvern/skill_steward/DESIGN_FAQ)). This skill *applies* them; the digests *teach* them when the docs tree is not present.

This is the central nervous system for governing an agent-operated repository. It applies to apps, libraries, tools, plugins, harnesses, and meta repos; Skill Steward itself remains a structural stewardship repo, not a domain tutorial catalog. It unifies ethics, branding, architectural decision logs (ADRs), and living documentation (FAQs) into a single, cohesive loop: **Decide → Document → Cleanup**.

Whenever an agent proposes or executes a structural shift, claim change, durable policy change, or docs-lattice change, they must walk this loop. Routine repo repairs should keep the original goal and native gate first; use this governance loop only when the repair changes durable ownership, policy, evidence, ADR/FAQ truth, or plan hygiene.

Ordinary work: [work discipline](references/work-discipline.md). Do not restate it.

## Absorbed procedures

The former standalone skills now live as references inside this skill; this repo keeps the six-skill surface. Load the reference when its procedure applies.

- **[Mixture of Experts](references/mixture-of-experts.md)** — ADR-level `amends` / `conflicts` only. Define Expert Personas, keep an Integration contract, and label a `missing_lens`. Include a Generational Architecture Skeptic and Evidence / Validation QA when the change claims architecture or proof. Not a preflight for ordinary fixes.
- **Vision alignment** — when the direction itself is uncertain, name the falsifier before writing another plan.
- **Continuity boundaries** — status claims still need a mode, a handoff, and non-claims. A handoff does not create an owner.
- **[Storytelling ethics](references/storytelling-ethics.md)** — public stories need the role ledger, creation/application ethics gates, and a disclosure block. Docs refresh belongs in [docs lattice](references/doc-lattice.md); do not open a parallel docs or storytelling queue.
- **[Applicable science](references/applicable-science.md)** — elicitation prompts, implicit-value analysis, and the virtue → proxy → limit translation matrix behind [charter and ethics](references/charter-and-ethics.md).

## The Governance Loop

**Decide → Document → Cleanup.** Use it only when a change alters durable
ownership, policy, evidence truth, ADR/FAQ truth or plan hygiene; routine repairs
keep the original goal and native gate first.

### 1. Decide
- Read [Charter and Ethics](references/charter-and-ethics.md) and
  [North Star Rules](references/north-star-rules.md) before a durable decision.
- Classify `north_star_impact`: `none`/`applies` → native workflow;
  `clarifies` → FAQ/skill/map/check; `sub_star` → explicit parent/child boundary;
  `amends`/`conflicts` → ADR + North Star diff before implementation.
- Gate questions: what pain, which value path, mechanism or new center, what the
  repo owns or refuses, where the ADR is, what check keeps the mechanism from
  becoming the mission.
- **Deletion or compression that changes no decision skips the ADR and MoE.**
  MoE is optional critique for ADR-level `amends`/`conflicts`, not a preflight;
  shipping repos keep `moe_required_for_architecture: false`.
- Plans stay a spine: fold into the open item or one deferred note, extract
  durable truth when it lands, delete the instruction. A declared rewrite lane
  is one item, not a parallel queue.

### 2. Log the decision (ADRs)
- [ADR Format](references/adr-format.md). Decisions that only live in an agent's
  context window are not valid.

### 3. Update living docs (FAQs)
- `docs/DESIGN_FAQ.mdx` (why) or `docs/DX_FAQ.mdx` (how), following
  [FAQ Format](references/faq-format.md); no corporate marketing jargon
  ([Brand Guidelines](references/brand-guidelines.md)).

### 4. Cleanup and route evidence
- Extract durable truth, then delete stale plans. For stale or overlapping docs
  choose one disposition: keep, merge, move to ADR/FAQ/skill/check/evidence/
  consumer proof, or delete. Ask what shrinks because of this change. Keep
  canonical architecture in the owning repo.
- **Compression is delivery**: credit removed rules, files, always-read bytes,
  gate time or a measured AX/DX win with before/after numbers and a green native
  gate. No live-adoption proof, no ADR when no decision changes.
- Broad split/compress/promote/demote/delete/stay-native decisions route through
  [repo-quality-system-lifecycle](https://github.com/arenukvern/skill_steward/blob/main/skills/repo-quality-system-lifecycle/SKILL.md) and
  [Evolutionary simplicity](references/evolutionary-simplicity.md).
- Evidence routing: ADR (decision), FAQ (standing why/how), skill (repeatable
  procedure), check (deterministic drift or current status), evidence artifact
  (real run proof, blocker, postmortem, unknown case), delete (completed
  checklist or stale template). Do not turn every run into evidence. Use the
  canonical envelope in
  [Evidence artifacts](https://docs.page/arenukvern/skill_steward/core/evidence-artifacts);
  ADR 0023 explains why.
- Before upgrading steward, adoption, harness-ready, or maturity language in an
  ADR/evidence note, run `steward claim check --claim <claim> --evidence <path>
  --json` when the CLI is installed; otherwise use the native gate and name the
  gap. `not_rejected` is a negative gate, not acceptance.

## Install

```bash
npx skills add arenukvern/skill_steward --skill repository-governance-lifecycle
```

## Sources

See [references/sources.md](references/sources.md) and the T1 routing cases in
[references/evals.md](references/evals.md).
