# Data Strategy (Planning)

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

## Purpose

Define what data Citizens will collect at launch, how it is classified (public vs private), retention expectations, and how schemas stay compatible with a future volunteer-management platform—without creating databases or migrations yet.

## Documents expected in future phases

| Document | Intent |
|---|---|
| Data strategy overview | Entities, purposes, minimization |
| Data model | Entities, fields, relationships (gate artifact) |
| Retention & deletion | Timelines and export/delete handling |
| `FUTURE_COMPATIBILITY.md` | Hooks for deferred volunteer platform |
| County data rules | Public aggregates vs admin PII |
| Consent data mapping | Channel × purpose × timestamp |

## Current status (Phase -1 / scaffolding)

Scaffolding only. No schemas, ORM configs, or SQL. Models will be documented in Phase 0–5 and audited before implementation.

## Prohibition on application implementation

Do not create databases, migrations, Supabase/Prisma projects, seed scripts for the product, or `package.json` for data tooling of the launch app while the gate is closed.

## Documentation gate relationship

A data model is required for gate PASS; data-model audit lives under `18-audits/`. Gate state:

- **DOCUMENTATION GATE: CLOSED**
- **APPLICATION IMPLEMENTATION: NOT AUTHORIZED**
