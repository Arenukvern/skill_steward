# Minimal Changesets shape (on demand)

Contributor adds a fixed-shape intent file. The frontmatter **must name the
workspace package** — `node -p "require('./package.json').name"` in this repo —
not a skill name, a plugin name or a generic `package-name`. A wrong name makes
`pnpm exec changeset status` fail with "which is not in the workspace", and
`scripts/changeset-check.sh` rejects the PR.

```markdown
---
"skill-steward": patch
---

Short imperative summary agents can quote in release notes.
```

Private packages: Changesets ignores `"private": true` by default. To version a
private root package, set in `.changeset/config.json`:

```json
  "privatePackages": {
    "version": true,
    "tag": false
  }
```

`tag: false` when a custom release script owns the public `vX.Y.Z` tag;
`tag: true` only when Changesets creates package-scoped tags.

Maintainer flow:

```bash
pnpm changeset
pnpm changeset version
pnpm install            # if the lockfile must update
git commit -am "chore: version packages"
```

Publish is project-specific (`changeset publish`, GitHub Action or npm
provenance) — document exact commands in DX_FAQ, not here. Automated train:

```text
merge feature PR with changeset
→ CI opens/updates Version PR
→ merge Version PR
→ same Release workflow creates vX.Y.Z, builds assets, creates/updates
  GitHub Release, verifies latest release state
```

If the tag is pushed with `GITHUB_TOKEN`, do not depend on a separate
`on: push: tags` workflow to build assets; GitHub suppresses recursive workflow
triggers for that token. Compression and deletion that change no decision still
get one changeset line with before/after numbers
([work discipline](work-discipline.md) §5).
