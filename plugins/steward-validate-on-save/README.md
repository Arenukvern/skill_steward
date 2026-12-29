# steward-validate-on-save

First Skill Steward **plugin** ([ADR 0004](../../docs/decisions/0004-plugin-packaging-and-install-path.mdx)): mechanical gate after skill edits.

`plugin.yaml` is a Steward v1 plugin manifest. It references canonical skills in `skills/`; it does not copy `SKILL.md` files into this plugin.

## Why this plugin first?

| Factor | Assessment |
|--------|------------|
| **Scope** | Meta-only; only runs in Skill Steward repos |
| **Harness fit** | OpenAI harness pattern: enforce invariants mechanically |
| **Pain addressed** | Merged broken `SKILL.md` frontmatter without running validate |
| **Dependencies** | Node (hook JSON parsing) + Dart SDK with `packages/steward_cli` in the checkout |
| **Cursor gap** | `npx skills` does **not** install hooks — plugin documents merge |
| **Risk** | Low — read-only validation; fails PR if invalid |
| **Alternatives** | CI only (already exists) — hook gives **immediate** agent/human feedback |

**Not chosen first:** MCP meta server (heavier), FAQ auto-edit (noisy), global shell gate (too broad).

## Install (Cursor, project)

1. Install skills (if not already):

   ```bash
   npx skills add arenukvern/skill_steward -y
   ```

2. Merge hook into `.cursor/hooks.json`:

   ```json
   {
     "version": 1,
     "hooks": {
       "afterFileEdit": [
         {
           "command": "plugins/steward-validate-on-save/hooks/validate-on-skill-edit.sh"
         }
       ]
     }
   }
   ```

   Or copy from [hooks.json.snippet](hooks.json.snippet). Adjust path if you symlink this plugin elsewhere.

3. Ensure scripts are executable:

   ```bash
   chmod +x plugins/steward-validate-on-save/hooks/validate-on-skill-edit.sh
   ```

4. Verify the manifest and skills from the repo root:

   ```bash
   dart run packages/steward_cli/bin/steward.dart validate
   ```

## Behavior

On `afterFileEdit`, if the file path matches `skills/**/SKILL.md`:

- Warns if `skills/{name}/references/sources.md` is missing (citation discipline)
- Then runs `cd packages/steward_cli && dart run :steward validate` when Dart SDK and `packages/steward_cli/pubspec.yaml` are present

Non-skill edits are ignored.

Absolute and repo-relative skill paths are accepted. The validator's
diagnostics and exit status are preserved; validation requires Dart SDK and
`packages/steward_cli`. Run the isolated regression with
`bash plugins/steward-validate-on-save/tests/validate-on-skill-edit.sh`.

## Uninstall

Remove the `afterFileEdit` entry from `.cursor/hooks.json`.
