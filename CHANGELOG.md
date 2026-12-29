# skill-steward

## 0.8.1

### Patch Changes

- Move the release train to `dart_changesets` for `steward_cli`: intent files live in `.changesets/*.md`, `changesets.yaml` syncs `steward_version.dart`, `server.json`, plugin manifests and marketplace entries through `version_files`, and the final `vX.Y.Z` tag plus GitHub Release stays the binary distribution contract via `product_tag`. The release workflow assembles version PRs and dispatches a per-tag `Publish` workflow that builds binaries, uploads checksums, verifies the release and queues MCP Registry publish. Removes the Node `@changesets/cli` train, `sync_versions.dart`, and the root pnpm command facades; root `package.json` and its lockfile remain only for `@docs.page/cli` docs checks.
- Compress the governance and skill surface while crediting refactoring as delivery: `AGENTS.md` drops the generated GitNexus MUST block and duplicated checklists; the North Star, work discipline, all six portable skill digests, governance loop, and `steward adopt` AGENTS.md generator treat compression, deletion, and declared rewrite lanes as delivery with before/after numbers and a green native gate. Compress all six guild skills into focused entrypoints with on-demand references, refresh eval cases, and close orphaned links and tombstones. Add capability-ladder and verification-budget guidance to the skills and canonical docs so skills complete their loop with a repo's native gate, optional Steward CLI/MCP, or named refusal, and budgets are runner-neutral contract invariants. Migrate shared concepts into portable, self-contained skill references with no checkout-escaping links.
- Restore the compact procedures lost in the 0.6.0 skill consolidation inside their absorbing guild skills instead of restoring standalone directories. `repository-governance-lifecycle` gains `references/mixture-of-experts.md` (ADR-level MoE audit procedure), `references/storytelling-ethics.md` (role ledger, creation/application ethics gates, disclosure block), and `references/applicable-science.md` (elicitation prompts and virtue → proxy → limit matrix), plus a truthful `charter-and-ethics.md` note; `skill-authoring-lifecycle` gains `references/marketplace-setup.md` (layers, public/private decision matrix, host manifest boundaries, scaffold layouts, private-marketplace checklist, repo-local copy/init pattern); `harness-engineering-lifecycle` gains `references/mcp-production-practices.md` (design, transport, auth, operations, gateways, legibility). Each skill links its new references in `SKILL.md`, records provenance in `sources.md`, adds an eval case and T-row in `references/evals.md`.
  
  Update `skills.sh.json` with `$schema`, groupings, and retired-slug redirects so skills.sh can route old installs to their current owners; extend `steward sync` to read groupings/redirects/hidden and own the June-wave retired names; update stale FAQ/catalog/distribution text. Also apply the Dart 3.13 `final` parameter cleanup across `steward_cli` so the pre-existing SDK constraint analyzes and tests cleanly.

## 0.8.0

### Minor Changes

- b023e59: release-changelog-harness 1.3.0: the Dart/Flutter lens now routes to dart_changesets — the Dart-native changesets engine (intent files, pub_semver cascade, per-tag OIDC publish trains with built-in dependency wait; production-proven on the mcp_flutter 8.0.0 and oka 0.12 trains). Ecosystem router and generator-choice tables gained Dart rows; `.changesets/**` + `changesets.yaml` added to trigger paths; Dart intent-file variant documented alongside the npm shape.

### Patch Changes

- e32e99a: Add `references/structure-grammar.md` — the shape of a G1 layer (role prefixes as the mechanism, layer families, domain anatomy, the seven laws, archetype map, anti-patterns, falsifiers), linked from the Generational architecture concept bridge. Knowledge files are taught as a rare adjacency (default none), not a birth requirement.

## 0.7.2

### Patch Changes

- 7133cca: CI drift guard: plugin manifests and root marketplace entries must match package.json version (extends `mcp:registry:check`). MCP publish pushes GHCR `:version` and `:latest` (same build) when version matches main; `server.json` stays pinned to the exact version tag.
- 31d6489: Sync root agent plugin `plugin.json` files and matching `marketplace.json` entries for this repo's root plugin (`.plugin`, `.claude-plugin`, `.codex-plugin`, `.cursor-plugin`) via `changeset:version` / `sync_versions.dart` so `version` matches `package.json`.

## 0.7.1

### Patch Changes

- e61e5a6: 0.7.1 is the first **published** release that ships the 0.7.0 product changes (never released as a GitHub Release): MCP legacy removal including hard-delete of pipeline execution tools such as `steward_run_pipeline`, steward v1 actions-only config, OCI image `ghcr.io/arenukvern/steward-mcp`, and official MCP Registry publishing as `io.github.Arenukvern/steward-mcp`. See CHANGELOG **0.7.0** and `docs/migrations/pre-v1-pipelines-to-steward-v1.mdx`.

  CI and release pipeline: macOS 15 runners, existing-tag finish dispatch, actionlint in validate, checksum basename contract, partial-release gates, and pinned actionlint download.

## 0.7.0

### Minor Changes

- a15a8ce: Add `steward sync`: diff installed skill copies against the `skills.sh.json` marketplace manifest and prune skills this repository retired (report-only by default, `--prune` to delete, `--global` and repeatable `--path` to widen scope, `--json` for automation with exit 1 on drift). Steward-authored skills from other repos are reported as unrecognized and never pruned, and foreign skills sharing an install directory are untouched.
- b49753f: Remove pre-v1 `pipelines` parsing, legacy `steward bundle` output, and MCP pipeline execution tools. Use `schema: steward/v1` with typed `actions` instead; see docs/migrations/pre-v1-pipelines-to-steward-v1.mdx.

### Patch Changes

- f7813fd: Stop eval:ax from overwriting committed AX stage history; write ephemeral ax-latest-run.json by default.
- d25217d: Add AX behavioral eval suite (`steward eval --ax`) with description-router baseline cases under `evals/cases/`.
- 867964b: Demote repo-quality ecology, product-impact, and multi-repo prose to on-demand references; SKILL.md under 12KB.
- d92cf03: Narrow guild skill descriptions for routing clarity; fix harness cold-start When-not, dormant eval, and dead dogfood falsifier link.
- a327f93: Ship portable work-discipline digests in all guild skills, dedupe two-loop restatements, and add research/experiment archetype row.
- 6e6d95f: Document how consumers remove installed skills that upstream deleted: `npx skills update` never prunes removed skills, so the updating-installed-skills guide now covers `npx skills remove`, direct removal from the universal store and symlinked or plain-copy agent directories, dangling-symlink checks, and the current six-skill guild surface.
- 3643a1d: Add MCP Registry manifest (`io.github.Arenukvern/steward-mcp`), OCI Dockerfile, version-sync wiring, and install docs. No registry publish until the release workflow lands.
- 3c7df17: Wire MCP Registry publish as workflow_dispatch from the release job (GITHUB_TOKEN releases do not fire release webhooks).

## 0.6.0

### Minor Changes

- 9c3e7cb: Remove the nine superseded skill directories as a hard cut (they were redirect stubs): `docs-refresh-lifecycle`, `mcp-harness-repo-maintainer`, `mixture-of-experts`, `plugin-marketplace-setup`, `skill-eval-improve`, `skill-source-citations`, `steward-continuity-boundary-lifecycle`, `storytelling-ethics-lifecycle`, and `vision-alignment-foresight`. Installs of these names no longer resolve; their procedures live in the six guild skills.

  The eval-case schema, paired-dogfood guide, benchmark-adoption guide, October 2026 evaluation research, and the offline `compare_dogfood.dart` helper move to `skill-authoring-lifecycle`; the output-guidance reference moves to `harness-engineering-lifecycle`. The validate-on-save plugin references only `skill-authoring-lifecycle`, and `steward map` recommends only living skills. This breaks consumers installing or referencing the removed names.

## 0.5.1

### Patch Changes

- c1629bb: Reconnect core concepts into cold-installed skills with portable digests and Concept bridges; harden checkout-only docs links to absolute docs.page URLs and repair governance reference hrefs.
- e2a44ad: Preserve validator failures and diagnostics in the Cursor edit hook without
  retrying the same validation through a package manager; accept relative paths.
  Clarify native-work entry routing, installed-copy diagnosis, and the distinction
  between static skill checks and held-out behavioral evidence.

  Add an offline paired-dogfood comparison helper with deterministic regression
  controls and a primary-source evaluation guide through October 13, 2026.
  Separate skill usefulness from MCP conformance, effect safety, and concept value;
  keep missing metrics and failed runs visible without automatic promotion.

  Add bounded Skillgrade development fixtures, retain blocked Codex/ZCode setup evidence, and define staged external benchmark adoption with separate correctness, safety, usefulness, efficiency, and coverage scoreboard dimensions.

  Fix targeted macOS Codex/ZCode pilot adapters, retain native-client telemetry and
  timeout receipts, and record real paired results without an uplift claim. Narrow
  routine-repair skill routing and remove redundant per-trial ZCode catalog startup.

  Return failing process status for failed/rejected actions, probes and benchmarks
  in both output modes. Run optional skills' declared eval cases instead of
  silently skipping them; explicit zero-case requests now report skipped and fail.
  Record the refreshed adopter baseline, including failures and anonymized private
  workflows. This changes exit behavior for automation using older binaries.

  Scope plugin discovery consistently across validation and bundling: native Dart
  or MCP packages without a Steward manifest no longer fail Steward validation.
  Present Steward manifests and unclassified wiring retain strict validation.

  Add optional bounded outcome guidance through a shared typed core for CLI
  results and read-only MCP explanation/doctor, explicit prompts and a method
  resource. Preserve original goals, native exits and unknown interpretations;
  provide `--no-guidance` for facts-only output. Doctor now separates
  `eligible_actions` from empty legacy `next_actions`. Ecology filename signals
  trigger review rather than implying completion or compression. Remove free-text
  keyword routing from blocked explanations. Record the exposed three-arm guidance
  comparison separately from skill usefulness and official benchmarks.

  Shorten shared result guidance and distinguish policy/source/executed-copy
  ownership, fresh native output and protected input evidence. Suppress generic
  expansion references on success. Record frozen ambiguous-owner comparisons,
  actual sampled edit effort, wrong-owner/evidence violations, a quarantined oracle
  defect and separately labeled exposed reruns. Keep native exits and facts-only
  output unchanged.

  Compile the CLI once for exit/coverage process regressions, removing repeated
  interpreter startup and load-dependent teardown races while retaining assertions
  and native execution bounds. Narrow the pilot freeze inventory to execution
  inputs and refuse an unqualified oracle family before model execution.

  Make CLI guidance and MCP doctor advice opt-in; consolidate current evidence navigation and prioritize ordinary workflow reuse over additional benchmark integrations.

## 0.5.0

### Minor Changes

- 2fd7186: Add storytelling-ethics-lifecycle for public stories of any work: creation ethics, application ethics, story hygiene, and generated/curated/authored disclosure.

### Patch Changes

- 57200eb: Fail `steward validate` when skill frontmatter is YAML that `npx skills` would skip.
- 95220a1: Quote repo-quality-system-lifecycle skill description so npx skills can parse it.

## 0.4.8

### Patch Changes

- f368248: Clarify Skill Steward's repository-as-library metaphor in README and docs.

## 0.4.7

### Patch Changes

- feded9a: Teach and dogfood a skills-only agent bundle distribution pattern with local Codex, Cursor, Claude, and Open Plugin manifests.

## 0.4.6

### Patch Changes

- e50dbff: Add `steward action run <id> --json` for bounded execution of auto-approved declared actions.

## 0.4.5

### Patch Changes

- d928c26: Clarify the steward CLI as a bounded stewardship surface, split validation into skills, registry, repo-contract, evidence, and all lanes while preserving bare `steward validate` as the CI-friendly alias, document evolutionary simplicity as the parent split/compress/promote/demote/delete pattern, and add eval guardrails for compression/deletion/native ownership across MoE, handoff, harness, and skill-eval workflows.
- bba4808: Tighten install/update trust boundaries by validating skill sources more strictly, requiring explicit local-source allow-listing, tightening path handling, and updating installer docs/runbook defaults and release checks.

  This includes:

  - adding a shared source classifier for install/update with explicit local/file source opt-in
  - requiring successful copy before updating `skills.json` commit pins
  - making `install.sh` path update behavior opt-in and documented around pinned installer usage
  - extending release verification to validate release assets against `checksums.txt` and to detect stale install/doc pins

- 487d744: Clarify public dogfood reproducibility evidence boundaries in docs and governance skills.

## 0.4.4

### Patch Changes

- afc7d58: Update GitHub Actions workflow dependencies to Node 24-ready majors to remove Node 20 deprecation warnings.

## 0.4.3

### Patch Changes

- 1531835: Update release-changelog-harness guidance for single-owner binary release workflows, release postflight verification, and stale install pin checks.
- 84bdeec: Fix benchmark durability checks so declared input paths with spaces or untracked parent directories are blocked correctly.
- 09388fa: Allow generated Changesets Version PRs to pass the changeset gate so automated releases can complete.
- 1531835: Make the binary release path single-owner and self-verifying so GitHub latest release, assets, versions, and install docs stay aligned.

## 0.4.2

### Patch Changes

- 92f7c46: Gate direct GitHub Release asset jobs on the resolved release tag instead of the Changesets `published` output, which stays false for the repo's custom tag-only publish script.

## 0.4.1

### Patch Changes

- 85eb427: Create GitHub Releases directly in the release workflow after Changesets publishes, including changelog notes and binary artifacts, instead of relying on a tag-triggered workflow suppressed by `GITHUB_TOKEN`.

## 0.4.0

### Minor Changes

- 91138f4: Massive skill consolidation based on MoE audit (ADR 0016). Consolidated 7 skills into 2 holistic lifecycle workflows to reduce fragmentation:
  - Merged `harness-generalization` and `cross-repo-remediation` into `harness-engineering-lifecycle`.
  - Merged `north-star-governance`, `adr-records`, `faq-driven-docs`, `ethical-stewardship`, and `repo-brand-identity` into `repository-governance-lifecycle`.
- 91138f4: Replaced tombstoned skills with a formal Changeset. The following skills were deprecated and consolidated during the initial Mixture of Experts audit to reduce intent overlap and enforce Skill Cohesion (ADR 0016):
  - `create-skill` merged into `skill-authoring-lifecycle`.
  - `skill-spec-review` merged into `skill-authoring-lifecycle`.
  - `concept-doc-store` merged into `north-star-governance`.
  - `harness-engineering-culture` merged into `mcp-harness-repo-maintainer`.

## 0.3.4

### Patch Changes

- b1f4305: ci: configure changesets to tag private packages to trigger release/binary pipelines

## 0.3.3

### Patch Changes

- 2a97478: Fix Publish Binaries workflow tag trigger to match Changeset package-scoped format.

## 0.3.2

### Patch Changes

- 3b07e1a: Enhance root `install.sh` installer with local compilation fallback, version resolution fallback, rate-limit resilience, and PATH duplication safeguarding. Hook automatic version syncing into Changesets versioning. Update `release-changelog-harness` skill documentation to align with ADR 0014 and generalize these binary release contract design patterns.
- 8cd626d: Migrate version synchronization script from Node.js to Dart, aligning with repository preferred tooling and ADR 0007. Update binary release contract documentation with polyglot tooling guidelines.

## 0.3.1

### Patch Changes

- 7a82826: docs: add automated docs validation tests and improve documentation readability

  - Add a Dart-based test suite `docs_test.dart` to validate `docs.json` configuration integrity, verify sidebar pages, and automatically find broken internal markdown links.
  - Add ADR 0014 to the `docs.json` sidebar configuration.
  - Correct outdated references to removed Node.js validation scripts in `docs/STANDARDS.mdx` and update the binary release Q&A in `docs/DESIGN_FAQ.mdx`.
  - Clean up duplicate installation instructions and update the repository layout diagram in `README.md`.
  - Expand the visual branding guide in `docs/brand.mdx` with copy-pasteable repository status badges and a guide on custom badge creation (capsules and Shields.io base64 dynamic badges).

- f85cfa7: docs: fix docs.page broken links and enforce link validation constraints

  - Strip `.md` and `.mdx` extensions from all relative and root-relative links under `docs/` to ensure proper routing on `docs.page`.
  - Update traversals escaping the `docs/` directory to absolute GitHub URLs.
  - Update `docs_test.dart` to enforce these link structure rules on all markdown files in `docs/`.

## 0.3.0

### Minor Changes

- c9b1b48: feat: add repo-local skill registration commands and validation

  - Implement `steward install` supporting local project installation, git cloning, and target-specific profile translation (scrubbing/relocating agent-specific metadata keys like `paths` for Cursor).
  - Implement `steward update` to compare and update local skills based on locked SHAs in `skills.json` using fast `git ls-remote` checks.
  - Extend `steward validate` with a `--local` flag to validate `.agents/skills/` against the `skills.json` configuration file.
  - Update `docs/STANDARDS.mdx` with recommendations for nested namespaces (e.g. `metadata.cursor.paths`) and the recommended local layout.

- cc46d89: feat: distribute steward CLI as precompiled native binary with curl-friendly install.sh

  - Update `release-changelog-harness` skill to document zero-dependency AOT compiling, path override resolution, and install.sh mechanics.
  - Add ADR 0014 documenting the architectural decision to distribute the steward CLI.
  - Create `scripts/build_release_artifacts.sh` to compile native steward binaries for darwin-arm64 and linux-x64.
  - Create `install.sh` at repository root for downloading, verifying checksums, and installing the binary.
  - Create GitHub Actions workflow `.github/workflows/publish-binaries.yml` to attach binary release assets on tag pushes.
  - Document binary installation and validation options in README and DX_FAQ.

### Patch Changes

- b168e94: docs: surface ethical-stewardship skill, add skills catalog, fix nav, remove orphaned files

  - Add `ethical-stewardship` to AGENTS.md skill table and Non-negotiables (was invisible to agents)
  - Reference `ethical-stewardship` from NORTH_STAR.mdx Boundaries section and References
  - Create `docs/skills-catalog.mdx` — browsable catalog linking each skill on GitHub (no body duplication)
  - Add Skills Catalog to docs.page sidebar (Start Here group)
  - Expand Contributing sidebar with CONTRIBUTING.md and STANDARDS entries
  - Rename "Repo Root (GitHub)" sidebar group to clarify agent-workspace intent
  - Fix STANDARDS.mdx sidebar entry to use internal docs.page path `/STANDARDS`
  - Merge `docs/LOCAL_CLONES.md` into DX_FAQ.md Repo setup section; delete orphaned file
  - Remove `docs/exec-plans/README.md` (doctrine lives in executable-plans.mdx); self-reference added there
  - Update docs_map.mdx to list Skills Catalog and STANDARDS as first-class published pages
  - Convert all documentation files under `docs/` from `.md` to `.mdx` format and update internal/external links for consistency

- f77755d: docs: move DESIGN_FAQ, NORTH_STAR pointer, and DX_FAQ into docs/ folder and convert to MDX

  - Move `DESIGN_FAQ.md` to `docs/DESIGN_FAQ.mdx`
  - Move `DX_FAQ.md` to `docs/DX_FAQ.mdx`
  - Remove root pointer `NORTH_STAR.md` (canonical version is `docs/NORTH_STAR.mdx`)
  - Update `docs.json` sidebar configuration to route them natively
  - Update all reference links and paths across `AGENTS.md`, `README.md`, `CONTRIBUTING.md`, `docs/**/*.mdx`, and all custom skills in the repository

## 0.2.2

### Patch Changes

- cb0ea1b: Add skills.sh badge to README and update skills/documentation to reference skills.sh repository page customization.
- 786f50f: feat(steward_cli): enforce `license` frontmatter field via validator

  Adds `validateLicense` to `skill_rules.dart` — a warning (not an error) when a
  skill's `SKILL.md` frontmatter is missing the `license` key, or uses an identifier
  not found in the recognized SPDX set.

  This operationalizes the **Artisan Credit & Craftsmanship** principle from
  `ethical-stewardship` and the citation/provenance requirements from
  `skill-source-citations` in the automated validation pipeline.

  ### Changes

  - `packages/steward_cli/lib/src/validation/skill_rules.dart`

    - Added `_knownSpdxIds` constant with common SPDX identifiers.
    - Added `validateLicense(String? license) → List<String>` (warnings only).
    - Called from `validateSkillStructure` after body-length checks, before `sources.md` check.

  - `evals/fixtures/validate/missing-license/` — new fixture isolating the license warning.
  - `evals/fixtures/validate/*/SKILL.md` — added `license: MIT` to fixtures that were missing it (keeps per-fixture test expectations stable and focused).
  - `packages/steward_cli/test/validation_test.dart` — adds `missing-license` expectation; adds fixture to aggregate `okOnes` set.

- 68261bc: Add official "maintained with Skill Steward" badges (light, dark, solid, and shields.io). Create the new repo-brand-identity and ethical-stewardship skills to govern repository branding, custom badges, and core moral stewardship principles. Update and bump versions of north-star-governance, mcp-harness-repo-maintainer, and mcp-harness-repo-maintainer to integrate the new skills into their routing tables and build workflows.

## 0.2.1

### Patch Changes

- bf693c0: Fix docs.page configuration (favicon and social preview paths), correct broken relative links across documentation and skill files.
  Chore - dart SDK upgrade to 3.11.0 + dart tool cleanup.
- bdb84a5: Generalize the `mcp-harness-repo-maintainer` skill and all other skills, documentation, and Architectural Decision Records (ADRs) to remove specific framework and repository references (e.g., `mcp_flutter`, `IntentCall`, `flutter_harness`), replacing them with abstract framework-agnostic descriptors.

## 0.2.0

### Minor Changes

- 8aa2267: Add ADR 0011 tiered skill evals, eval-skill.mjs CI, Chrome eval reference, and Tier-1 eval cases.

### Patch Changes

- c05d648: Add `release.yml` GitHub Actions workflow: uses `changesets/action` with `commitMode: github-api` to create a "Version Packages" PR when changesets accumulate on main, then tags and creates a GitHub Release automatically when that PR is merged. Adds `release:tag` script (`changeset tag && git push --tags`). See [ADR 0013](docs/decisions/0013-automated-release-via-changesets-action.md).
- 0262f11: Add Changesets release harness: ADR 0009, DX_FAQ release desk, and PR CI gate for structured changelog notes.
- a45b2ef: Add decision checkpoints to adr-records; wire north-star-governance and mcp-harness-repo-maintainer for design forks before implementation.
- c13457b: Document binary release contract (product patterns); ADR 0010 defers binaries for Skill Steward.
- b8a0db1: Adopt visual brand identity system: hero cover image in README + `docs.json` (`socialPreview`, theme.primary, favicon reference), new `docs/brand.md` (palette, marks, prompts) as living reference, [ADR 0012](docs/decisions/0012-adopt-visual-brand-identity-system.md) recording decisions + hero prompts. Small sidebar + docs_map + DESIGN_FAQ + CONTRIBUTING.md updates. Brand expresses long-term stewardship, ethics, buildership, and restraint.
- 652b7eb: Fix CI pnpm setup: use packageManager field only (remove duplicate version in workflows).
- 8658cb8: Document CLAUDE.md as symlink to AGENTS.md; add .gitattributes for symlink checkout.
- 8db4eb5: Document how consumers update installed skills via npx skills update and re-add.
- efe245c: Align harness skill docs with product naming.
- 6bf111e: Add `preferred-tooling.md` reference inside `mcp-harness-repo-maintainer` (Dart preferred for harness CLIs, Justfile as task runner default, guidance reusable by other ~/mcp repos). Link from SKILL.md and steward-composition.md. Post-hardcut cleanup after removing legacy validate-skills.mjs.
- 8bee754: Remove docs/GITHUB_PROFILE.md; public bio pointer lives in ADR 0008 only.
- e2b1d77: Add xsoulspace_lints analysis for steward_cli (CI, pnpm steward:analyze).
- ab28b2a: steward validate runs pnpm validate and eval sequentially.

Release notes are generated by [dart_changesets](https://github.com/Arenukvern/dart_changesets) for the `steward_cli` package; `dart run dart_changesets@^1.0.4 version` applies the pending release intents locally.

