# Governance Documentation

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

## Purpose

Binding rules for the Citizens project: ownership, scope, H-drive protocol, Git/deployment discipline, Ernie/Burt/Steve roles, documentation gate, and definition of done. These documents override informal instructions when conflict arises.

## Documents expected (current and future)

| Document | Role |
|---|---|
| `PROJECT_CHARTER.md` | Mission, audience, authority, prohibited claims |
| `SCOPE_BOUNDARIES.md` | Launch in-scope vs deferred |
| `DOCUMENTATION_GATE.md` | Gate state, required artifacts, pass criteria |
| `DEFINITION_OF_DONE.md` | Completion criteria for docs and launch |
| `H_DRIVE_ONLY_PROTOCOL.md` | Local root and path discipline |
| `GIT_AND_DEPLOYMENT_PROTOCOL.md` | Repo and Netlify process rules |
| `ERNIE_BURT_STEVE_PROTOCOL.md` | Role boundaries and handoffs |
| Future: change-control, escalation, credential handling notes | As needed Phase 0+ |

## Current status (Phase -1 / scaffolding)

Core governance files exist and are binding for Phase -1. This folder is scaffolding-complete for rules; it does not authorize building the application.

## Prohibition on application implementation

Governance documents describe *when* and *how* implementation may later occur. They do **not** authorize application source, frameworks, databases, or public deploy while the gate is closed.

## Documentation gate relationship

This section owns the gate definition. Until audits pass and Steve opens the gate:

- **DOCUMENTATION GATE: CLOSED**
- **APPLICATION IMPLEMENTATION: NOT AUTHORIZED**

Burt must not begin Phase 7+ application foundation until the gate explicitly authorizes implementation.
