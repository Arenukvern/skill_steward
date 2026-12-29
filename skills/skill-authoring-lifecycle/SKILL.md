---
name: skill-authoring-lifecycle
description: >-
  For creating or editing installable Agent Skills, eval cases, citations, and marketplace/registry readiness in this repo.
  Not for adopting consumer repos, governance ADRs, or release automation—use repo-quality-system-lifecycle, repository-governance-lifecycle, or release-changelog-harness.
license: MIT
type: governance
metadata:
  author: skill-steward
  version: "1.3.0"
  category: marketplace
paths:
  - "skills/**/SKILL.md"
  - "**/SKILL.md"
---

# Skill authoring lifecycle

Add, review, and validate an installable skill package under `skills/` in the Skill Steward marketplace.

Ordinary work: [work discipline](references/work-discipline.md). `dart run packages/steward_cli/bin/steward.dart validate`
is the delivery gate; `dart run packages/steward_cli/bin/steward.dart eval` when routing behavior changed. Do not grow
cases the edit will not run. Cite sources in `references/sources.md`. Superseded
skill directories were removed in 0.6.0; the six guild skills are the entire
`skills/` surface. Compression, deletion and a declared rewrite lane are
credited delivery ([work discipline](references/work-discipline.md) §5).

## When to use

- User wants a new skill in this repo, or a PR touches `skills/*/SKILL.md`
- "Review this skill" or "Is this SKILL.md valid?"
- Bootstrapping `SKILL.md` for `npx skills` compatibility

## Phase 1: Creation Workflow

1. **Verify intent** — if an `AGENTS.md` line plus the native validation gate already carries the rule, do not add a skill. Merge into an existing skill when they serve one lifecycle ([ADR 0016](https://docs.page/arenukvern/skill_steward/decisions/0016-skill-cohesion-and-lifecycle-boundaries)); prefer compress or delete over a new package.
2. **Collect examples** — 2–3 prompts that should trigger, 1 that should not. Skip when the request supplies clear usage patterns.
3. **Plan resources** — decide whether the skill needs instructions only, `scripts/`, `references/` or `assets/`; delete placeholder resources.
4. **Choose a name and scaffold** — `kebab-case`, 1–64 chars; `skills/{name}/` directory equals frontmatter `name`; copy `templates/skill/SKILL.md`.
5. **Write description** — one concise block covering *what* and *when* (trigger phrases agents and people say). Activation-critical routing belongs here, not only in a body "When to use" section.
6. **Cite sources** — `references/sources.md` from the template; one row per spec/repo/paper used.
7. **Write body** — numbered steps, examples, output format; under 500 lines, rest in `references/`. PRs note in one line whether the skill sufficed or a reference had to be opened; references opened repeatedly promote back into `SKILL.md`.
8. **Evals** — T1 behavior-critical skills ([STANDARDS](https://docs.page/arenukvern/skill_steward/STANDARDS)): `references/evals.md` + ≥2 `evals/cases/*.yaml` ([case schema](references/eval-case-schema.md)). Others: optional `evals.md`. Add `agents/openai.yaml` only when Codex UI/policy metadata is useful.
9. **Register** — add the skill id to `skills.sh.json` and a row to the root `README.md` table. For broad or fragile workflows, forward-test with a fresh subagent given a natural user prompt and raw artifacts; do not leak the intended answer.

## Frontmatter template

```yaml
---
name: {same-as-directory}
description: {capability + trigger phrases, 20-1024 chars}
license: MIT
type: governance
metadata:
  author: skill-steward
  version: "1.0.0"
  category: {marketplace|multi-agent|...}
---
```

## Phase 2: Review & Audit Checklist

`dart run packages/steward_cli/bin/steward.dart validate` already enforces frontmatter, naming, registry, plugin
manifests and plan hygiene; [docs/STANDARDS](https://docs.page/arenukvern/skill_steward/STANDARDS) holds the
full format spec. Check only what a machine cannot:

- [ ] **Complete lifecycle**: covers a journey (creating + validating), mechanics bundled with the abstract rules.
- [ ] **Relative file links one level deep**; no `README.md` inside the skill folder.
- [ ] `references/sources.md` lists URLs for external claims; install command documented.
- [ ] Representative `scripts/` were run, or skipped with a recorded reason.

### Distribution Readiness

- [ ] Skill can run from a **copied directory** without relying on **agent-specific assumptions** or repo-relative paths outside its package, unless documented.
- [ ] If bundled in a product plugin, the product repo owns the copy/init script and **host manifests**; the skill stays canonical in `skills/{name}/`.
- [ ] Marketplace language distinguishes skills-only install, local copy/init, host manifests and public submission proof; vendor-specific claims cite current sources. See [plugin and marketplace setup](references/marketplace-setup.md) for the decision matrix, manifest boundaries, scaffold patterns, and private-marketplace checklist.
- [ ] Skill id in `skills.sh.json`, row in `README.md`, `dart run packages/steward_cli/bin/steward.dart validate` green; T1: `evals/cases/*.yaml` + `dart run packages/steward_cli/bin/steward.dart eval`.

## Phase 3: Deprecation & Renaming (Changesets)

No permanent "tombstone" skills. On rename or merge: `rm -rf` the old skill
directory, remove it from `skills.sh.json` and `README.md`, and generate a
changeset documenting the deletion, why it was removed and which skill replaces
it. Agents and users reading the changelog see the redirection automatically.

## On-demand references

This package is self-contained: every relative link resolves inside the copied
skill directory, so it works in any repo without a Skill Steward checkout.
**Capability ladder:** native gate (this repo's own validation command) -> optional Steward CLI/MCP -> named refusal. This skill completes its loop without the CLI; see [work discipline](references/work-discipline.md).

| Need | Load |
| --- | --- |
| Eval case schema and T1 case digest | [eval-case-schema.md](references/eval-case-schema.md) · [evals.md](references/evals.md) |
| Plugin / marketplace setup, install matrix, copy/init pattern | [marketplace-setup.md](references/marketplace-setup.md) |
| Benchmark adoption / scoreboards | [benchmark-adoption.md](references/benchmark-adoption.md) |
| Paired dogfood loop | [paired-dogfood.md](references/paired-dogfood.md) |
| October 2026 evaluation research | [evaluation-research-2026-10.md](references/evaluation-research-2026-10.md) |

## Output format for Reviews

Report as:
```
## Summary
{pass | needs changes}

## Errors (blocking)
...
## Warnings
...
```

## Install

```bash
npx skills add arenukvern/skill_steward --skill skill-authoring-lifecycle
```

## Sources

See [references/sources.md](references/sources.md). When researching, follow `skill-authoring-lifecycle`.
