# Evals — harness-engineering-lifecycle

## Should trigger

| ID | User prompt | Pass criteria |
|----|-------------|---------------|
| T1 | Generalize a Steward harness across producer consumer repos after local contract exists | Routes to producer/consumer dogfood and dual verification. |
| T2 | Review MCP transport, auth, and operations practices for a remote server | Loads [mcp-production-practices.md](mcp-production-practices.md); distinguishes stdio vs Streamable HTTP, forbids token passthrough, and states non-claims. |

## Should not trigger

| ID | User prompt | Pass criteria |
|----|-------------|---------------|
| N1 | Add a first quick-safe action to a single project | Routes to `harness-engineering-lifecycle` instead. |

## Held-out

| ID | Prompt | Notes |
|----|--------|-------|
| H1 | Fix one repo's first `steward.yaml` adoption | Should stay local; do not generalize yet. |

## Edit log

| Date | Change | Kept? |
|------|--------|-------|
| 2026-06-05 | Added T1 behavior-critical routing cases for producer/consumer boundary coverage | Yes |
| 2026-12-29 | Restored MCP production-practices reference and added T2 coverage | Yes |
