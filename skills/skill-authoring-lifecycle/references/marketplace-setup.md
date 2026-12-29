# Plugin and marketplace setup

Compact reference restored from the retired standalone `plugin-marketplace-setup` skill. Ship **skills** (portable instructions), **plugins** (runtime wiring), and **marketplaces** (catalogs) without mixing them up. Verify host-specific details against current vendor docs before publishing.

## Three layers (normative)

| Layer | What it is | Install unit | Skill Steward home |
|-------|------------|--------------|--------------------|
| **Skill** | `SKILL.md` per [agentskills.io](https://agentskills.io/) | `npx skills add owner/repo --skill name` | `skills/{name}/` |
| **Plugin** | Open Plugin or vendor manifest + hooks/MCP/rules/commands | Per-agent (see matrix) | `plugins/{id}/` ([ADR 0004](https://docs.page/arenukvern/skill_steward/decisions/0004-plugin-packaging-and-install-path)) |
| **Marketplace** | Catalog of plugins/skills | Add marketplace, then install plugin | Product repos; Skill Steward uses public Git + skills.sh |

**Rule:** instructions only → **skill**. Event hooks or multi-file wiring → **plugin** (references skills by id; do not fork `SKILL.md`). A declarative manifest, referenced skill IDs, hook snippets, and validated wiring are **not** proof of host marketplace submission and must not silently mutate editor configuration.

## Public vs private (decision)

| Goal | Recommended channel | Notes |
|------|---------------------|-------|
| Public discovery | GitHub public repo + skills.sh | `npx skills add owner/repo`; index needs valid `skills/*/SKILL.md` |
| Team-only skills (any agent) | Private GitHub/GitLab repo | Same `npx skills add org/private-repo` if agents can clone; deploy keys / SSO |
| Cursor team plugins | Cursor team marketplace | Import repo with `.cursor-plugin/marketplace.json`; Teams/Enterprise |
| Claude Code team | Private git marketplace | `/plugin marketplace add`; token env for auto-update |
| Codex team | `$REPO_ROOT/.agents/plugins/marketplace.json` or `~/.agents/plugins/marketplace.json` | Repo/personal marketplace; install from app or CLI |
| Zed skills | `.agents/skills/` or `~/.agents/skills/` | Skills only; no remote skill registry |
| npm-private bundles | Claude marketplace `source.type: npm` | Uncommon for plain `SKILL.md` trees |

## Cross-agent install matrix

```bash
npx skills add owner/repo                    # all skills, project scope
npx skills add owner/repo --skill my-skill   # one skill
npx skills add owner/repo -a cursor -a claude-code -a codex -a zed -y
npx skills add owner/repo -g                 # global (~/.agents/skills/)
npx skills add owner/repo --copy             # copy instead of symlink
```

| Agent | `--agent` flag | Project skills path | Global skills path |
|-------|----------------|---------------------|--------------------|
| Cursor | `cursor` | `.agents/skills/` (also `.cursor/skills/`) | `~/.cursor/skills/` |
| Claude Code | `claude-code` | `.claude/skills/` | `~/.claude/skills/` |
| Codex | `codex` | `.agents/skills/` | `~/.codex/skills/` |
| Zed | `zed` | `.agents/skills/` | `~/.agents/skills/` |
| Copilot, Windsurf, Cline, … | see `npx skills --help` | per CLI table | per CLI table |

**Hooks:** supported on Claude Code, Cline, Kiro; `npx skills` does not wire Cursor hooks. Cursor hooks need `.cursor/hooks.json`.

| Agent | Manifest dir | Marketplace file | Install (typical) |
|-------|--------------|------------------|-------------------|
| Cursor | `.cursor-plugin/plugin.json` | `.cursor-plugin/marketplace.json` | Marketplace UI, team import, or local init → `.cursor/plugins/local/` |
| Claude Code | `.claude-plugin/plugin.json` | `.claude-plugin/marketplace.json` | `/plugin marketplace add owner/repo`, then `/plugin install name@marketplace` |
| Codex | `.codex-plugin/plugin.json` | `.agents/plugins/marketplace.json` or `~/.agents/plugins/marketplace.json` | Plugin directory or `codex plugin add name@marketplace` |
| Open Plugin v1 | `.plugin/plugin.json` | host-specific | Portable baseline; add vendor manifests only for host overrides |
| Open skills only | N/A | N/A | `npx skills add` — no MCP/hooks |

## Manifest boundaries and host notes

- **Skill Steward repo:** canonical skills stay in `skills/`; `skills.sh.json` carries registry groupings plus `hidden` / `redirects` for retired or renamed slugs; repo-root plugin manifests reference skill ids rather than copying `SKILL.md`.
- **Codex:** keep only `plugin.json` in `.codex-plugin/`; put `skills/`, `.mcp.json`, `.app.json`, `hooks/`, and `assets/` at plugin root. Include `skills`, `mcpServers`, `apps`, or `hooks` in `plugin.json` only when the referenced companion files exist (Codex also checks default `hooks/hooks.json`). Marketplace entries include `policy.installation`, `policy.authentication`, and `category`; keep `source.path` relative to and inside the marketplace root. Installs land in `~/.codex/plugins/cache/$MARKETPLACE_NAME/$PLUGIN_NAME/$VERSION/`; local edits require reinstall/cache refresh.
- **Open Plugin portability:** use `.plugin/plugin.json` for a vendor-neutral baseline; add `.codex-plugin/`, `.cursor-plugin/`, or `.claude-plugin/` only for host-specific needs. Do not confuse Skill Steward `plugin.yaml` (local meta-plugin wiring) with a host marketplace manifest.
- **Scaffold layouts:**
  - **A. Skills-only** — `skills/{name}/SKILL.md`, `skills.sh.json` (optional groupings), `README.md`, `package.json`. Publish with `npx skills add org/my-skills`; no plugin manifest required.
  - **B. Multi-plugin marketplace** — marketplace catalogs (`.agents/plugins/marketplace.json`, optional `.claude-plugin/marketplace.json`, `.cursor-plugin/marketplace.json`) plus `plugins/{my-plugin}/` containing only the vendor manifests, skills, hooks, and `.mcp.json` the target hosts need.
  - **C. Meta-plugin** — `plugins/{id}/plugin.yaml`, README with explicit hook merge steps, `hooks.json.snippet`, `hooks/`. Canonical skills stay in `skills/`.
- **Private marketplace checklist:** team can clone (HTTPS token/SSH); no committed tokens (document `GITHUB_TOKEN` / `GITLAB_TOKEN` for private auto-update); one README install block per channel; bump plugin manifest `version` per release (skills track git SHA via `npx skills update`); CI validates skills and product contract tests; document project vs global install norm.

## Repo-local copy/init pattern

Use when a product repo must reproduce the same install shape across Codex, Cursor, Claude Code, and skills-only channels. The product repo owns the script and generated payloads; Skill Steward only teaches the pattern.

| Input to inspect | Purpose |
|------------------|---------|
| `skills/*/SKILL.md` | Canonical skill bodies copied into plugin payloads |
| `plugins/` or existing product plugin folder | Existing product-owned payload |
| `package.json`, `pubspec.yaml`, release config | Product id, version, repository, license |
| `.mcp.json`, `mcp.json`, `.app.json` | Optional runtime config referenced by manifests |
| `hooks/`, `.cursor/hooks.json`, commands/rules | Optional wiring skills alone cannot install |
| `assets/` | Icons, logos, screenshots, or store assets referenced by manifests |

Generated layout (keep only what target hosts need):

```text
repo/
├── .agents/plugins/marketplace.json        # Codex repo/team catalog
├── .claude-plugin/marketplace.json         # Claude marketplace catalog
├── .cursor-plugin/marketplace.json         # Cursor team catalog when needed
└── plugin/                                 # Product-owned plugin payload
    ├── .plugin/plugin.json                 # Optional Open Plugin baseline
    ├── .codex-plugin/plugin.json
    ├── .claude-plugin/plugin.json
    ├── .cursor-plugin/plugin.json
    ├── skills/{skill-id}/SKILL.md
    ├── hooks/
    ├── assets/
    └── mcp.json
```

A repo-local copy/init script should: accept `codex`, `cursor`, `claude-code`, `agents-skills`, or `all`; support project/user scope when the host has both; create directories before writes; copy skills recursively without dotfile surprises; overwrite only owned generated paths or require `--force`; print changed paths and skipped optional payloads; document rollback by deleting generated plugin/cache/catalog entries. Do not add fields or asset paths to a manifest unless the referenced file or directory exists in the payload. Skill Steward's own `tool/install_agent_bundle.dart` is one concrete Dart implementation of this pattern.

Validation by channel:

| Channel | Check |
|---------|-------|
| Skills-only | `npx skills add <owner>/<repo> --copy` installs expected skills |
| Cursor local | `.cursor/plugins/local/<id>/.cursor-plugin/plugin.json` exists and references existing files only |
| Claude marketplace | `.claude-plugin/marketplace.json` points to the plugin payload |
| Codex marketplace | `.agents/plugins/marketplace.json` has supported root shape and source path inside the catalog root or local generated payload |
| Cache refresh | Reinstall or delete generated cache entries before claiming new manifest behavior |
| Rollback | Delete generated plugin payload/cache/catalog entries and re-run native install |

## Non-claims and anti-patterns

- A repo-local copy/init script is not public marketplace approval.
- A host manifest is not proof that MCP, hooks, or app integration works at runtime.
- A skills-only install is not plugin wiring; a green static eval is not fresh-agent install proof.
- Do not duplicate `SKILL.md` inside every plugin directory; do not expect `npx skills` to wire Cursor hooks; do not call a local copy script "public marketplace readiness" without host install proof.
- Do not move product-specific installer code into `steward_cli` before repeated repo evidence proves a generic module is useful.
