# Security & Privacy (Planning)

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

## Purpose

Document threat assumptions, privacy principles, consent, and the public/private data boundary so later implementation and launch policy pages stay aligned—and so audits can score readiness before code starts.

## Documents expected in future phases

| Document | Intent |
|---|---|
| Threat model (lightweight) | Assets, actors, mitigations |
| Privacy rules | Minimization, purpose limitation |
| Public / private boundary | What never appears publicly |
| Consent model | Linked to forms and ADR-014 |
| Security rules for admin | Auth, export, least privilege |
| Incident / breach response outline | Process notes |

## Current status (Phase -1 / scaffolding)

README scaffolding. Privacy and security rules are required gate artifacts; formal docs and `SECURITY_PRIVACY_AUDIT.md` come in later phases.

## Prohibition on application implementation

Security planning does not authorize auth providers, secrets stores for an app, or production hardening of unimplemented software.

## Documentation gate relationship

Privacy and security rules are explicitly required before coding begins. Gate state:

- **DOCUMENTATION GATE: CLOSED**
- **APPLICATION IMPLEMENTATION: NOT AUTHORIZED**
