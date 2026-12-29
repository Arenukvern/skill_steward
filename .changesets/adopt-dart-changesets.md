---
'steward_cli': patch
---

Move the release train to `dart_changesets` for `steward_cli`: intent files live in `.changesets/*.md`, `changesets.yaml` syncs `steward_version.dart`, `server.json`, plugin manifests and marketplace entries through `version_files`, and the final `vX.Y.Z` tag plus GitHub Release stays the binary distribution contract via `product_tag`. The release workflow assembles version PRs and dispatches a per-tag `Publish` workflow that builds binaries, uploads checksums, verifies the release and queues MCP Registry publish. Removes the Node `@changesets/cli` train, `sync_versions.dart`, and the root pnpm command facades; root `package.json` and its lockfile remain only for `@docs.page/cli` docs checks.
