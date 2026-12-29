# Pending release intents

One markdown file per release intent, consumed by the dart_changesets
assembler when the version PR is built:

```markdown
---
'steward_cli': patch
---

What changed, as changelog prose.
```

Create one with `pnpm changesets:add` (wraps
`dart run dart_changesets@^1.0.4 add`) or write the file by hand. Consumed
files are deleted when the version PR is applied.

See [DX_FAQ.mdx](../docs/DX_FAQ.mdx) (Release desk) and
[ADR 0029](../docs/decisions/0029-adopt-dart-changesets-for-steward-cli.mdx).
