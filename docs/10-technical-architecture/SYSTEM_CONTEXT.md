# System Context

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 architecture planning document describing actors, systems, and trust boundaries for the launch product. Descriptive only; does not authorize implementation or finalize vendor products beyond already-accepted deployment ADRs (GitHub remote, Netlify deploy path).

## Purpose

Define the system context for the Citizens launch: who interacts with what, which systems are in launch scope, which integrations sit at the boundary, and which capabilities remain deferred so architecture does not silently expand into a volunteer-management platform.

## Scope

- Actors: public visitors, supporters/intake submitters, admins, Steve/Ernie/Burt workflow roles
- Launch systems: public educational site, intake forms, admin intake-and-review console, content/citation corpus (as published), hosting/deploy pipeline
- External boundaries: GitHub, Netlify, future auth/email/analytics providers (provider-agnostic until ADR)
- Data classes at context level (public content vs private intake)
- Explicit deferred systems listed for architectural awareness only

## Out of scope

- Selecting final frameworks or databases
- Building or diagramming implementation code trees
- Full volunteer CRM, scheduling, turf, phone/SMS automation, voter-file matching
- Live domain cutover or production credential invention

## Dependencies

- `PROJECT_CHARTER.md`, `SCOPE_BOUNDARIES.md`
- `STACK_DECISION_FRAMEWORK.md`, `ENVIRONMENT_MODEL.md`, `INTEGRATION_BOUNDARIES.md`
- Data and forms planning under `docs/07-data/`, `docs/08-forms/`
- Security/privacy plans under `docs/11-security-privacy/`
- `ADR-002-github-netlify-deployment.md`

## Decisions already made

1. Launch systems are limited to education + intake + basic secure admin review.
2. Private supporter data must not appear on public pages.
3. GitHub is canonical remote; Netlify deploys from GitHub when connected.
4. Burt operates under `H:\citizens`; Steve is not the terminal operator.
5. Deferred organizing platform systems may be anticipated in data architecture but are not launch systems.
6. Material public claims require citation/legal-review discipline.

## Open questions

1. Which identity provider pattern will admins use once an auth ADR is accepted?
2. Will transactional notifications at launch be email-only, multi-channel, or confirmation-page-only?
3. How will county aggregate views be computed without exposing individual PII on public surfaces?
4. What audit-log retention is required for admin actions at launch versus later platform phases?

## Required outputs

### Context diagram (logical)

```text
[Public visitor] ---> [Public educational site] ---> [Published content + citations]
[Intake submitter] --> [Intake forms] ------------> [Private intake store]
[Admin reviewer] ---> [Admin console] ------------> [Private intake store]
[Burt] -------------> [Git under H:\citizens] ----> [GitHub] --> [Netlify] --> [Public site]
[Steve] ------------> [Authority / secrets / go-no-go]
[Ernie] ------------> [Architecture / audit design]
```

### Actor catalog

| Actor | Goals | Trust notes |
|---|---|---|
| Public visitor | Learn, verify citations, understand lawful pathways | Unauthenticated; public content only |
| Intake submitter | Pledge/volunteer/leadership/town-hall/legislative interest | Provides PII under consent rules |
| Admin reviewer | Review intakes, update status, export CSV within policy | Privileged; must be authenticated and audited |
| Steve | Scope, secrets, gate, launch decisions | Account-level authority |
| Ernie | Design and audit instructions | No production secret invention |
| Burt | Execute authorized work on H: | Must not self-open gate |

### Launch systems vs deferred systems

| Launch | Deferred (not launch systems) |
|---|---|
| Public educational website | Full volunteer CRM |
| Source library / citation surfaces | Shift scheduling, turf, canvass |
| Intake forms | Phone bank / P2P texting automation |
| Admin intake-and-review | Volunteer self-service accounts |
| GitHub→Netlify pipeline | Donor OS / voter-file matching |

## Acceptance criteria

- Context distinguishes public content plane from private intake plane
- Deferred systems are listed and marked non-launch
- Deployment path matches ADR-002 without inventing site IDs
- No stack is declared final in this document
- Trust boundaries support threat and privacy models in `docs/11-security-privacy/`

## Documentation-gate impact

Required system-context artifact for technical-architecture completeness. Gate stays CLOSED; this document alone does not authorize scaffolding or provider provisioning.

## Related documents

- `STACK_DECISION_FRAMEWORK.md`
- `ENVIRONMENT_MODEL.md`
- `INTEGRATION_BOUNDARIES.md`
- `CONTENT_STORAGE_PLAN.md`
- `docs/11-security-privacy/THREAT_MODEL.md`
- `docs/11-security-privacy/PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `docs/00-governance/SCOPE_BOUNDARIES.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
