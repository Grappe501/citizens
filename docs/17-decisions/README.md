# Architecture Decision Records

**Project:** Citizens / Citizens United Arkansas Initiative
**Folder:** `docs/17-decisions/`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

## Purpose

This folder holds Architecture Decision Records (ADRs) for Citizens. ADRs capture significant choices—workspace rules, deployment model, stack, data, auth, forms, privacy, and related planning—so later phases inherit a clear, auditable decision trail.

ADRs do **not** authorize application implementation. They record decisions (or proposals) while the documentation gate remains closed. Accepted ADRs may constrain future design work; they do not open Phase 7+ product coding.

## Status vocabulary

| Status | Meaning |
|---|---|
| **Proposed** | Drafted for review; not yet binding. |
| **Under Review** | Actively being evaluated by Ernie / Burt / Steve. |
| **Accepted** | Binding for subsequent work unless superseded. |
| **Superseded** | Replaced by a later ADR; retained for history. |
| **Rejected** | Considered and declined; retained for history. |
| **Deferred** | Intentionally postponed; not in launch-critical path. |

## Index and template

- Full catalog: [`ADR_INDEX.md`](./ADR_INDEX.md)
- New ADR form: [`ADR_TEMPLATE.md`](./ADR_TEMPLATE.md)

## Gate relationship

```text
DOCUMENTATION GATE: CLOSED
```

Decision records may be created and updated during Phase -1 and later documentation phases. Acceptance of an ADR does not pass the documentation gate and does not authorize frameworks, databases, forms implementation, or live product deploy.
