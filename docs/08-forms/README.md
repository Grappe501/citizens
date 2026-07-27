# Forms & Consent (Planning)

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

## Purpose

Specify intake forms (pledge, volunteer, leadership, town-hall interest, legislative-action reporting) including fields, validation rules, and consent language for email/text/phone—before any form UI or backend exists.

## Documents expected in future phases

| Document | Intent |
|---|---|
| Form catalog | One spec per intake type |
| Field dictionaries | Names, types, required, PII flags |
| Consent language | Channel-specific, reviewable copy |
| Confirmation & follow-up | Email/SMS posture (planning; provider ADR later) |
| Duplicate / spam rules | Warnings without over-collection |
| Admin review mapping | Which form fields surface in admin |

## Current status (Phase -1 / scaffolding)

Directory and README only. Form definitions are Phase 0+ documents and a documentation-gate requirement.

## Prohibition on application implementation

No form libraries, API routes, webhooks, or third-party form embeds for the product until the gate opens.

## Documentation gate relationship

Form definitions and consent rules are required gate inputs; form-and-consent audit is mandatory. Until PASS:

- **DOCUMENTATION GATE: CLOSED**
- **APPLICATION IMPLEMENTATION: NOT AUTHORIZED**
