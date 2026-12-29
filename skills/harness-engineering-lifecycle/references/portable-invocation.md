# Portable invocation (portable digest)

**Canonical:** https://docs.page/arenukvern/skill_steward/core/portable-steward-invocation
**Status:** concept digest for installed skills · full essay stays on docs.page

Commands must be copyable by a fresh agent on another machine. Evidence may
record local provenance, but **reusable guidance puts the portable command
first**. Do not ask every adopter repo to vendor a `tool/steward/run.sh` shim:
that is a proof bridge, not a product surface.

## Setup channels

1. **Released binary install** — `install.sh` downloads the release artifact, verifies checksums, installs the CLI, prints PATH setup.
2. **CI setup action** — a pinned composite action, then the plain command.
3. **Declarative tool manager** — aqua/mise pin the CLI in a project tool manifest instead of committing shell glue.
4. **Package-manager channel** — Homebrew tap / pub activation when that audience is real.
5. **Maintainer source path** — `dart run :steward` or `dart pub global activate --source path`, local development only.

Repo-local wrappers are temporary prerelease adapters: label them local
provenance, call the central CLI unchanged, and never put them in first-adoption
instructions.

## Invocation hierarchy (use the first match)

| Actor | Preferred surface |
| --- | --- |
| Skill consumer | `npx skills add <owner>/<repo>` |
| Repo adopter or CI runner | released installer, then `steward <command>`; pin `vX.Y.Z` for reproducibility |
| GitHub Actions runner | pinned setup action, then `steward <command>` |
| Maintainer from a clone | `dart run :steward <command>` or `dart pub global activate --source path` |
| Historical provenance only | raw `dart --packages=... bin/steward.dart` — record, never teach as adoption |

## Evidence and trust

Split evidence that includes a local-only invocation into: **portable command**,
**local provenance** (machine-specific paths summarized or redacted), and
**non-claim** (whether the result depends on a local checkout, stale binary,
dirty state or sibling layout). Never teach absolute local paths or per-repo
wrapper scripts as reusable commands. Installing skills changes agent-readable
instructions; local path/`file://` sources are maintainer-only. Release
checksums verify the binary, not third-party skill sources.

**Adoption check:** before publishing adopter proof, H2/H4 evidence or harness
instructions, show a command block that runs the plain CLI from a released
install, with no custom runner in the adopter repo.
