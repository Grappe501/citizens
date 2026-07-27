# Technical Architecture (Planning)

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

## Purpose

Plan the future stack, environments, error handling, and analytics approach through ADRs and architecture notes—without scaffolding the application repository structure for production code.

## Documents expected in future phases

| Document | Intent |
|---|---|
| Architecture overview | System context diagram (docs) |
| Environment model | Local / preview / production (planning) |
| Error & observability notes | Logging, user-facing errors |
| Analytics posture | What is measured; privacy alignment |
| Integration map | Email, auth, hosting (provider ADRs) |
| Cross-links to `17-decisions/` | ADR-002+ framework and providers |

## Current status (Phase -1 / scaffolding)

Planning folder only. Some ADRs exist under `17-decisions/` (e.g., H-drive root, Git/Netlify baseline). Framework and provider choices remain pending. **No application code, no package.json.**

## Prohibition on application implementation

Do not create `src/`, frameworks, CI deploy of an app, or production config files for a site that does not yet exist. Deployment *planning* is allowed; product implementation is not.

## Documentation gate relationship

Deployment architecture and related ADRs are gate inputs. Until Phase 6 PASS and Steve authorization:

- **DOCUMENTATION GATE: CLOSED**
- **APPLICATION IMPLEMENTATION: NOT AUTHORIZED**
