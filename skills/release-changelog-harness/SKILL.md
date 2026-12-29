---
name: release-changelog-harness
description: >-
  For Changesets/dart_changesets/Melos/release-plz, CHANGELOG hygiene, release CI, install.sh, and binary/GitHub Release distribution for CLIs and meta skill marketplaces.
  Not for repo quality baselines, ADRs, harness dogfood, or domain app feature work—use repo-quality-system-lifecycle or native product gates.
license: MIT
type: governance
metadata:
  author: skill-steward
  version: "1.5.0"
  category: harness
paths:
  - "CHANGELOG.md"
  - ".changesets/**"
  - ".changeset/**"
  - "changesets.yaml"
  - "package.json"
  - "pnpm-workspace.yaml"
  - "pubspec.yaml"
  - "Cargo.toml"
  - ".github/workflows/*release*"
  - ".github/workflows/*publish*"
---

# Release & changelog harness

Make **releases understandable**: every version bump has structured intent that agents and humans can read in git — not only in a maintainer's head or a GitHub Releases textarea.

This skill is **meta harness culture** (which tool, which gates, which docs), not a package-manager tutorial. Ordinary work: [work discipline](references/work-discipline.md). Adopt the **release legibility contract** first, pick the **ecosystem-native generator** second — Changesets is one generator for JS workspaces, not the universal hammer. Extended debate: [mixture-of-experts.md](references/mixture-of-experts.md).

## Release legibility contract (normative)

1. **Notes in git** — changelog or changeset files are versioned, not release-notes-only in a web UI.
2. **Structured contributor input** — fixed shape (`.changesets/foo.md` for `dart_changesets`, `.changeset/foo.md` for Node Changesets, conventional commit scope, ADR note), not "bump when you remember".
3. **Mechanical publish path** — one documented command sequence in DX_FAQ; CI is the source of truth for "can ship".
4. **Agent-readable output** — `CHANGELOG.md` reflects what shipped; agents can answer "what changed in vX?".
5. **Why is recorded** — non-obvious toolchain choice → short ADR or DESIGN_FAQ Q&A.
6. **Install trust matches release truth** — latest release, assets, checksums, package versions and install docs agree.

## Ecosystem router

| Signal in repo | Default tooling |
|----------------|-----------------|
| `pnpm-workspace.yaml` / npm workspaces | [@changesets/cli](https://github.com/changesets/changesets) + GitHub Action |
| Single Node package, high cadence | release-please (commit-driven) or Changesets (explicit intent files) |
| Dart package / Dart-Flutter workspace | [`dart_changesets`](https://github.com/Arenukvern/dart_changesets) (`.changesets/*.md` + version PR + `version_files`), or Melos `version` + changelog, or `CHANGELOG.md` + tag + `dart pub publish` |
| Rust workspace | release-plz, cargo-release + git-cliff |
| Product harness w/ binaries | release-please + tag CI + `install.sh`; one version source ([binary-release-contract.md](references/binary-release-contract.md)) |
| Meta + CLI binary (Skill Steward) | `dart_changesets` for `steward_cli` + Release/Publish workflows + `install.sh` ([ADR 0029](https://docs.page/arenukvern/skill_steward/decisions/0029-adopt-dart-changesets-for-steward-cli), [ADR 0014](https://docs.page/arenukvern/skill_steward/decisions/0014-distribute-steward-cli-as-binary)) |

Full matrix: [ecosystem-tooling.md](references/ecosystem-tooling.md).

## Concepts (read on demand)

This package is self-contained: every relative link resolves inside the copied
skill directory, so it works in any repo without a Skill Steward checkout.
**Capability ladder:** native gate (this repo's own validation command) -> optional Steward CLI/MCP -> named refusal. This skill completes its loop without the CLI; see [work discipline](references/work-discipline.md).

| Concept | Digest |
| --- | --- |
| Mission vs delivery surface | [distribution-boundaries.md](references/distribution-boundaries.md) |
| Changesets/dart_changesets shape, private packages, release train | [changesets-shape.md](references/changesets-shape.md) |
| Binary/install trust | [binary-release-contract.md](references/binary-release-contract.md) |
| Generator choice debate | [mixture-of-experts.md](references/mixture-of-experts.md) |
| Work discipline, compression credited | [work-discipline.md](references/work-discipline.md) |
| T1 routing cases | [evals.md](references/evals.md) |

Full concept essays: https://docs.page/arenukvern/skill_steward

## When to use this skill

- "We should use Changesets like the JS community"; release process unclear, versions drift, or agents can't tell what shipped
- Adding release CI, versioning policy or monorepo publish workflow
- Auditing whether changelog tooling matches the repo archetype
- A changeset's package name fails `changeset-check.sh` / `dart_changesets status` (see [changesets-shape.md](references/changesets-shape.md))

## Workflow

1. **Classify the repo** — use `repo-quality-system-lifecycle` archetypes. Meta and harness repos need legibility; app repos also need runtime compatibility notes.
2. **Choose generator** — Changesets for multiple publishable JS packages or explicit per-PR notes; release-please for commit-driven releases; the ecosystem table for pub/Cargo. Record the choice in `docs/decisions/NNNN-release-changelog-tooling.md` when more than one option is reasonable.
3. **Wire surfaces** — DX_FAQ gets the memory-palace block (changeset, version, publish, verify tag); CI blocks publish/tag on policy; AGENTS.md gets one doc-router row; CONTRIBUTING states "every user-facing PR adds a changeset or CHANGELOG entry".
4. **Minimal shape** — contributor adds a fixed-shape intent file (`.changesets/*.md` for `dart_changesets`, `.changeset/*.md` for Node Changesets); the frontmatter names the **workspace package** (not a skill name or a generic `package-name`). Full shape, private-package config, `version_files`/`product_tag`, maintainer flow and the automated release train: [changesets-shape.md](references/changesets-shape.md).
5. **Choose distribution surface** — binaries: GitHub Release + checksums + `install.sh`; skills only: `npx skills add owner/repo`; libraries: pub.dev / npm / crates.io.

### Verify legibility

- [ ] Agent can read "what's unreleased" from git without GitHub API; CI fails when a version bump lacks notes; DX_FAQ commands are copy-paste ready.
- [ ] No duplicate version sources; if binaries, tag assets match the version SSOT and `install.sh` defaults to latest.
- [ ] `dart run packages/steward_cli/bin/steward.dart validate` / `dart run packages/steward_cli/bin/steward.dart eval` and `git diff --check` green before the release PR.

## Anti-patterns

Changesets in a Rust-only repo; changelog only on GitHub Releases; a 1,000-line release doc in AGENTS.md; static pinned install examples with real old versions; a separate tag-triggered binary workflow after a `GITHUB_TOKEN` tag push (GitHub suppresses recursive triggers — dispatch it explicitly with `gh workflow run` + `actions: write`, or use a PAT); `git clone` as end-user install for a server product.

## Related skills

| Skill | Use for |
|-------|---------|
| `repo-quality-system-lifecycle` | Repo archetype, mechanical gates, evidence path |
| `repository-governance-lifecycle` | ADRs, DESIGN_FAQ/DX_FAQ updates, plan hygiene |

T1 routing cases: [evals.md](references/evals.md).

## Install

```bash
npx skills add arenukvern/skill_steward --skill release-changelog-harness
```

## Sources

[references/sources.md](references/sources.md)
