# Minimal Changesets shape (on demand)

Contributor adds a fixed-shape intent file. The frontmatter **must name the
workspace package** — for `dart_changesets`, the pubspec package name (e.g.
`steward_cli`); for Node workspaces, `node -p
"require('./package.json').name"` — not a skill name, a plugin name, or a
generic `package-name`. A wrong name makes the status command fail and
`scripts/changeset-check.sh` rejects the PR.

Two directory conventions — use the one your generator owns:

| Generator | Config | Intent dir | Status command |
| --- | --- | --- | --- |
| Node `@changesets/cli` | `.changeset/config.json` | `.changeset/*.md` | `pnpm exec changeset status` |
| Dart `dart_changesets` | `changesets.yaml` | `.changesets/*.md` | `dart run dart_changesets status` |

```markdown
---
'steward_cli': patch
---

Short imperative summary agents can quote in release notes.
```

Private packages: Node Changesets ignores `"private": true` by default. To
version a private root package, set in `.changeset/config.json`:

```json
  "privatePackages": {
    "version": true,
    "tag": false
  }
```

`tag: false` when a custom release script owns the public `vX.Y.Z` tag;
`tag: true` only when Changesets creates package-scoped tags.

`dart_changesets` treats pubspec `publish_to: none` as private and never
releases it — leave it unset for a package that must version even when it
ships binaries only (no pub.dev publish leg). Config highlights
(`changesets.yaml`):

```yaml
packages_dir: packages
tag_format: 'steward_cli-v{version}'
product_tag:
  package: steward_cli
  format: 'v{version}'
version_files:
  steward_cli:
    - path: packages/steward_cli/lib/src/steward_version.dart
      pattern: "const stewardPackageVersion = '{version}';"
```

`version_files` patterns are repo-root-relative, must contain `{version}`,
and must match exactly once at the current pubspec version; drift fails the
version PR loudly. `product_tag` creates the public `vX.Y.Z` tag and GitHub
Release on merge while per-package tags drive publish jobs.

Maintainer flow (Dart):

```bash
dart run dart_changesets@^1.0.4 add
dart run dart_changesets@^1.0.4 status
dart run dart_changesets@^1.0.4 version
git commit -am "chore: version packages"
```

Automated train:

```text
merge feature PR with .changesets/*.md
→ CI opens/updates Version PR (changesets/version-packages)
→ merge Version PR
→ dart_changesets pushes the package tag + product tag vX.Y.Z, creates the
  GitHub Release, and dispatches the per-tag publish workflow
→ publish workflow builds assets, uploads checksums, verifies latest release
```

If the action pushes tags with `GITHUB_TOKEN`, GitHub suppresses tag-push
workflow triggers; dispatch the per-tag publish workflow explicitly with
`gh workflow run` (requires `actions: write`) or use a PAT. Compression and
deletion that change no decision still get one changeset line with
before/after numbers ([work discipline](work-discipline.md) §5).
