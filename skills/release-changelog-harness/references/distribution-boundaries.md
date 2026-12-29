# Distribution boundaries (portable digest)

**Canonical:** https://docs.page/arenukvern/skill_steward/core/distribution-boundaries
**Status:** concept digest for installed skills · full essay stays on docs.page

Separate **mission** from **delivery surface**: broaden who can use the
stewardship work while keeping the shipped artifacts small, structural and
reusable.

| Layer | Purpose | Boundary |
| --- | --- | --- |
| Engineering Stewardship | Structural governance and quality for repos | Applies to apps, libraries, tools, plugins, harnesses and meta repos |
| Agent Skills | Portable agent procedures | Does not contain full domain/runtime knowledge |
| Public skill install/discovery | Install and discovery | Does not validate repo-local contracts |
| Repo-local skill registration | Deterministic, pinned local install | Does not replace public package managers |
| Contract proof commands | Machine-readable proof | Does not bless raw shell automation without review |
| CLI install / setup action / tool manager / package activation | Portable invocation paths | Does not justify publishing absolute maintainer paths or adopter-local runner scripts as reusable commands |
| Product harnesses | Runtime/framework visibility and actuation | Owned by product/harness repos |

Invocation detail: https://docs.page/arenukvern/skill_steward/core/portable-steward-invocation

**Adoption check:** use this concept when a change blurs delivery surfaces.
Minimum artifact: name the layer that owns the behavior and the layer that only
points to it. Do not use it to justify adding product/domain runtime logic to
the stewardship layer.
