# Sources — release-changelog-harness

| Topic | URL | Used for |
|-------|-----|----------|
| Changesets | https://github.com/changesets/changesets | JS monorepo default generator |
| Changesets docs | https://github.com/changesets/changesets/blob/main/docs/intro-to-using-changesets.md | Contributor workflow |
| dart_changesets | https://github.com/Arenukvern/dart_changesets | Dart/Flutter Changesets-style release engine |
| release-please | https://github.com/googleapis/release-please | Conventional-commit release PRs |
| dart_changesets | https://github.com/Arenukvern/dart_changesets | Dart-native changesets engine: intent files, version PR, per-tag OIDC publish trains, dependency wait |
| dart.dev automated publishing | https://dart.dev/tools/pub/automated-publishing | pub.dev tag-pattern OIDC authorization rules |
| Melos versioning | https://melos.invertase.dev/commands/version | Dart workspace task-running (not versioning/publish) |
| release-plz | https://github.com/MarcoIeni/release-plz | Rust workspace releases |
| Keep a Changelog | https://keepachangelog.com/ | CHANGELOG shape |
| Semantic Versioning | https://semver.org/ | Version semantics |
| Harness engineering | https://openai.com/index/harness-engineering/ | Mechanical release gates |
| FAQ-driven docs | https://dev.to/arenukvern/faq-driven-development-or-new-old-way-to-write-docs-rules-prompts-25jl | DX_FAQ for commands |
| Reference install.sh | https://github.com/arenukvern/skill_steward/blob/main/skills/release-changelog-harness/references/binary-release-contract.md | Binary install patterns |
| Reference release workflow | https://github.com/arenukvern/skill_steward/blob/main/skills/release-changelog-harness/references/binary-release-contract.md | Single-owner and tag-handoff artifact patterns |
| Distribution boundaries | https://docs.page/arenukvern/skill_steward/core/distribution-boundaries | Canonical for `references/distribution-boundaries.md` |
| Portable invocation | https://docs.page/arenukvern/skill_steward/core/portable-steward-invocation | Copyable commands for installed skills |

## Changelog

- 2026-12-29: v1.5 — `dart_changesets` intent/config/`version_files`/`product_tag` guidance and explicit dispatch pattern
- 2026-06-15: v1.2 — release trust postflight and single-owner workflow guidance for `GITHUB_TOKEN` tag flows
- 2026-05-29: v1.1 — binary release contract + distribution router ([ADR 0010](https://docs.page/arenukvern/skill_steward/decisions/0010-binary-releases-for-product-harness-not-meta-steward))
- 2026-05-29: initial skill — release legibility contract + ecosystem router + MoE critique
