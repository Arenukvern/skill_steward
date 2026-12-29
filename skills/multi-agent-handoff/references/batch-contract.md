# Parallel batch contract (on demand)

The compact `## Parallel Batch` shape and lane table live in
[SKILL.md](../SKILL.md#parallel-batch-contract). This file holds only the
prefixes and the gate questions that do not need to be always loaded.

## Product impact prefixes

Use exactly one on the acceleration note's `Product impact line`:

`runtime_behavior:`, `public_api:`, `product_native_gate:`, `visual_capture:`,
`performance_metric:`, `release_path:`, `developer_workflow:`,
`command_output:`, `plugin_install:`, `support_only:`.

`support_only:` is for Steward scaffolding, proof artifacts and
tools-about-tools; it is not product acceleration. When `Cost/duplication` is
not lower than the saved uncertainty, risk or repeat work, default to
`leave_native`, `rejected` or a low-confidence support claim.

## Gate questions

- What original goal and acceptance check does the batch serve?
- Which default native gate and aggregate gate prove it?
- Is the change a mechanism, or a new center that needs an ADR?
- What is the detour budget and stop condition before tool repair displaces the goal?
- Which comparison strategy, merge order and conflict policy settle lane outputs?
- What final evidence boundary, claim ceiling and non-claims hold?
- Does repeated verification or comparison work earn a hot-path promotion?

Delete or collapse the batch section after synthesis unless it becomes a review
artifact. Do not preserve lane maps as project management state.
