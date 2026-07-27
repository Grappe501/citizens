# Deployment (Planning)

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

## Purpose

Plan GitHub ↔ Netlify (or successor) deployment, environments, and verification return formats for when a site exists. Phase -1 allows deployment *protocol and planning documents* only—not deploying a product application.

## Documents expected in future phases

| Document | Intent |
|---|---|
| Deployment architecture | Preview vs production |
| `DEPLOYMENT_RETURN_FORMAT.md` | How Burt reports deploy results |
| GitHub / Netlify runbooks | Steps after gate PASS |
| Secrets & env var inventory | Names only until authorized |
| Rollback notes | Planning |
| Cross-link ADR-013 | Git and Netlify baseline |

## Current status (Phase -1 / scaffolding)

Governance protocol and return-format scaffolding may exist; application deploy of an unimplemented site is out of scope. No production app to ship.

## Prohibition on application implementation

Do not scaffold the launch application solely to “have something to deploy.” No framework init, no Netlify site for empty product code while the gate is closed.

## Documentation gate relationship

Deployment architecture is a required gate artifact; deployment-readiness audit is mandatory. Until PASS:

- **DOCUMENTATION GATE: CLOSED**
- **APPLICATION IMPLEMENTATION: NOT AUTHORIZED**
