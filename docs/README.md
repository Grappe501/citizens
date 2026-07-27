# Documentation Index

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

## Purpose

This tree holds the authoritative planning and governance set for **Citizens** (Citizens United Arkansas Initiative). Documentation precedes all application work. Nothing under `docs/` authorizes code, frameworks, databases, or a live site until the documentation gate audit returns PASS.

## How to use this index

| Folder | Purpose |
|---|---|
| `00-governance` | Charters, protocols, gate, scope, definition of done |
| `01-vision` | Mission narrative, audiences, message guardrails |
| `02-research` | Research plans, source hierarchy, claims matrix |
| `03-content` | Content matrix, landing blueprint, CTAs, plain language |
| `04-information-architecture` | Site map, navigation, URLs, drill-down model |
| `05-user-experience` | Journeys, mobile-first UX, form experience |
| `06-design-system` | Visual direction, tokens, components, trust patterns |
| `07-data` | Data strategy, models, retention, future compatibility |
| `08-forms` | Form specs, fields, consent language |
| `09-admin` | Launch admin scope, roles, volunteer-platform boundary |
| `10-technical-architecture` | Stack, environments, errors, analytics (planning only) |
| `11-security-privacy` | Threat model, privacy, public/private boundary |
| `12-accessibility` | WCAG 2.2 AA requirements and patterns |
| `13-testing` | Test plans, UAT, acceptance criteria |
| `14-deployment` | GitHub, Netlify, deployment return format (planning) |
| `15-launch` | Launch checklist and sprint acceptance |
| `16-future-expansion` | Deferred volunteer-management roadmap |
| `17-decisions` | Architecture Decision Records (ADRs) |
| `18-audits` | Pre-code gate audits |
| `19-handoffs` | Ernie / Burt / Steve handoff packets |

Related non-docs trees: `research/` (source ledgers and notes), `scripts/` (H-drive compliance tooling), `reports/` (status and audit outputs).

## Current status (Phase -1)

Phase -1 establishes governance, directory scaffolding, and README indexes only. Most blueprint files are not yet written; Phase 0+ populates them. Application implementation remains prohibited.

## Documentation gate relationship

Until Phase 6 audits under `18-audits/` pass and Steve authorizes implementation:

- **DOCUMENTATION GATE: CLOSED**
- **APPLICATION IMPLEMENTATION: NOT AUTHORIZED**

Allowed now: Markdown blueprints, research scaffolding, ADRs, compliance scripts, Git hygiene. Prohibited: app source, package manifests for the product, production schemas, public site deploy of unimplemented product.

## Expected in future phases

Phase 0 fills master blueprints. Phases 1–5 complete architecture and planning artifacts listed in `00-governance/DOCUMENTATION_GATE.md`. Phase 6 runs completeness audits. Only after PASS may Phase 7+ begin application foundation.
