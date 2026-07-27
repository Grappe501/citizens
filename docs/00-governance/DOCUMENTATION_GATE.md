# Documentation Gate

**Project:** Citizens  
**Document status:** Binding  
**Current gate state:** CLOSED  
**Implementation:** NOT AUTHORIZED  

---

## Purpose

No production implementation may begin until the documentation set is complete and the gate audit returns PASS.

## Required before coding begins

The documentation set must include:

1. A complete route map
2. A complete component map
3. A complete content outline
4. A legal research and citation plan
5. A data model
6. Form definitions
7. Privacy rules
8. Security rules
9. Deployment architecture
10. Testing requirements
11. Accessibility requirements
12. Launch acceptance criteria
13. Future-expansion boundaries

## Gate audits (pre-code)

Required audit documents under `docs/18-audits/`:

- `DOCUMENTATION_COMPLETENESS_AUDIT.md`
- `LEGAL_RESEARCH_READINESS_AUDIT.md`
- `CONTENT_COVERAGE_AUDIT.md`
- `ROUTE_AND_NAVIGATION_AUDIT.md`
- `FORM_AND_CONSENT_AUDIT.md`
- `DATA_MODEL_AUDIT.md`
- `SECURITY_PRIVACY_AUDIT.md`
- `ACCESSIBILITY_PLAN_AUDIT.md`
- `DEPLOYMENT_READINESS_AUDIT.md`
- `H_DRIVE_COMPLIANCE_AUDIT.md`
- `SCOPE_CONTROL_AUDIT.md`

## Pass criteria

The final documentation audit must return:

```text
DOCUMENTATION GATE: PASS
IMPLEMENTATION: AUTHORIZED
```

## Closed state (default until Phase 6 audit passes)

```text
DOCUMENTATION GATE: CLOSED
IMPLEMENTATION: NOT AUTHORIZED
```

## What is allowed while the gate is closed

- Governance documents
- Documentation directories and Markdown blueprints
- Research notes and citation scaffolding
- H-drive scripts and compliance tooling
- Project status / changelog / decision records
- Git initialization and repository hygiene
- Deployment *planning* documents (not application deploy of a site that does not yet exist)

## What is prohibited while the gate is closed

- Application source-code directories for the public site
- Production components, routes, schemas, or app configuration files
- Framework scaffolding intended as the launch application
- Database migrations for the launch product
- Public content published as a live site

## Authorization authority

Steve is final authority. Ernie recommends gate passage after audit. Burt must not begin Phase 7+ application foundation until the gate explicitly authorizes implementation.

## Phase mapping

| Phase | Gate relevance |
|---|---|
| -1 Governance | Gate remains closed; establish rules |
| 0 Master documentation foundation | Populate structure |
| 1–5 Architecture and planning | Complete required blueprints |
| 6 Documentation gate audit | Open gate only on PASS |
| 7+ Implementation | Authorized only after PASS |
