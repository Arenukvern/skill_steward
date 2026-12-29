# Ethics as applicable science

Restored from the former `ethical-stewardship` reference. Ethics is a living framework of constraints and stewardship to be elicited, translated, enforced, and refined per project — not a copied rulebook. Pair with [charter-and-ethics.md](charter-and-ethics.md) for the baseline principles.

## 1. Four-phase loop

```text
1. Elicit & Define -> 2. Translate to Science -> 3. Enforce as Practice -> 4. Audit & Refine
```

## 2. Elicit & define

Ethical priorities differ by context (medical diagnostics, local offline game, developer tool). Analyze the repository, then run a collaborative alignment loop.

### Elicitation prompts (agent to human)

- "Looking at the design FAQ and the North Star, what is the single most critical promise we make to our end users? How does that translate to code requirements?"
- "Where do we experience the most developer friction or technical debt? What implicit value are we violating that causes this friction?"
- "What form of AI collaboration makes us feel most in control of our craft, and where do we feel AI takes away our agency?"

### Analyze implicit values

Inspect existing patterns for undocumented ethical choices:

- **Dependency taste:** tiny, zero-dependency footprint (simplicity/longevity) or rapid library inclusion (speed/prototyping)?
- **Code ownership:** collaborative peer review (team cohesion/artisan credit) or siloed rapid pushes?
- **Privacy stance:** purely local configuration or telemetry/cloud integration?

## 3. Translate to science (virtue → proxy → limit)

Do not copy rules from other projects. Map each value to a quantifiable system property:

1. **Virtue** — core value (e.g. self-reliance, inclusivity, longevity).
2. **System proxy** — the codebase surface that directly impacts it (build time, network access, telemetry, file structure).
3. **Limit** — the boundary that signals a violation (e.g. "no remote requests during compilation", "telemetry opt-in by default").

### Example translations

| Context | Virtue | Architectural proxy | Constraint |
|---------|--------|---------------------|------------|
| Offline-first app | User privacy | Network I/O | No network requests in core business modules; telemetry in a strictly decoupled, visible interface package. |
| High-performance developer tool | Simplicity and speed | Dependency graph | Pin all dependency versions; require an ADR checkpoint before adding any external package. |

## 4. Enforce as practice

Make chosen constraints mechanically enforced in the developer and agent environment:

- **Remediable gates:** validation commands, linters, or check scripts that teach *why* the boundary matters and *how* to resolve a violation.
- **Sandbox configuration:** set workspace permissions (read/write files, network access) to match the constraint so the workspace itself is a mechanical gate.
- **Traceability mapping:** link architectural constraints directly to their originating ADR or visual spec (e.g. `brand.mdx`, `references/sources.md`).

## 5. Audit and refine (handle drift)

- **Monitor drift:** notice when manual changes or agent suggestions consistently bypass a documented constraint.
- **Trigger refinement checkpoints:** frequent bypass is not developer failure; it is signal to refine the constraint.
- **Document and extract:** discuss the boundary shift, log it in a new ADR, update the North Star, and adjust validation gates to match.

## Anti-patterns

| Anti-pattern | Correction |
|--------------|------------|
| Copy-pasting another project's ethical checklist | Elicit the host project's own promises and proxies |
| Virtue with no proxy or limit | Name the surface and the boundary that signals violation |
| Gate that only says "invalid" | Explain the violation and remediation |
| Rule repeatedly bypassed with blame and no review | Treat as drift; refine via ADR and gate update |
| Ethics doc that no check or decision references | Map constraints to ADRs, specs, and checks |
