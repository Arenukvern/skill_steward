# AGENTS.md — map (not encyclopedia)

Claude Code loads this map via `CLAUDE.md` (symlink to this file).

Skill Steward is an Engineering Stewardship layer for agent-operated
repositories. Read [NORTH_STAR](docs/NORTH_STAR.mdx) when direction or ownership
changes; ordinary work follows [work discipline](docs/core/work-discipline.mdx).

## Start here

| I need… | Read |
|---------|------|
| Charter, scope, boundaries | [NORTH_STAR](docs/NORTH_STAR.mdx) |
| Why / how (standing decisions) | [DESIGN_FAQ](docs/DESIGN_FAQ.mdx) · [DX_FAQ](docs/DX_FAQ.mdx) · [decisions](docs/decisions/) |
| Ordinary work procedure | [work discipline](docs/core/work-discipline.mdx) · [concepts](docs/core/) |
| Repo quality + evidence claims | [repo-quality-contracts](docs/repo-quality-contracts.mdx) · [evidence ladder](docs/core/evidence-ladder.mdx) |
| Full doc index | [docs_map](docs/start_here/docs_map.mdx) · [installable skills](README.md) |

## Install Skill Steward (consumers)

```bash
npx skills add arenukvern/skill_steward
```

[Listed agents](https://github.com/vercel-labs/skills#supported-agents). Project
default `.agents/skills/`; global `~/.agents/skills/` via `-g`.

## Standing rules

1. **Original goal and native validation first** — governance shortens future
   repair loops, never delays the current fix.
   `dart run packages/steward_cli/bin/steward.dart validate` before merging;
   `dart run packages/steward_cli/bin/steward.dart eval` for T1
   behavior-critical skill changes.
2. **Refactoring is delivery** — compression, deletion, deduplication and a
   declared rewrite lane are credited when measured before/after (rules,
   always-read bytes, files, gate time, latency, agent experience (AX) or
   developer experience (DX)) and the native gate is green. No live-adoption
   proof for governance-only compression; no ADR when no decision changes.
3. **Anti-bloat and ethics** — AGENTS.md stays a map; docs ≠ code (link the
   behavior SSOT); delete rules and checklists that add no check and no decision;
   audit decisions against
   [charter-and-ethics](skills/repository-governance-lifecycle/references/charter-and-ethics.md)
   (Anti-Bloat, Reversibility, Legibility, Behavior-as-Truth, Artisan Restraint).
   Never rename by find-and-replace; confirm a zero with a text search.
   Structural stewardship only — no domain tutorial packs.
4. **Claims need matching evidence** — H2 smoke is not H4 fresh-agent proof;
   static evals are not runtime behavior
   ([evidence ladder](docs/core/evidence-ladder.mdx)).
5. **Plan hygiene** — any planning tool is fine; when done, extract into
   ADR / FAQ / code / harness and delete stale plan files
   ([doctrine](docs/start_here/executable-plans.mdx)).

Routine loops (two attempts, one claimant, use-path, native gate, spine) live in
[work discipline](docs/core/work-discipline.mdx), not here. This meta repo keeps
`moe_required_for_architecture: true` for ADR-level work; `steward adopt` turns
it off for shipping archetypes.

## Guild skills (in-repo)

| Skill | Use when |
|-------|----------|
| `repo-quality-system-lifecycle` | Adopt or audit a repo quality contract |
| `repository-governance-lifecycle` | ADRs, FAQs, charter, plans, MoE, vision, continuity, docs, stories |
| `multi-agent-handoff` | One obligation moves to another agent. A handoff does not create an owner |
| `skill-authoring-lifecycle` | Create or change a skill, including evals and citations |
| `harness-engineering-lifecycle` | Local contract through cross-repo harness proof |
| `release-changelog-harness` | Release, changelog, and marketplace install |

Superseded skill directories were removed in 0.6.0; the six guild skills above
are the entire `skills/` surface.

## Validation

```bash
dart run packages/steward_cli/bin/steward.dart validate
```

CI: `.github/workflows/validate-skills.yml`.
