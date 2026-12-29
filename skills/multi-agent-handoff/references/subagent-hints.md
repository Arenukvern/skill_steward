# Subagent hints (Codex / Cursor / Zed)

Read on demand; client-specific detail is not part of the always-loaded
baton procedure.

- Use read-only agents for exploration and review; pass the handoff block verbatim in the subagent prompt.
- Prefer `disable-model-invocation: true` on skills that must run only when invoked.
- For parallel work, keep agent scopes non-overlapping and declare write ownership before implementation.
- Useful reviewer roles: `Repo Truth Verifier`, `Boundary Leak Reviewer`, `Evidence Ladder Reviewer`, `Doc Collapse Reviewer`, `Harness QA Reviewer`, `Stale External Assumption Reviewer`.
- Codex custom agents live in `.codex/agents/*.toml` or `~/.codex/agents/*.toml`; define `name`, `description` and `developer_instructions`, and spawn subagents only when the user explicitly asks for delegation.
- Cursor custom subagents live in `.cursor/agents/*.md` or `~/.cursor/agents/*.md`; each run has isolated context, and background/parallel execution is useful for independent slices.
- Zed parallel work uses separate agent threads or worktrees; use skills for repeatable single-context procedures and threads for independent concurrent work.
