# Decision Register

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

**Project:** Citizens
**Canonical root:** `H:\citizens`
**Document role:** Operating index of Architecture Decision Records (ADR-001–ADR-024)
**Authority:** Steve accepts; Ernie recommends; Burt records and implements only after authorization
**Last updated:** 2026-07-27 (Phase 1B complete — no new ADR acceptances; research only)

**Phase 1B note:** No architecture decisions were accepted or changed. Arkansas research does not authorize implementation.

Status vocabulary: `Proposed` · `Under Review` · `Accepted` · `Accepted (high-level)` · `Deferred` · `Superseded` · `Rejected`

---

## Register table

| ADR ID | Decision | Status | Decision owner | Date | Phase needed | Blocking impact | Current recommendation | Related files |
|---|---|---|---|---|---|---|---|---|
| ADR-001 | H-drive-only workspace (`H:\citizens` sole project root; project caches under H:) | Accepted | Steve | 2026-07-27 | −1 | Blocks any plan that writes project-controlled artifacts to `C:\` | Keep binding; validate every slice | `docs/17-decisions/ADR-001-h-drive-only-workspace.md`; `docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md` |
| ADR-002 | GitHub-to-Netlify deployment model (normal deploys via GitHub, not ad-hoc local Netlify as primary) | Accepted (high-level) | Steve | 2026-07-27 | −1 / 6 / 13 | Remote and site IDs still pending; does not block documentation | Proceed with model; Steve connects GitHub/Netlify when ready | `docs/17-decisions/ADR-002-github-netlify-deployment.md`; `docs/14-deployment/*` |
| ADR-003 | Application framework | Proposed | Steve (accept later) | — | 6A | Blocks Phase 8 scaffold until Accepted | Direction discussed in planning: Next.js / TypeScript family is a candidate only—not selected in Phase 0 | `docs/10-technical-architecture/STACK_DECISION_FRAMEWORK.md`; future ADR body |
| ADR-004 | Database provider | Proposed | Steve | — | 5–6 | Blocks persistent store implementation | PostgreSQL family is a planning candidate; exact provider undecided | `docs/07-data/DATA_STRATEGY.md` |
| ADR-005 | Data-access layer | Proposed | Steve | — | 5–6 | Blocks schema/code generation choices | Typed data-access layer (Prisma or equivalent) is a candidate only | `docs/07-data/CONCEPTUAL_ENTITY_MODEL.md` |
| ADR-006 | Authentication provider | Proposed | Steve | — | 5E / 6C | Blocks admin implementation and DEP-007 dependents | Choose least-privilege admin auth consistent with threat model; provider undecided | `docs/09-admin/ROLE_MODEL_PLAN.md`; `docs/11-security-privacy/ADMIN_ACCESS_SECURITY.md` |
| ADR-007 | Form architecture | Proposed | Steve | — | 5C / 6 | Blocks form implementation patterns | Server-handled intake with explicit consent fields; library undecided | `docs/08-forms/FORM_MASTER_SPECIFICATION.md` |
| ADR-008 | Email provider | Deferred | Steve | — | 5–10 if launch needs mail | Blocks transactional email only if launch scope requires it | Defer until launch notifications are confirmed in scope | `docs/08-forms/CONSENT_LANGUAGE_PLAN.md`; OPEN_QUESTIONS |
| ADR-009 | Text-message posture | Deferred / Proposed | Steve | — | 5 / launch | Ambiguous SMS consent is a High privacy risk if mishandled | Consent-first; provider undecided; may be consent-prep only at launch | `docs/11-security-privacy/CONSENT_AND_COMMUNICATION_RULES.md` |
| ADR-010 | Analytics provider | Proposed | Steve | — | 6E | Blocks analytics install | Privacy-preserving posture; no dark patterns; vendor undecided | `docs/10-technical-architecture/ANALYTICS_PLAN.md` |
| ADR-011 | Citation model | Proposed | Steve | — | 1 / 2 / 4 | Blocks “verified” public legal copy until model + research exist | Tiered sources + claim IDs + on-page citation patterns | `docs/02-research/CITATION_STANDARD.md`; `docs/06-design-system/TRUST_PATTERN_LIBRARY.md` |
| ADR-012 | Launch admin scope | Proposed | Steve | — | 5E / 11 | Prevents CRM creep if Accepted narrowly | Intake-and-review console only at launch | `docs/09-admin/LAUNCH_ADMIN_SCOPE.md`; `SCOPE_BOUNDARIES.md` |
| ADR-013 | Public county data | Proposed | Steve | — | 3E / 5 / 9 | Blocks public county UI data shape | Aggregated public metrics only; no public residential addresses | `docs/07-data/PUBLIC_PRIVATE_DATA_BOUNDARY.md`; `docs/05-user-experience/COUNTY_NETWORK_EXPERIENCE.md` |
| ADR-014 | Privacy and consent model | Proposed | Steve | — | 5D | Blocks form consent finalization (DEP-005) | Purpose limitation, non-preselected consents, retention/deletion paths | `docs/11-security-privacy/PRIVACY_MODEL.md` |
| ADR-015 | Future volunteer compatibility | Proposed | Steve | — | 5F | Blocks silent schema choices that paint into a corner | Reserve schema space; do not build volunteer platform at launch | `docs/07-data/FUTURE_COMPATIBILITY.md`; `docs/16-future-expansion/*` |
| ADR-016 | Styling and design-system implementation | Proposed | Steve | — | 4 / 8 | Blocks CSS/component library install | Document tokens first; implementation approach undecided | `docs/06-design-system/DESIGN_TOKEN_PLAN.md` |
| ADR-017 | Testing framework | Proposed | Steve | — | 6D / 12 | Blocks CI test tooling choices | Plan unit/integration/e2e/a11y; tools undecided | `docs/13-testing/MASTER_TEST_PLAN.md` |
| ADR-018 | Error monitoring | Proposed | Steve | — | 6D / 13–14 | Blocks production monitoring install | Need error visibility without leaking PII; vendor undecided | `docs/10-technical-architecture/ERROR_HANDLING.md` |
| ADR-019 | Search strategy | Proposed | Steve | — | 3D / 6 | Blocks search implementation | Start with IA + simple discovery; advanced search undecided | `docs/04-information-architecture/SEARCH_AND_DISCOVERY_PLAN.md` |
| ADR-020 | Content-management posture | Proposed | Steve | — | 6 / 9 | Blocks CMS selection | Markdown/git-backed content is a candidate; not selected | `docs/10-technical-architecture/CONTENT_STORAGE_PLAN.md` |
| ADR-021 | Geographic and district enrichment posture | Proposed | Steve | — | 5 / 9–10 | Blocks legislator/district features beyond planning | Enrichment optional; privacy and accuracy risks if rushed | `docs/07-data/COUNTY_AND_GEOGRAPHY_MODEL.md` |
| ADR-022 | Spam and abuse prevention | Proposed | Steve | — | 5C / 10 | Blocks unprotected public forms | Layered bot resistance without punishing real users; tooling undecided | `docs/08-forms/FORM_SECURITY_AND_SPAM_PLAN.md` |
| ADR-023 | Data export and deletion workflow | Proposed | Steve | — | 5D / 11 | Blocks admin export/deletion implementation | Must exist before collecting real personal data | `docs/09-admin/EXPORT_AND_DELETION_WORKFLOW.md` |
| ADR-024 | Domain and public naming | Proposed | Steve | — | Launch / branding | Blocks final public URL and wordmark | Working title exists; final public name and domain undecided | `docs/14-deployment/DOMAIN_AND_DNS_PLAN.md`; OPEN_QUESTIONS |

---

## Decision hygiene

| Rule | Practice |
|---|---|
| No silent decisions | Material choices get an ADR file under `docs/17-decisions/` before implementation |
| Phase 0 restraint | Recommendations ≠ Accepted |
| Legacy ADR files | Reconcile duplicates via index + legacy folder; do not leave two canonical same-ID bodies |
| Index sync | `docs/17-decisions/ADR_INDEX.md` must match this register’s statuses |
| JSON mirror | `.project/DECISION_REGISTER.json` mirrors this table for scripts |

---

## Near-term decision pressure (informational)

| Pressure | ADRs touched | Must decide before |
|---|---|---|
| GitHub remote missing | ADR-002 identifiers | Push/deploy verification (not Phase 1A research) |
| Admin console | ADR-006, ADR-012 | Phase 11 implementation |
| Forms go live | ADR-007, ADR-014, ADR-022, ADR-023 | Phase 10 |
| Public county pages | ADR-013, ADR-021 | Phase 9 county surfaces |
| Framework scaffold | ADR-003–005, ADR-016–017 | Phase 8 |

None of the above block Phase 0 documentation or Phase 1A primary research start.

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
