# Phase Roadmap

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document role:** Authoritative build sequence for phases −1 through 14
**Owner:** Steve (authority); Ernie (planning); Burt (execution against authorized slices)
**Last updated:** 2026-07-27

**Standing rule:** No application code, packages, schemas, routes, components, or production configuration may be created before Phase 7 documentation-gate audit returns PASS and Steve authorizes implementation.

---

## Status legend

| Status | Meaning |
|---|---|
| COMPLETE | Phase finished; evidence recorded; next phase may proceed on its own gate |
| ACTIVE | Current authorized work zone |
| PLANNED | Scheduled; not yet started |
| RESERVED | Implementation or observation capacity held; not opened by this roadmap alone |

---

## Phase sequence overview

| Phase | Name | Status | Code allowed |
|---|---|---|---|
| −1 | Governance and Workspace Control | COMPLETE | No |
| 0 | Master Documentation Foundation | ACTIVE | No |
| 1 | Legal and Research Foundation | PLANNED | No |
| 2 | Messaging and Content Architecture | PLANNED | No |
| 3 | Information Architecture and User Experience | PLANNED | No |
| 4 | Visual Design and Component Architecture | PLANNED | No |
| 5 | Data, Forms, Privacy, and Administration | PLANNED | No |
| 6 | Technical and Deployment Architecture | PLANNED | No |
| 7 | Documentation Gate Audit | PLANNED | No until PASS + Steve authorization |
| 8 | Application Foundation | RESERVED | Only after Phase 7 PASS |
| 9 | Public Educational Experience | RESERVED | Only after Phase 7 PASS |
| 10 | Organizing Intake | RESERVED | Only after Phase 7 PASS |
| 11 | Basic Administrative Review | RESERVED | Only after Phase 7 PASS |
| 12 | Launch Hardening | RESERVED | Only after Phase 7 PASS |
| 13 | Production Launch | RESERVED | Only after Phase 7 PASS |
| 14 | Post-Launch Review | RESERVED | Observation and planning only unless separately authorized |

---

## Phase −1 — Governance and Workspace Control

**Status:** COMPLETE

### Purpose

Establish the permanent operating system for the project: H-drive-only workspace, Ernie–Burt–Steve protocol, documentation gate, Git and deployment discipline, scope boundaries, and machine-readable project state—without building the website.

### Inputs

- Steve direction that `H:\citizens` is the only project root
- Master build outline and documentation-first mandate
- Account of roles: Ernie (plan/audit), Burt (execute), Steve (decide)

### Outputs

- Binding governance under `docs/00-governance/`
- Root orientation files (`START_HERE.md`, `MASTER_BUILD_PLAN.md`, `PROJECT_STATUS.md`, `CHANGELOG.md`, `README.md`)
- Scripts for workspace entry, H-drive verification, governance validation
- ADR-001 Accepted; ADR-002 Accepted at high level
- Local Git repository on `main`
- Phase −1 completion and compliance reports

### Dependencies

- Writable `H:\citizens` volume
- PowerShell available for wrappers and validators

### Gate conditions

- Documentation gate remains CLOSED
- Implementation remains NOT AUTHORIZED
- H-drive compliance validation PASS
- No prohibited application paths created

### Prohibited work

- Framework install, `package.json`, application directories
- Databases, forms, API routes, auth, Netlify Functions
- Final legal claims or primary-source research conclusions
- Claiming GitHub/Netlify deployment complete without remotes

### Validation requirements

- `scripts/verify-h-drive-only.ps1` PASS
- `scripts/validate-governance.ps1` PASS
- JSON project files parse
- Working tree reflects governance-only scope

### Completion evidence

- `reports/PHASE_NEGATIVE_1_COMPLETION_REPORT.md`
- `reports/PHASE_NEGATIVE_1_GOVERNANCE_VALIDATION.md`
- `reports/PHASE_NEGATIVE_1_H_DRIVE_COMPLIANCE.md`
- Commit history on `main` for Phase −1

---

## Phase 0 — Master Documentation Foundation

**Status:** ACTIVE
**Active slice:** `CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0`

### Purpose

Create the complete Markdown planning control system—roadmaps, registries, domain planning specs, validators, and handoffs—so later research, content, UX, data, and technical work have canonical homes before any implementation.

### Inputs

- Phase −1 governance set (accepted)
- `MASTER_BUILD_PLAN.md`
- Phase 0 Cursor build instruction
- Baseline audit of HEAD and existing inventory

### Outputs

- Root planning dashboards and registers (this file and siblings)
- Domain planning documents under `docs/01`–`docs/16`
- Machine-readable mirrors under `.project/`
- Documentation validation, inventory, and sync scripts
- Phase 0 audit and completion reports
- Next-ready pointer to Phase 1A

### Dependencies

- Phase −1 COMPLETE
- H-drive workspace entry script
- Documentation gate CLOSED (must stay closed)

### Gate conditions

- All required Phase 0 files nonempty and structurally complete
- Gate remains CLOSED; implementation NOT AUTHORIZED
- No application code or packages
- Phase 1A listed as next ready after Phase 0 closure

### Prohibited work

- Research conclusions on legal merits
- Final public copy or pledge language
- Stack selection beyond already Accepted high-level ADRs
- Any implementation artifact listed in Hard Boundaries

### Validation requirements

- `scripts/validate-documentation-foundation.ps1`
- `scripts/documentation-inventory.ps1`
- Scope-control and H-drive audits
- Registry Markdown/JSON substantial agreement

### Completion evidence

- `reports/PHASE_0_COMPLETION_REPORT.md`
- Updated `PROJECT_STATUS.md` and `.project/BUILD_STATE.json`
- Handoff naming Phase 1A as next slice

---

## Phase 1 — Legal and Research Foundation

**Status:** PLANNED

### Purpose

Build a citation-backed research and legal-claims system covering *Citizens United*, Arkansas pathways, Hawaii and Montana case studies, and reform-option framing—without publishing unverified public claims.

### Inputs

- Phase 0 research planning specs
- `SOURCE_HIERARCHY.md`, citation standard, claims-register spec
- Empty/staging `research/` tree

### Outputs

- Primary/secondary source ledgers and verified claim rows
- Arkansas, Hawaii, Montana, and federal/state research packets
- Legal claims register populated with status and risk tags
- Research audit ready for content phase consumption

### Dependencies

- Phase 0 COMPLETE
- Access to primary legal sources (courts, statutes, official records)
- DEP items for bill/measure identification and signature-rule verification

### Gate conditions

- Claims marked verified only with primary-source evidence
- No page marked legally verified ahead of claims register
- Research status dashboard updated with last-verified dates

### Prohibited work

- Final public educational copy treated as launched content
- Asserting Arkansas can overturn a U.S. Supreme Court decision
- Application code or form implementation

### Validation requirements

- Legal research readiness checklist against Phase 1F audit
- Citation ledger completeness for claims used downstream
- No invented statutory numbers or case outcomes

### Completion evidence

- Research packets under `research/` and `docs/02-research/`
- `RESEARCH_STATUS.md` showing completed Phase 1 topics
- Phase 1F audit PASS for research readiness (not full gate PASS)

### Planned slices (Phase 1)

| Slice ID | One-line purpose |
|---|---|
| `CITIZENS-PHASE-1A-CITIZENS-UNITED-PRIMARY-RESEARCH-1.0` | Capture holding, opinions, and primary-source facts for *Citizens United v. FEC*. |
| `CITIZENS-PHASE-1B-ARKANSAS-CONSTITUTIONAL-AND-STATUTORY-RESEARCH-1.0` | Map Arkansas constitutional and statutory pathways and limits with current primary sources. |
| `CITIZENS-PHASE-1C-HAWAII-LEGISLATIVE-CASE-STUDY-1.0` | Identify and document the Hawaii legislative case study from exact official records. |
| `CITIZENS-PHASE-1D-MONTANA-BALLOT-AND-LEGISLATIVE-CASE-STUDY-1.0` | Identify and document Montana ballot/legislative history from exact official records. |
| `CITIZENS-PHASE-1E-FEDERAL-AND-STATE-REFORM-OPTIONS-1.0` | Catalog lawful federal and state reform options without overstating state power. |
| `CITIZENS-PHASE-1F-LEGAL-CLAIMS-REGISTER-AND-RESEARCH-AUDIT-1.0` | Consolidate claims, risk tags, citation readiness, and Phase 1 research audit. |

---

## Phase 2 — Messaging and Content Architecture

**Status:** PLANNED

### Purpose

Define every launch page family’s messaging, sections, citation needs, CTAs, FAQ/glossary, and legal-alignment rules in Markdown blueprints—still not final published HTML/app content.

### Inputs

- Phase 1 claims register and research packets
- Vision guardrails and audience profiles
- Content matrix and landing/drilldown specs from Phase 0

### Outputs

- Why/How/What and movement narrative planning artifacts
- Landing and drilldown content blueprints
- CTA library and plain-language standards applied to page families
- Content–legal alignment audit

### Dependencies

- Phase 1F complete enough that high-risk claims have statuses
- Message guardrails accepted or ready for review
- CONTENT_STATUS dashboard operational

### Gate conditions

- Every launch page family has blueprint status beyond `not_started` where in scope
- Legal-risk claims linked to claim IDs
- No content marked final without legal alignment path

### Prohibited work

- Shipping live pages
- Softening disclaimers to improve conversion
- Expanding into deferred CRM/volunteer-management copy as launch scope

### Validation requirements

- Content coverage matrix vs provisional sitemap
- Citation requirement coverage for legal pages
- CTA inventory matches forms planned in Phase 5 (spec-level)

### Completion evidence

- Content blueprints under `docs/03-content/`
- Updated `CONTENT_STATUS.md`
- Phase 2F alignment audit recorded

### Planned slices (Phase 2)

| Slice ID | One-line purpose |
|---|---|
| `CITIZENS-PHASE-2A-WHY-HOW-WHAT-AND-MOVEMENT-NARRATIVE-1.0` | Lock planning-level Why/How/What and movement narrative constraints. |
| `CITIZENS-PHASE-2B-LANDING-PAGE-CONTENT-BLUEPRINT-1.0` | Specify landing sections, CTAs, and citation hooks without final public prose freeze. |
| `CITIZENS-PHASE-2C-DRILLDOWN-PAGE-CONTENT-MATRIX-1.0` | Complete drilldown page matrix for educational and process families. |
| `CITIZENS-PHASE-2D-ACTION-AND-CTA-SYSTEM-1.0` | Define pledge, volunteer, leadership, and related CTA behaviors and labels. |
| `CITIZENS-PHASE-2E-FAQ-GLOSSARY-AND-PLAIN-LANGUAGE-1.0` | Plan FAQ, glossary, and plain-language rules for trust and accessibility. |
| `CITIZENS-PHASE-2F-CONTENT-LEGAL-ALIGNMENT-AUDIT-1.0` | Audit content plans against claims register and message guardrails. |

---

## Phase 3 — Information Architecture and User Experience

**Status:** PLANNED

### Purpose

Produce the canonical sitemap/route map, journeys, mobile-first wireframe system, navigation/search/drilldown patterns, and county-network experience—still documentation and wireframes, not app routes.

### Inputs

- Phase 2 content matrix
- Provisional sitemap from Phase 0 (must be promoted carefully)
- Audience and conversion-without-manipulation rules

### Outputs

- Canonical sitemap and route map
- User journeys and conversion flows
- Mobile-first wireframe system
- Navigation, search, drilldown, and county UX specs
- UX completeness audit

### Dependencies

- Phase 2 content families stable enough to route
- URL standard and navigation model drafts
- Accessibility standard target WCAG 2.2 AA

### Gate conditions

- Provisional label removed only when Phase 3A accepts canonical map
- Every launch route mapped to a page family in CONTENT_STATUS
- Mobile-first requirements reflected in wireframe system

### Prohibited work

- Implementing React/Next routes or components
- Building interactive maps as production code
- Adding CRM-style volunteer dashboards to launch IA

### Validation requirements

- Route/nav audit against content matrix
- Journey completeness for pledge/volunteer/leadership
- County experience respects public/private data boundary

### Completion evidence

- Accepted IA/UX docs under `docs/04` and `docs/05`
- Phase 3F UX completeness audit PASS (phase-local)

### Planned slices (Phase 3)

| Slice ID | One-line purpose |
|---|---|
| `CITIZENS-PHASE-3A-CANONICAL-SITEMAP-AND-ROUTE-MAP-1.0` | Replace provisional map with canonical sitemap and route inventory. |
| `CITIZENS-PHASE-3B-USER-JOURNEYS-AND-CONVERSION-FLOWS-1.0` | Document primary journeys from education to pledge and organizing intake. |
| `CITIZENS-PHASE-3C-MOBILE-FIRST-WIREFRAME-SYSTEM-1.0` | Define mobile-first wireframes and layout hierarchy for launch surfaces. |
| `CITIZENS-PHASE-3D-NAVIGATION-SEARCH-AND-DRILLDOWN-PATTERNS-1.0` | Specify nav, search, and drilldown interaction patterns. |
| `CITIZENS-PHASE-3E-COUNTY-NETWORK-EXPERIENCE-1.0` | Specify county network UX within public/private and zero-state rules. |
| `CITIZENS-PHASE-3F-UX-COMPLETENESS-AUDIT-1.0` | Audit journeys, wireframes, and IA coherence before design tokens harden. |

---

## Phase 4 — Visual Design and Component Architecture

**Status:** PLANNED

### Purpose

Define visual direction, tokens, component inventory/states, trust/citation display patterns, and responsive/a11y design behavior in documentation—not production CSS/component libraries.

### Inputs

- Phase 3 wireframes and journeys
- Trust commitments and citation display needs
- Brand/naming open questions (may remain provisional)

### Outputs

- Visual direction and brand foundation plan
- Design token and typography plan
- Component inventory and state matrix
- Trust, citation, and legal-display patterns
- Responsive and accessibility design requirements
- Design-system audit

### Dependencies

- Phase 3F complete
- ADR-016 remains Proposed until design implementation choices are timely
- Accessibility standard docs available

### Gate conditions

- Components mapped to UX surfaces and form needs
- Citation/legal display patterns mandatory for legal pages
- No dark-pattern conversion treatments in design rules

### Prohibited work

- Installing UI kits or generating app component code
- Finalizing unpaid stock imagery as brand without Steve direction
- Scope creep into full design-ops tooling

### Validation requirements

- Component inventory covers launch IA
- State matrix includes error/disabled/loading/focus
- A11y design checklist alignment

### Completion evidence

- `docs/06-design-system/` accepted planning set
- Phase 4F design-system audit recorded

### Planned slices (Phase 4)

| Slice ID | One-line purpose |
|---|---|
| `CITIZENS-PHASE-4A-VISUAL-DIRECTION-AND-BRAND-FOUNDATION-1.0` | Establish visual direction and brand foundation constraints for launch. |
| `CITIZENS-PHASE-4B-DESIGN-TOKENS-AND-TYPOGRAPHY-1.0` | Plan tokens and typography scales for consistent UI documentation. |
| `CITIZENS-PHASE-4C-COMPONENT-INVENTORY-AND-STATES-1.0` | Inventory components and required interactive states. |
| `CITIZENS-PHASE-4D-TRUST-CITATION-AND-LEGAL-DISPLAY-PATTERNS-1.0` | Specify how citations, disclaimers, and legal qualifiers display. |
| `CITIZENS-PHASE-4E-RESPONSIVE-AND-ACCESSIBILITY-DESIGN-1.0` | Bind responsive behavior to WCAG 2.2 AA design expectations. |
| `CITIZENS-PHASE-4F-DESIGN-SYSTEM-AUDIT-1.0` | Audit design completeness against UX and content needs. |

---

## Phase 5 — Data, Forms, Privacy, and Administration

**Status:** PLANNED

### Purpose

Specify person-centric data model, pledge/consent/action entities, form field specs, privacy/retention/security rules, launch admin console scope, and future volunteer compatibility—without creating databases or live forms.

### Inputs

- Phase 2–4 CTA and journey requirements
- Privacy model and public/private boundary plans
- Deferred volunteer platform roadmap (compatibility only)

### Outputs

- Conceptual entity and role model
- Pledge/consent/action data model
- Form master specifications for launch forms
- Privacy, security, retention, export/deletion workflows
- Launch admin console specification
- Future-compatibility audit

### Dependencies

- Consent language plan depends on privacy architecture (DEP-005)
- Admin architecture depends on authentication decision posture (DEP-007)
- County pages depend on public/private boundary (DEP-006)

### Gate conditions

- Forms 1–6 (launch set) specified with non-preselected consent
- No full CRM features marked as launch-required
- Retention/deletion paths documented

### Prohibited work

- Creating Prisma/schema/migrations or form UIs
- Collecting real personal data
- Implementing SMS/email providers

### Validation requirements

- Data-model audit vs person identity/dedup rules
- Form/consent audit
- Future-compatibility audit PASS for reserved fields only

### Completion evidence

- `docs/07-data/`, `docs/08-forms/`, `docs/09-admin/`, `docs/11-security-privacy/` planning accepted
- Phase 5F compatibility audit recorded

### Planned slices (Phase 5)

| Slice ID | One-line purpose |
|---|---|
| `CITIZENS-PHASE-5A-CANONICAL-PEOPLE-AND-ROLE-DATA-MODEL-1.0` | Define person-centric identity, roles, and deduplication rules. |
| `CITIZENS-PHASE-5B-PLEDGE-CONSENT-AND-ACTION-DATA-MODEL-1.0` | Model pledges, consents, and organizing actions separately from petitions. |
| `CITIZENS-PHASE-5C-FORM-MASTER-SPECIFICATIONS-1.0` | Specify all launch form fields, validations, and consent controls. |
| `CITIZENS-PHASE-5D-PRIVACY-SECURITY-AND-DATA-RETENTION-1.0` | Specify privacy, security, retention, and deletion obligations. |
| `CITIZENS-PHASE-5E-LAUNCH-ADMIN-CONSOLE-SPECIFICATION-1.0` | Specify intake-and-review admin scope only for launch. |
| `CITIZENS-PHASE-5F-FUTURE-VOLUNTEER-COMPATIBILITY-AUDIT-1.0` | Prove launch schema reserves future volunteer needs without building them. |

---

## Phase 6 — Technical and Deployment Architecture

**Status:** PLANNED

### Purpose

Decide and document stack/architecture (when authorized to decide), GitHub→Netlify environment model, auth/admin boundary, testing/observability, and performance/SEO/analytics posture—still plans and ADRs, not installed apps.

### Inputs

- Phase 5 data/forms/admin specs
- ADR-002 high-level deployment model
- Testing, security, and deployment planning docs from Phase 0

### Outputs

- Accepted or ready-for-review ADRs for framework/db/auth as needed
- Environment and secrets plan
- Testing and observability architecture
- Performance/SEO/analytics plan
- Technical readiness audit

### Dependencies

- GitHub remote (Steve) for real deploy wiring later (does not block planning docs)
- Authentication decision for admin boundary
- H-drive cache rules remain binding

### Gate conditions

- Technical docs sufficient for Phase 7 gate audits
- No package installs under the guise of “scaffolding”
- Deployment return format and rollback plan present

### Prohibited work

- Creating Next.js/app projects or `package.json`
- Configuring fake Netlify application builds
- Storing secrets in the repository

### Validation requirements

- Technical readiness audit
- Deployment readiness documentation completeness
- Security boundary review for admin vs public

### Completion evidence

- `docs/10-technical-architecture/`, `docs/13-testing/`, `docs/14-deployment/` ready for gate
- Phase 6F technical readiness audit recorded

### Planned slices (Phase 6)

| Slice ID | One-line purpose |
|---|---|
| `CITIZENS-PHASE-6A-STACK-AND-ARCHITECTURE-DECISIONS-1.0` | Record stack and architecture ADRs with alternatives and consequences. |
| `CITIZENS-PHASE-6B-GITHUB-NETLIFY-AND-ENVIRONMENT-MODEL-1.0` | Specify GitHub→Netlify flow, envs, and secret handling. |
| `CITIZENS-PHASE-6C-AUTHENTICATION-SECURITY-AND-ADMIN-BOUNDARY-1.0` | Specify auth and public/admin security boundary. |
| `CITIZENS-PHASE-6D-TESTING-OBSERVABILITY-AND-ERROR-HANDLING-1.0` | Specify test strategy, observability, and error handling. |
| `CITIZENS-PHASE-6E-PERFORMANCE-SEO-AND-ANALYTICS-1.0` | Specify performance, SEO, and privacy-preserving analytics posture. |
| `CITIZENS-PHASE-6F-TECHNICAL-READINESS-AUDIT-1.0` | Audit technical docs for Phase 7 gate readiness. |

---

## Phase 7 — Documentation Gate Audit

**Status:** PLANNED
**Planned slice:** `CITIZENS-PHASE-7-DOCUMENTATION-GATE-AUDIT-1.0`

### Purpose

Audit the full Markdown blueprint for completeness, legal-research readiness, content coverage, IA/UX, forms/consent, data model, security/privacy, accessibility, deployment, H-drive compliance, scope control, and launch criteria. Implementation remains prohibited until PASS and Steve authorization.

### Inputs

- Complete docs from Phases 0–6
- Required audits under `docs/18-audits/`
- Registries and progress evidence

### Outputs

- Full gate audit package with PASS or FAIL
- Explicit implementation authorization record only on PASS + Steve
- Updated gate banners and `.project/DOCUMENTATION_GATE.json` only if authorized

### Dependencies

- Phases 1–6 completion evidence
- Steve availability for authorization on PASS

### Gate conditions

- All required pre-code audits executed
- Scope-control confirms no silent CRM expansion
- Legal pages not marked verified without claims evidence

### Prohibited work

- Starting application foundation during a FAIL
- Flipping gate banners without audit + Steve record
- Narrow “partial authorize” for convenience

### Validation requirements

- Documentation completeness audit
- Legal research readiness audit
- Content, route, form, data, security, a11y, deployment, H-drive, scope, launch audits

### Completion evidence

- Gate audit set under `docs/18-audits/`
- Steve authorization note in-repo when PASS
- Machine-readable gate state updated only then

**No code is authorized before Phase 7 passes.**

---

## Phase 8 — Application Foundation

**Status:** RESERVED (implementation phase)

### Purpose

After authorization, create the technical application foundation (framework project, baseline config, environments) strictly per accepted architecture docs.

### Inputs

- Phase 7 PASS + Steve authorization
- Phase 6 technical architecture
- H-drive tooling rules

### Outputs

- Authorized application scaffold under approved paths
- Baseline CI/deploy wiring per docs
- Updated implementation progress evidence

### Dependencies

- Gate PASS
- GitHub remote for normal deploy chain
- Accepted ADRs for stack/db as required

### Gate conditions

- Implementation authorization flag true
- Changes limited to foundation scope slice instructions

### Prohibited work

- Building full educational UX ahead of Phase 9 slices
- Adding deferred volunteer-management platform
- Writing project files to `C:\`

### Validation requirements

- Foundation builds per documented commands on H:
- No secrets committed
- H-drive compliance remains PASS

### Completion evidence

- Slice completion report for Phase 8 foundation
- Deploy pipeline smoke evidence if remote exists

---

## Phase 9 — Public Educational Experience

**Status:** RESERVED (implementation phase)

### Purpose

Implement landing, educational drilldowns, state case studies, Arkansas process pages, research library surfaces, and county network presentation per approved content and UX.

### Inputs

- Phase 8 foundation
- Accepted content/IA/design docs
- Verified claims for legal pages

### Outputs

- Public educational routes and components as authorized
- Citation rendering per trust patterns
- Mobile-first educational UX

### Dependencies

- Phase 8 complete
- Content freeze rules for legal pages as applicable

### Gate conditions

- Only verified or explicitly qualified claims rendered
- Routes match canonical sitemap

### Prohibited work

- Unverified legal assertions
- Public raw address exposure
- Fake supporter counters

### Validation requirements

- Content and citation tests
- Accessibility checks on educational templates
- Mobile layout checks

### Completion evidence

- Phase 9 slice reports and test evidence

---

## Phase 10 — Organizing Intake

**Status:** RESERVED (implementation phase)

### Purpose

Implement pledge, volunteer, leadership, town-hall, and legislative-action intake per form specs and consent rules.

### Inputs

- Form master specs
- Privacy/consent rules
- Spam/abuse plan

### Outputs

- Working intake flows with consent non-preselected
- Confirmation/error experiences
- Stored records per data model (authorized env)

### Dependencies

- Phase 9 or parallel authorization per slice plan
- Email/SMS decisions if those channels are in launch scope

### Gate conditions

- Pledge not presented as petition signature
- Consent recorded with purpose clarity

### Prohibited work

- Petition-circulation management
- Automated messaging beyond authorized scope
- Full volunteer CRM

### Validation requirements

- Form and data tests
- Consent and spam tests
- Privacy boundary tests

### Completion evidence

- Intake slice reports; UAT evidence

---

## Phase 11 — Basic Administrative Review

**Status:** RESERVED (implementation phase)

### Purpose

Implement secure basic record review, filtering, county coverage views, and exports within launch admin scope only.

### Inputs

- Launch admin specification
- Auth/security boundary
- Export/deletion workflows

### Outputs

- Admin review console for intake records
- Role-limited access
- Export/deletion tooling per policy

### Dependencies

- Authentication provider decision Accepted
- Phase 10 intake producing records in non-prod/prod as authorized

### Gate conditions

- Admin not publicly reachable
- Least-privilege roles enforced

### Prohibited work

- Field organizing turf tools
- Full volunteer management
- Unaudited bulk messaging

### Validation requirements

- Security tests for admin boundary
- Export/deletion workflow tests

### Completion evidence

- Admin slice completion and security test logs

---

## Phase 12 — Launch Hardening

**Status:** RESERVED (implementation phase)

### Purpose

Hardening pass: content/legal spot checks, accessibility, security, mobile, performance, and deployment verification before production cutover.

### Inputs

- Implemented site from Phases 8–11
- Launch checklist and legal verification gate
- Test plans

### Outputs

- Hardening fixes
- Go/no-go evidence pack
- Content freeze observance record

### Dependencies

- Soft-launch plan
- Domain/DNS readiness as applicable

### Gate conditions

- Critical defects closed or explicitly accepted by Steve
- Legal verification gate status recorded

### Prohibited work

- Large new feature inserts under “hardening”
- Scope expansion into future roadmaps

### Validation requirements

- Full relevant test suites
- Deployment verification on Netlify via GitHub

### Completion evidence

- Hardening report; launch readiness percentage evidence-based update

---

## Phase 13 — Production Launch

**Status:** RESERVED (implementation phase)

### Purpose

Deploy production, verify, document the launch baseline, and freeze the launch configuration set.

### Inputs

- Phase 12 go decision
- Domain/DNS and Netlify production config
- Launch operations checklist

### Outputs

- Production deployment evidence
- Launch baseline freeze record
- Public site serving authorized content

### Dependencies

- GitHub remote and Netlify site connection
- Steve account-level secrets/domain actions as required

### Gate conditions

- Launch checklist complete or waived with Steve record
- Monitoring/error handling baseline live

### Prohibited work

- Silent post-launch feature expansion in the same slice
- Representing docs-only deploys as application launch (historical Phase 0 rule remains instructive)

### Validation requirements

- Production smoke tests
- Form submission path verified in production with test policy
- Rollback plan validated as operable

### Completion evidence

- Production deploy URLs, commit SHAs, launch report

---

## Phase 14 — Post-Launch Review

**Status:** RESERVED (observation and planning)

### Purpose

Observe errors, feedback, form completion, and priorities; plan next authorized work without immediately expanding into the full volunteer-management platform.

### Inputs

- Production telemetry and feedback
- Launch baseline
- Future-expansion register

### Outputs

- Observation notes and prioritized backlog recommendations
- Risk updates
- Explicit non-expansion confirmations unless Steve authorizes new scope

### Dependencies

- Phase 13 launch baseline
- Privacy-preserving analytics posture if enabled

### Gate conditions

- Observation does not itself authorize CRM build
- Changes follow change-control protocol

### Prohibited work

- Quietly implementing Future Phases 1–6 volunteer platform features
- Altering legal claims without research/change control

### Validation requirements

- Observation report references evidence
- Scope-control check against future-expansion docs

### Completion evidence

- Post-launch observation plan execution notes
- Updated OPEN_QUESTIONS / RISK_REGISTER as needed

---

## Cross-phase rules

| Rule | Binding effect |
|---|---|
| Documentation before code | Phases −1–7 produce Markdown control system; code only after Phase 7 PASS + Steve |
| H-drive only | All project-controlled artifacts under `H:\citizens` |
| Scope boundary | Full volunteer CRM, field organizing, petition circulation management deferred |
| Legal accuracy over speed | Timeline pressure must not override primary-source verification |
| Gate banners | Remain CLOSED / NOT AUTHORIZED until Phase 7 PASS package exists |

---

## Related documents

- `BUILD_QUEUE.md` — active/next/queued slices
- `DOCUMENTATION_REGISTRY.md` — document inventory
- `DECISION_REGISTER.md` — ADR tracker
- `docs/00-governance/DOCUMENTATION_GATE.md`
- `MASTER_BUILD_PLAN.md`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
