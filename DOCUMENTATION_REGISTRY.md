# Documentation Registry

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

**Project:** Citizens
**Canonical root:** `H:\citizens`
**Document role:** Canonical inventory of required documentation
**Last updated:** 2026-07-27

**Status vocabulary:** `not_started` · `planned` · `in_progress` · `ready_for_review` · `accepted` · `superseded` · `blocked` · `not_applicable`

**Source-of-truth levels:** `binding` · `operating` · `planning` · `evidence` · `machine` · `legacy`

**Phase 0 convention:** Phase −1 governance already on disk → `accepted`. Phase 0 root registers and §12 domain planning paths → `in_progress`. Future slice outputs not yet specified as Phase 0 files remain `planned` only when listed as later deliverables outside §12.

**Required before code:** `yes` means the documentation gate expects this class of artifact before Phase 8.

---

## How to use this registry

| Question | How to answer |
|---|---|
| What exists? | Rows with status `accepted` or `in_progress` and path on disk |
| What is missing? | `planned` / `not_started` or validator miss |
| What must be accepted before code? | `Required before code` = yes, then drive to `accepted` (or audit PASS covering it) |
| Legal verification needed? | `Legal review required` = yes |
| Steve decision needed? | `Steve decision required` = yes |
| Which file is canonical? | Prefer non-legacy paths; see ADR index for decision bodies |

---

## A. Root orientation and operating dashboards

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-ROOT-001 | `START_HERE.md` | root | Operator entry and reading order | yes | accepted | Governance set | no | no | 2026-07-27 | operating |
| DOC-ROOT-002 | `README.md` | root | Repository orientation | yes | accepted | START_HERE | no | no | 2026-07-27 | operating |
| DOC-ROOT-003 | `MASTER_BUILD_PLAN.md` | root | Governing build outline | yes | accepted | Charter, gate | no | no | 2026-07-27 | binding |
| DOC-ROOT-004 | `PROJECT_STATUS.md` | root | Live phase/slice/progress | yes | in_progress | BUILD_STATE | no | no | 2026-07-27 | operating |
| DOC-ROOT-005 | `CHANGELOG.md` | root | Chronological change log | yes | accepted | Commits | no | no | 2026-07-27 | operating |
| DOC-ROOT-006 | `PHASE_ROADMAP.md` | root | Phase −1–14 roadmap and slice map | yes | in_progress | MASTER_BUILD_PLAN | no | no | 2026-07-27 | operating |
| DOC-ROOT-007 | `DOCUMENTATION_REGISTRY.md` | root | This inventory | yes | in_progress | All domains | no | no | 2026-07-27 | operating |
| DOC-ROOT-008 | `BUILD_QUEUE.md` | root | Active/next/queued slices | yes | in_progress | PHASE_ROADMAP | no | no | 2026-07-27 | operating |
| DOC-ROOT-009 | `DECISION_REGISTER.md` | root | ADR-001–024 tracker | yes | in_progress | docs/17-decisions | no | yes | 2026-07-27 | operating |
| DOC-ROOT-010 | `DEPENDENCY_REGISTER.md` | root | Planning dependencies | yes | in_progress | Roadmap, research | no | no | 2026-07-27 | operating |
| DOC-ROOT-011 | `RISK_REGISTER.md` | root | Risk log | yes | in_progress | Scope, legal | yes | no | 2026-07-27 | operating |
| DOC-ROOT-012 | `OPEN_QUESTIONS.md` | root | Open question backlog | yes | in_progress | Steve/legal/tech | no | yes | 2026-07-27 | operating |
| DOC-ROOT-013 | `CONTENT_STATUS.md` | root | Page-family content dashboard | yes | in_progress | Research, content matrix | yes | no | 2026-07-27 | operating |
| DOC-ROOT-014 | `RESEARCH_STATUS.md` | root | Phase 1 research dashboard | yes | in_progress | Research specs | yes | no | 2026-07-27 | operating |
| DOC-ROOT-015 | `LAUNCH_READINESS.md` | root | Launch readiness percentages | yes | in_progress | All domains | no | no | 2026-07-27 | operating |

---

## B. Governance (Phase −1)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-GOV-000 | `docs/00-governance/README.md` | governance | Governance folder index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-GOV-001 | `docs/00-governance/PROJECT_CHARTER.md` | governance | Mission, audience, authority | yes | accepted | Steve direction | no | yes | 2026-07-27 | binding |
| DOC-GOV-002 | `docs/00-governance/DOCUMENTATION_GATE.md` | governance | Pre-code gate rules and audits | yes | accepted | Charter | no | yes | 2026-07-27 | binding |
| DOC-GOV-003 | `docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md` | governance | H-drive-only operating rules | yes | accepted | ADR-001 | no | yes | 2026-07-27 | binding |
| DOC-GOV-004 | `docs/00-governance/ERNIE_BURT_STEVE_PROTOCOL.md` | governance | Roles and handoff rules | yes | accepted | Charter | no | no | 2026-07-27 | binding |
| DOC-GOV-005 | `docs/00-governance/SCOPE_BOUNDARIES.md` | governance | Launch vs deferred scope | yes | accepted | Charter | no | yes | 2026-07-27 | binding |
| DOC-GOV-006 | `docs/00-governance/GIT_AND_DEPLOYMENT_PROTOCOL.md` | governance | Git and deploy discipline | yes | accepted | ADR-002 | no | no | 2026-07-27 | binding |
| DOC-GOV-007 | `docs/00-governance/SOURCE_OF_TRUTH_HIERARCHY.md` | governance | Document precedence | yes | accepted | Gate | no | no | 2026-07-27 | binding |
| DOC-GOV-008 | `docs/00-governance/CHANGE_CONTROL_PROTOCOL.md` | governance | How scope/decisions change | yes | accepted | Ernie/Burt/Steve | no | yes | 2026-07-27 | binding |
| DOC-GOV-009 | `docs/00-governance/CURSOR_RETURN_PROTOCOL.md` | governance | Burt return format | yes | accepted | Ernie/Burt protocol | no | no | 2026-07-27 | binding |
| DOC-GOV-010 | `docs/00-governance/DEFINITION_OF_DONE.md` | governance | Done criteria by work type | yes | accepted | Gate | no | no | 2026-07-27 | binding |
| DOC-GOV-011 | `docs/00-governance/FAILURE_AND_RECOVERY_PROTOCOL.md` | governance | Failure handling | yes | accepted | Git protocol | no | no | 2026-07-27 | binding |

---

## C. Vision (`docs/01-vision`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-VIS-000 | `docs/01-vision/README.md` | vision | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-VIS-001 | `docs/01-vision/WHY_HOW_WHAT.md` | vision | Why/How/What planning narrative | yes | in_progress | Charter | no | no | 2026-07-27 | planning |
| DOC-VIS-002 | `docs/01-vision/MOVEMENT_NARRATIVE.md` | vision | Movement story constraints | yes | in_progress | Guardrails | no | no | 2026-07-27 | planning |
| DOC-VIS-003 | `docs/01-vision/AUDIENCE_PROFILES.md` | vision | Audience segments | yes | in_progress | Charter | no | no | 2026-07-27 | planning |
| DOC-VIS-004 | `docs/01-vision/MESSAGE_GUARDRAILS.md` | vision | Anti-misstatement messaging rules | yes | in_progress | Legal risks | yes | no | 2026-07-27 | planning |
| DOC-VIS-005 | `docs/01-vision/SUCCESS_METRICS.md` | vision | Success metrics (non-vanity) | yes | in_progress | Trust commitments | no | yes | 2026-07-27 | planning |
| DOC-VIS-006 | `docs/01-vision/PUBLIC_TRUST_COMMITMENTS.md` | vision | Public trust promises | yes | in_progress | Scope | no | yes | 2026-07-27 | planning |

---

## D. Research (`docs/02-research`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-RES-000 | `docs/02-research/README.md` | research | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-RES-001 | `docs/02-research/MASTER_RESEARCH_PLAN.md` | research | Overall research plan | yes | in_progress | Phase roadmap | yes | no | 2026-07-27 | planning |
| DOC-RES-002 | `docs/02-research/SOURCE_HIERARCHY.md` | research | Primary vs secondary authority | yes | in_progress | Citation standard | yes | no | 2026-07-27 | planning |
| DOC-RES-003 | `docs/02-research/LEGAL_CLAIMS_REGISTER_SPEC.md` | research | Claims register structure | yes | in_progress | Source hierarchy | yes | no | 2026-07-27 | planning |
| DOC-RES-004 | `docs/02-research/CITATION_STANDARD.md` | research | How citations must be recorded | yes | in_progress | Source hierarchy | yes | no | 2026-07-27 | planning |
| DOC-RES-005 | `docs/02-research/ARKANSAS_LAW_VERIFICATION_CHECKLIST.md` | research | Arkansas verification checklist | yes | in_progress | DEP-001 | yes | no | 2026-07-27 | planning |
| DOC-RES-006 | `docs/02-research/HAWAII_CASE_STUDY_RESEARCH_SPEC.md` | research | Hawaii research spec | yes | in_progress | DEP-003 | yes | no | 2026-07-27 | planning |
| DOC-RES-007 | `docs/02-research/MONTANA_CASE_STUDY_RESEARCH_SPEC.md` | research | Montana research spec | yes | in_progress | DEP-004 | yes | no | 2026-07-27 | planning |
| DOC-RES-008 | `docs/02-research/CITIZENS_UNITED_RESEARCH_SPEC.md` | research | CU primary research spec | yes | in_progress | 1A slice | yes | no | 2026-07-27 | planning |
| DOC-RES-009 | `docs/02-research/RESEARCH_COMPLETION_STANDARD.md` | research | Definition of research done | yes | in_progress | Claims spec | yes | no | 2026-07-27 | planning |
| DOC-RES-010 | `research/README.md` | research | Research tree orientation | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-RES-011 | `research/primary-sources/README.md` | research | Primary source staging | yes | accepted | Source hierarchy | yes | no | 2026-07-27 | operating |
| DOC-RES-012 | `research/secondary-sources/README.md` | research | Secondary source staging | yes | accepted | Source hierarchy | yes | no | 2026-07-27 | operating |
| DOC-RES-013 | `research/federal/README.md` | research | Federal research folder | yes | accepted | 1A/1E | yes | no | 2026-07-27 | operating |
| DOC-RES-014 | `research/arkansas/README.md` | research | Arkansas research folder | yes | accepted | 1B | yes | no | 2026-07-27 | operating |
| DOC-RES-015 | `research/hawaii/README.md` | research | Hawaii research folder | yes | accepted | 1C | yes | no | 2026-07-27 | operating |
| DOC-RES-016 | `research/montana/README.md` | research | Montana research folder | yes | accepted | 1D | yes | no | 2026-07-27 | operating |
| DOC-RES-017 | `research/citation-ledger/README.md` | research | Citation ledger staging | yes | accepted | Citation standard | yes | no | 2026-07-27 | operating |

---

## E. Content (`docs/03-content`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-CNT-000 | `docs/03-content/README.md` | content | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-CNT-001 | `docs/03-content/MASTER_CONTENT_MATRIX_SPEC.md` | content | Content matrix specification | yes | in_progress | Research claims | yes | no | 2026-07-27 | planning |
| DOC-CNT-002 | `docs/03-content/LANDING_PAGE_BLUEPRINT.md` | content | Landing blueprint | yes | in_progress | Vision, CTAs | yes | no | 2026-07-27 | planning |
| DOC-CNT-003 | `docs/03-content/DRILLDOWN_PAGE_TEMPLATE.md` | content | Drilldown page template | yes | in_progress | Matrix | yes | no | 2026-07-27 | planning |
| DOC-CNT-004 | `docs/03-content/CTA_LIBRARY_PLAN.md` | content | CTA library plan | yes | in_progress | Forms plan | no | no | 2026-07-27 | planning |
| DOC-CNT-005 | `docs/03-content/PLAIN_LANGUAGE_STANDARD.md` | content | Plain-language rules | yes | in_progress | A11y | no | no | 2026-07-27 | planning |
| DOC-CNT-006 | `docs/03-content/FAQ_AND_GLOSSARY_PLAN.md` | content | FAQ and glossary plan | yes | in_progress | Research terms | yes | no | 2026-07-27 | planning |
| DOC-CNT-007 | `docs/03-content/CONTENT_REVIEW_WORKFLOW.md` | content | Content review workflow | yes | in_progress | Legal alignment | yes | no | 2026-07-27 | planning |

---

## F. Information architecture (`docs/04-information-architecture`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-IA-000 | `docs/04-information-architecture/README.md` | ia | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-IA-001 | `docs/04-information-architecture/PROVISIONAL_SITE_MAP.md` | ia | Provisional sitemap (until Phase 3) | yes | in_progress | Content families | no | no | 2026-07-27 | planning |
| DOC-IA-002 | `docs/04-information-architecture/NAVIGATION_MODEL.md` | ia | Navigation model | yes | in_progress | Sitemap | no | no | 2026-07-27 | planning |
| DOC-IA-003 | `docs/04-information-architecture/DRILLDOWN_PATTERN.md` | ia | Drilldown IA pattern | yes | in_progress | Content template | no | no | 2026-07-27 | planning |
| DOC-IA-004 | `docs/04-information-architecture/URL_STANDARD.md` | ia | URL naming standard | yes | in_progress | Sitemap | no | no | 2026-07-27 | planning |
| DOC-IA-005 | `docs/04-information-architecture/RELATED_CONTENT_MODEL.md` | ia | Related-content linking | yes | in_progress | Matrix | no | no | 2026-07-27 | planning |
| DOC-IA-006 | `docs/04-information-architecture/SEARCH_AND_DISCOVERY_PLAN.md` | ia | Search/discovery plan | yes | in_progress | ADR-019 | no | no | 2026-07-27 | planning |

---

## G. User experience (`docs/05-user-experience`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-UX-000 | `docs/05-user-experience/README.md` | ux | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-UX-001 | `docs/05-user-experience/USER_JOURNEYS.md` | ux | Primary user journeys | yes | in_progress | Audience profiles | no | no | 2026-07-27 | planning |
| DOC-UX-002 | `docs/05-user-experience/MOBILE_FIRST_REQUIREMENTS.md` | ux | Mobile-first requirements | yes | in_progress | A11y | no | no | 2026-07-27 | planning |
| DOC-UX-003 | `docs/05-user-experience/FORM_EXPERIENCE.md` | ux | Form UX rules | yes | in_progress | Form specs | no | no | 2026-07-27 | planning |
| DOC-UX-004 | `docs/05-user-experience/CONVERSION_WITHOUT_MANIPULATION.md` | ux | Ethical conversion rules | yes | in_progress | Trust commitments | no | no | 2026-07-27 | planning |
| DOC-UX-005 | `docs/05-user-experience/ERROR_AND_CONFIRMATION_EXPERIENCE.md` | ux | Error and confirmation UX | yes | in_progress | Forms | no | no | 2026-07-27 | planning |
| DOC-UX-006 | `docs/05-user-experience/COUNTY_NETWORK_EXPERIENCE.md` | ux | County network UX | yes | in_progress | ADR-013 | yes | yes | 2026-07-27 | planning |

---

## H. Design system (`docs/06-design-system`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-DES-000 | `docs/06-design-system/README.md` | design | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-DES-001 | `docs/06-design-system/VISUAL_DIRECTION.md` | design | Visual direction | yes | in_progress | Brand questions | no | yes | 2026-07-27 | planning |
| DOC-DES-002 | `docs/06-design-system/DESIGN_TOKEN_PLAN.md` | design | Token plan | yes | in_progress | Visual direction | no | no | 2026-07-27 | planning |
| DOC-DES-003 | `docs/06-design-system/COMPONENT_INVENTORY.md` | design | Component inventory | yes | in_progress | UX wireframes | no | no | 2026-07-27 | planning |
| DOC-DES-004 | `docs/06-design-system/COMPONENT_STATE_MATRIX.md` | design | Component states | yes | in_progress | Inventory | no | no | 2026-07-27 | planning |
| DOC-DES-005 | `docs/06-design-system/TRUST_PATTERN_LIBRARY.md` | design | Trust/citation display patterns | yes | in_progress | Citation model | yes | no | 2026-07-27 | planning |
| DOC-DES-006 | `docs/06-design-system/RESPONSIVE_DESIGN_REQUIREMENTS.md` | design | Responsive requirements | yes | in_progress | Mobile-first | no | no | 2026-07-27 | planning |

---

## I. Data (`docs/07-data`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-DATA-000 | `docs/07-data/README.md` | data | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-DATA-001 | `docs/07-data/DATA_STRATEGY.md` | data | Data strategy | yes | in_progress | Scope | no | no | 2026-07-27 | planning |
| DOC-DATA-002 | `docs/07-data/CONCEPTUAL_ENTITY_MODEL.md` | data | Conceptual entities | yes | in_progress | Strategy | no | no | 2026-07-27 | planning |
| DOC-DATA-003 | `docs/07-data/PERSON_IDENTITY_AND_DEDUPLICATION.md` | data | Identity and dedup | yes | in_progress | Entity model | no | no | 2026-07-27 | planning |
| DOC-DATA-004 | `docs/07-data/COUNTY_AND_GEOGRAPHY_MODEL.md` | data | County/geography model | yes | in_progress | Public/private boundary | yes | no | 2026-07-27 | planning |
| DOC-DATA-005 | `docs/07-data/FUTURE_COMPATIBILITY.md` | data | Future volunteer compatibility | yes | in_progress | Future expansion | no | no | 2026-07-27 | planning |
| DOC-DATA-006 | `docs/07-data/DATA_RETENTION_AND_DELETION.md` | data | Retention and deletion | yes | in_progress | Privacy model | yes | yes | 2026-07-27 | planning |
| DOC-DATA-007 | `docs/07-data/PUBLIC_PRIVATE_DATA_BOUNDARY.md` | data | Public vs private data | yes | in_progress | ADR-013 | yes | yes | 2026-07-27 | planning |

---

## J. Forms (`docs/08-forms`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-FORM-000 | `docs/08-forms/README.md` | forms | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-FORM-001 | `docs/08-forms/FORM_MASTER_SPECIFICATION.md` | forms | Master form specification | yes | in_progress | Privacy, UX | yes | no | 2026-07-27 | planning |
| DOC-FORM-002 | `docs/08-forms/JOIN_NETWORK_FORM_SPEC.md` | forms | Join-network fields | yes | in_progress | Master spec | yes | no | 2026-07-27 | planning |
| DOC-FORM-003 | `docs/08-forms/PLEDGE_FORM_SPEC.md` | forms | Pledge form fields | yes | in_progress | Pledge≠petition | yes | yes | 2026-07-27 | planning |
| DOC-FORM-004 | `docs/08-forms/VOLUNTEER_FORM_SPEC.md` | forms | Volunteer form fields | yes | in_progress | Master spec | yes | no | 2026-07-27 | planning |
| DOC-FORM-005 | `docs/08-forms/LEADERSHIP_FORM_SPEC.md` | forms | Leadership form fields | yes | in_progress | OQ-S-008 | yes | yes | 2026-07-27 | planning |
| DOC-FORM-006 | `docs/08-forms/TOWN_HALL_FORM_SPEC.md` | forms | Town-hall interest fields | yes | in_progress | OQ-S-011 | no | yes | 2026-07-27 | planning |
| DOC-FORM-007 | `docs/08-forms/LEGISLATIVE_ACTION_REPORT_FORM_SPEC.md` | forms | Legislative action report fields | yes | in_progress | Master spec | no | no | 2026-07-27 | planning |
| DOC-FORM-008 | `docs/08-forms/CONSENT_LANGUAGE_PLAN.md` | forms | Consent language plan | yes | in_progress | DEP-005 | yes | yes | 2026-07-27 | planning |
| DOC-FORM-009 | `docs/08-forms/FORM_SECURITY_AND_SPAM_PLAN.md` | forms | Spam/abuse plan | yes | in_progress | ADR-022 | no | no | 2026-07-27 | planning |

---

## K. Admin (`docs/09-admin`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-ADM-000 | `docs/09-admin/README.md` | admin | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-ADM-001 | `docs/09-admin/LAUNCH_ADMIN_SCOPE.md` | admin | Launch admin scope only | yes | in_progress | Scope boundaries | no | yes | 2026-07-27 | planning |
| DOC-ADM-002 | `docs/09-admin/ADMIN_USER_JOURNEYS.md` | admin | Admin journeys | yes | in_progress | Launch scope | no | no | 2026-07-27 | planning |
| DOC-ADM-003 | `docs/09-admin/ROLE_MODEL_PLAN.md` | admin | Roles/permissions plan | yes | in_progress | ADR-006 | no | yes | 2026-07-27 | planning |
| DOC-ADM-004 | `docs/09-admin/RECORD_REVIEW_WORKFLOW.md` | admin | Intake review workflow | yes | in_progress | Forms/data | yes | no | 2026-07-27 | planning |
| DOC-ADM-005 | `docs/09-admin/EXPORT_AND_DELETION_WORKFLOW.md` | admin | Export/deletion workflow | yes | in_progress | ADR-023 | yes | yes | 2026-07-27 | planning |
| DOC-ADM-006 | `docs/09-admin/FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md` | admin | Boundary vs future CRM | yes | in_progress | Future expansion | no | no | 2026-07-27 | planning |

---

## L. Technical architecture (`docs/10-technical-architecture`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-TECH-000 | `docs/10-technical-architecture/README.md` | technical | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-TECH-001 | `docs/10-technical-architecture/STACK_DECISION_FRAMEWORK.md` | technical | How stack will be chosen | yes | in_progress | ADR-003+ | no | yes | 2026-07-27 | planning |
| DOC-TECH-002 | `docs/10-technical-architecture/SYSTEM_CONTEXT.md` | technical | System context diagram/narrative | yes | in_progress | Data/forms | no | no | 2026-07-27 | planning |
| DOC-TECH-003 | `docs/10-technical-architecture/ENVIRONMENT_MODEL.md` | technical | Environments and promotion | yes | in_progress | ADR-002 | no | no | 2026-07-27 | planning |
| DOC-TECH-004 | `docs/10-technical-architecture/ERROR_HANDLING.md` | technical | Error handling approach | yes | in_progress | ADR-018 | no | no | 2026-07-27 | planning |
| DOC-TECH-005 | `docs/10-technical-architecture/ANALYTICS_PLAN.md` | technical | Analytics posture | yes | in_progress | ADR-010 | yes | yes | 2026-07-27 | planning |
| DOC-TECH-006 | `docs/10-technical-architecture/CONTENT_STORAGE_PLAN.md` | technical | Content storage posture | yes | in_progress | ADR-020 | no | no | 2026-07-27 | planning |
| DOC-TECH-007 | `docs/10-technical-architecture/INTEGRATION_BOUNDARIES.md` | technical | External integration boundaries | yes | in_progress | Scope | no | no | 2026-07-27 | planning |

---

## M. Security and privacy (`docs/11-security-privacy`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-SEC-000 | `docs/11-security-privacy/README.md` | security-privacy | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-SEC-001 | `docs/11-security-privacy/THREAT_MODEL.md` | security-privacy | Threat model | yes | in_progress | System context | no | no | 2026-07-27 | planning |
| DOC-SEC-002 | `docs/11-security-privacy/PRIVACY_MODEL.md` | security-privacy | Privacy model | yes | in_progress | ADR-014 | yes | yes | 2026-07-27 | planning |
| DOC-SEC-003 | `docs/11-security-privacy/PUBLIC_PRIVATE_DATA_BOUNDARY.md` | security-privacy | Security view of data boundary | yes | in_progress | Data boundary | yes | yes | 2026-07-27 | planning |
| DOC-SEC-004 | `docs/11-security-privacy/ADMIN_ACCESS_SECURITY.md` | security-privacy | Admin access security | yes | in_progress | ADR-006 | no | yes | 2026-07-27 | planning |
| DOC-SEC-005 | `docs/11-security-privacy/CONSENT_AND_COMMUNICATION_RULES.md` | security-privacy | Consent and comms rules | yes | in_progress | ADR-009 | yes | yes | 2026-07-27 | planning |
| DOC-SEC-006 | `docs/11-security-privacy/INCIDENT_RESPONSE_PLAN.md` | security-privacy | Incident response | yes | in_progress | Threat model | yes | yes | 2026-07-27 | planning |

---

## N. Accessibility (`docs/12-accessibility`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-A11Y-000 | `docs/12-accessibility/README.md` | accessibility | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-A11Y-001 | `docs/12-accessibility/ACCESSIBILITY_STANDARD.md` | accessibility | WCAG 2.2 AA standard | yes | in_progress | Gate | no | no | 2026-07-27 | planning |
| DOC-A11Y-002 | `docs/12-accessibility/CONTENT_ACCESSIBILITY_RULES.md` | accessibility | Content a11y rules | yes | in_progress | Plain language | no | no | 2026-07-27 | planning |
| DOC-A11Y-003 | `docs/12-accessibility/FORM_ACCESSIBILITY_RULES.md` | accessibility | Form a11y rules | yes | in_progress | Form UX | no | no | 2026-07-27 | planning |
| DOC-A11Y-004 | `docs/12-accessibility/MAP_AND_DATA_ALTERNATIVES.md` | accessibility | Non-visual alternatives for maps/data | yes | in_progress | County UX | no | no | 2026-07-27 | planning |
| DOC-A11Y-005 | `docs/12-accessibility/ACCESSIBILITY_ACCEPTANCE_CHECKLIST.md` | accessibility | Acceptance checklist | yes | in_progress | Standard | no | no | 2026-07-27 | planning |

---

## O. Testing (`docs/13-testing`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-TEST-000 | `docs/13-testing/README.md` | testing | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-TEST-001 | `docs/13-testing/MASTER_TEST_PLAN.md` | testing | Master test plan | yes | in_progress | ADR-017 | no | no | 2026-07-27 | planning |
| DOC-TEST-002 | `docs/13-testing/USER_ACCEPTANCE_TESTS.md` | testing | UAT catalog | yes | in_progress | Journeys | no | no | 2026-07-27 | planning |
| DOC-TEST-003 | `docs/13-testing/CONTENT_AND_CITATION_TESTS.md` | testing | Content/citation tests | yes | in_progress | Claims register | yes | no | 2026-07-27 | planning |
| DOC-TEST-004 | `docs/13-testing/FORM_AND_DATA_TESTS.md` | testing | Form/data tests | yes | in_progress | Form specs | yes | no | 2026-07-27 | planning |
| DOC-TEST-005 | `docs/13-testing/ACCESSIBILITY_TESTS.md` | testing | Accessibility tests | yes | in_progress | A11y checklist | no | no | 2026-07-27 | planning |
| DOC-TEST-006 | `docs/13-testing/SECURITY_TESTS.md` | testing | Security tests | yes | in_progress | Threat model | no | no | 2026-07-27 | planning |
| DOC-TEST-007 | `docs/13-testing/H_DRIVE_COMPLIANCE_TEST.md` | testing | H-drive compliance tests | yes | in_progress | H-drive protocol | no | no | 2026-07-27 | planning |

---

## P. Deployment (`docs/14-deployment`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-DEP-000 | `docs/14-deployment/README.md` | deployment | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-DEP-001 | `docs/14-deployment/GITHUB_SETUP.md` | deployment | GitHub setup instructions for Burt/Steve split | yes | in_progress | ADR-002 | no | yes | 2026-07-27 | planning |
| DOC-DEP-002 | `docs/14-deployment/NETLIFY_SETUP.md` | deployment | Netlify setup plan | yes | in_progress | GitHub setup | no | yes | 2026-07-27 | planning |
| DOC-DEP-003 | `docs/14-deployment/ENVIRONMENT_VARIABLE_PLAN.md` | deployment | Env var plan (no secrets in git) | yes | in_progress | Environment model | no | yes | 2026-07-27 | planning |
| DOC-DEP-004 | `docs/14-deployment/DEPLOYMENT_RETURN_FORMAT.md` | deployment | Deploy return format | yes | accepted | Cursor return protocol | no | no | 2026-07-27 | binding |
| DOC-DEP-005 | `docs/14-deployment/ROLLBACK_PLAN.md` | deployment | Rollback plan | yes | in_progress | Netlify/GitHub | no | no | 2026-07-27 | planning |
| DOC-DEP-006 | `docs/14-deployment/DOMAIN_AND_DNS_PLAN.md` | deployment | Domain/DNS plan | yes | in_progress | ADR-024 | no | yes | 2026-07-27 | planning |

---

## Q. Launch (`docs/15-launch`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-LNCH-000 | `docs/15-launch/README.md` | launch | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-LNCH-001 | `docs/15-launch/LAUNCH_CHECKLIST.md` | launch | Launch checklist | yes | in_progress | All domains | yes | yes | 2026-07-27 | planning |
| DOC-LNCH-002 | `docs/15-launch/24_HOUR_SPRINT_PLAN.md` | launch | Disciplined sprint plan | yes | in_progress | Scope | no | no | 2026-07-27 | planning |
| DOC-LNCH-003 | `docs/15-launch/LAUNCH_CONTENT_FREEZE.md` | launch | Content freeze rules | yes | in_progress | Legal gate | yes | yes | 2026-07-27 | planning |
| DOC-LNCH-004 | `docs/15-launch/LEGAL_VERIFICATION_GATE.md` | launch | Legal verification gate | yes | in_progress | Claims register | yes | yes | 2026-07-27 | planning |
| DOC-LNCH-005 | `docs/15-launch/SOFT_LAUNCH_PLAN.md` | launch | Soft-launch plan | yes | in_progress | Checklist | no | yes | 2026-07-27 | planning |
| DOC-LNCH-006 | `docs/15-launch/POST_LAUNCH_OBSERVATION_PLAN.md` | launch | Post-launch observation | yes | in_progress | Phase 14 | no | no | 2026-07-27 | planning |

---

## R. Future expansion (`docs/16-future-expansion`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-FUT-000 | `docs/16-future-expansion/README.md` | future | Domain index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-FUT-001 | `docs/16-future-expansion/VOLUNTEER_MANAGEMENT_ROADMAP.md` | future | Deferred volunteer CRM roadmap | yes | in_progress | Scope boundaries | no | yes | 2026-07-27 | planning |
| DOC-FUT-002 | `docs/16-future-expansion/FIELD_ORGANIZING_ROADMAP.md` | future | Deferred field organizing | yes | in_progress | Scope | no | yes | 2026-07-27 | planning |
| DOC-FUT-003 | `docs/16-future-expansion/REFERENDUM_READINESS_ROADMAP.md` | future | Deferred referendum ops | yes | in_progress | Legal research | yes | yes | 2026-07-27 | planning |
| DOC-FUT-004 | `docs/16-future-expansion/LEGISLATIVE_ACTION_NETWORK_ROADMAP.md` | future | Deferred legislative network | yes | in_progress | Scope | no | yes | 2026-07-27 | planning |
| DOC-FUT-005 | `docs/16-future-expansion/TRAINING_AND_TOWN_HALL_ROADMAP.md` | future | Deferred training/town halls platform | yes | in_progress | Scope | no | yes | 2026-07-27 | planning |
| DOC-FUT-006 | `docs/16-future-expansion/FUTURE_FEATURE_REGISTER.md` | future | Future feature register | yes | in_progress | All future docs | no | yes | 2026-07-27 | planning |

**Note:** Every future-expansion document must state capabilities are **not authorized for launch implementation**.

---

## S. Decisions, audits, handoffs

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-ADR-000 | `docs/17-decisions/README.md` | decisions | Decisions folder index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-ADR-001 | `docs/17-decisions/ADR_INDEX.md` | decisions | ADR index | yes | accepted | Register | no | no | 2026-07-27 | operating |
| DOC-ADR-002 | `docs/17-decisions/ADR_TEMPLATE.md` | decisions | ADR template | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-ADR-003 | `docs/17-decisions/ADR-001-h-drive-only-workspace.md` | decisions | ADR-001 body | yes | accepted | H-drive protocol | no | yes | 2026-07-27 | binding |
| DOC-ADR-004 | `docs/17-decisions/ADR-002-github-netlify-deployment.md` | decisions | ADR-002 body | yes | accepted | Deploy protocol | no | yes | 2026-07-27 | binding |
| DOC-ADR-LEG-001 | `docs/17-decisions/ADR-001-project-root-and-h-drive-only.md` | decisions | Legacy duplicate ADR-001 | no | superseded | Canonical ADR-001 | no | no | 2026-07-27 | legacy |
| DOC-ADR-LEG-002 | `docs/17-decisions/ADR-013-git-and-netlify-deployment.md` | decisions | Legacy misnumbered deploy ADR | no | superseded | Canonical ADR-002 | no | no | 2026-07-27 | legacy |
| DOC-AUD-000 | `docs/18-audits/README.md` | audits | Audits folder index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-AUD-001 | `docs/18-audits/AUDIT_INDEX.md` | audits | Audit index | yes | accepted | Gate | no | no | 2026-07-27 | operating |
| DOC-AUD-002 | `docs/18-audits/AUDIT_TEMPLATE.md` | audits | Audit template | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-AUD-003 | `docs/18-audits/DOCUMENTATION_COMPLETENESS_AUDIT.md` | audits | Pre-code completeness audit | yes | planned | Phase 7 | no | yes | none | evidence |
| DOC-AUD-004 | `docs/18-audits/LEGAL_RESEARCH_READINESS_AUDIT.md` | audits | Legal research readiness audit | yes | planned | Phase 1F/7 | yes | yes | none | evidence |
| DOC-AUD-005 | `docs/18-audits/CONTENT_COVERAGE_AUDIT.md` | audits | Content coverage audit | yes | planned | Phase 2F/7 | yes | no | none | evidence |
| DOC-AUD-006 | `docs/18-audits/ROUTE_AND_NAVIGATION_AUDIT.md` | audits | Route/nav audit | yes | planned | Phase 3/7 | no | no | none | evidence |
| DOC-AUD-007 | `docs/18-audits/FORM_AND_CONSENT_AUDIT.md` | audits | Form/consent audit | yes | planned | Phase 5/7 | yes | no | none | evidence |
| DOC-AUD-008 | `docs/18-audits/DATA_MODEL_AUDIT.md` | audits | Data model audit | yes | planned | Phase 5/7 | no | no | none | evidence |
| DOC-AUD-009 | `docs/18-audits/SECURITY_AND_PRIVACY_AUDIT.md` | audits | Security/privacy audit | yes | planned | Phase 5–6/7 | yes | yes | none | evidence |
| DOC-AUD-010 | `docs/18-audits/ACCESSIBILITY_PLANNING_AUDIT.md` | audits | A11y planning audit | yes | planned | Phase 4/7 | no | no | none | evidence |
| DOC-AUD-011 | `docs/18-audits/DEPLOYMENT_READINESS_AUDIT.md` | audits | Deployment readiness audit | yes | planned | Phase 6/7 | no | yes | none | evidence |
| DOC-AUD-012 | `docs/18-audits/H_DRIVE_COMPLIANCE_AUDIT.md` | audits | H-drive compliance audit | yes | planned | Every phase | no | no | none | evidence |
| DOC-AUD-013 | `docs/18-audits/SCOPE_CONTROL_AUDIT.md` | audits | Scope-control audit | yes | planned | Phase 7 | no | yes | none | evidence |
| DOC-AUD-014 | `docs/18-audits/LAUNCH_READINESS_AUDIT.md` | audits | Launch readiness audit | yes | planned | Phase 12–13 | yes | yes | none | evidence |
| DOC-HO-000 | `docs/19-handoffs/README.md` | handoffs | Handoffs index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-HO-001 | `docs/19-handoffs/HANDOFF_TEMPLATE.md` | handoffs | Handoff template | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-HO-002 | `docs/19-handoffs/CURRENT_THREAD_HANDOFF.md` | handoffs | Current thread handoff | yes | in_progress | BUILD_STATE | no | no | 2026-07-27 | operating |

---

## T. Machine-readable state (`.project`)

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-PRJ-000 | `.project/README.md` | project-state | Machine state orientation | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-PRJ-001 | `.project/PROJECT_MANIFEST.json` | project-state | Project manifest | yes | accepted | Charter | no | no | 2026-07-27 | machine |
| DOC-PRJ-002 | `.project/BUILD_STATE.json` | project-state | Live build state | yes | in_progress | Queue | no | no | 2026-07-27 | machine |
| DOC-PRJ-003 | `.project/DOCUMENTATION_GATE.json` | project-state | Gate mirror | yes | accepted | Gate doc | no | yes | 2026-07-27 | machine |
| DOC-PRJ-004 | `.project/WORKSPACE_ENVIRONMENT.json` | project-state | Workspace env metadata | yes | accepted | H-drive | no | no | 2026-07-27 | machine |
| DOC-PRJ-005 | `.project/PHASE_ROADMAP.json` | project-state | Roadmap mirror | yes | in_progress | PHASE_ROADMAP.md | no | no | 2026-07-27 | machine |
| DOC-PRJ-006 | `.project/SLICE_QUEUE.json` | project-state | Queue mirror | yes | in_progress | BUILD_QUEUE.md | no | no | 2026-07-27 | machine |
| DOC-PRJ-007 | `.project/DOCUMENTATION_REGISTRY.json` | project-state | Registry mirror | yes | in_progress | This file | no | no | 2026-07-27 | machine |
| DOC-PRJ-008 | `.project/DECISION_REGISTER.json` | project-state | Decision mirror | yes | in_progress | DECISION_REGISTER.md | no | no | 2026-07-27 | machine |
| DOC-PRJ-009 | `.project/DEPENDENCY_REGISTER.json` | project-state | Dependency mirror | yes | in_progress | DEPENDENCY_REGISTER.md | no | no | 2026-07-27 | machine |
| DOC-PRJ-010 | `.project/RISK_REGISTER.json` | project-state | Risk mirror | yes | in_progress | RISK_REGISTER.md | no | no | 2026-07-27 | machine |
| DOC-PRJ-011 | `.project/OPEN_QUESTIONS.json` | project-state | Questions mirror | yes | in_progress | OPEN_QUESTIONS.md | no | no | 2026-07-27 | machine |
| DOC-PRJ-012 | `.project/PROGRESS_SNAPSHOT.json` | project-state | Progress snapshot | yes | in_progress | PROJECT_STATUS | no | no | 2026-07-27 | machine |

---

## U. Scripts and Phase 0 evidence reports

| Document ID | Path | Domain | Purpose | Required before code | Current status | Dependencies | Legal review required | Steve decision required | Last updated | Source of truth level |
|---|---|---|---|---|---|---|---|---|---|---|
| DOC-SCR-000 | `scripts/README.md` | scripts | Scripts index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-SCR-001 | `scripts/enter-citizens-workspace.ps1` | scripts | Enter H-drive workspace | yes | accepted | H-drive | no | no | 2026-07-27 | operating |
| DOC-SCR-002 | `scripts/verify-h-drive-only.ps1` | scripts | H-drive verify | yes | accepted | Protocol | no | no | 2026-07-27 | operating |
| DOC-SCR-003 | `scripts/validate-governance.ps1` | scripts | Governance validate | yes | accepted | Governance | no | no | 2026-07-27 | operating |
| DOC-SCR-004 | `scripts/project-status.ps1` | scripts | Status printer | yes | accepted | BUILD_STATE | no | no | 2026-07-27 | operating |
| DOC-SCR-005 | `scripts/validate-documentation-foundation.ps1` | scripts | Phase 0 doc validator | yes | in_progress | Registry | no | no | 2026-07-27 | operating |
| DOC-SCR-006 | `scripts/sync-documentation-status.ps1` | scripts | Sync generated status blocks | yes | in_progress | JSON state | no | no | 2026-07-27 | operating |
| DOC-SCR-007 | `scripts/documentation-inventory.ps1` | scripts | Documentation inventory | yes | in_progress | Registry | no | no | 2026-07-27 | operating |
| DOC-RPT-000 | `reports/README.md` | reports | Reports index | yes | accepted | — | no | no | 2026-07-27 | operating |
| DOC-RPT-001 | `reports/PHASE_NEGATIVE_1_COMPLETION_REPORT.md` | reports | Phase −1 completion | no | accepted | Phase −1 | no | no | 2026-07-27 | evidence |
| DOC-RPT-002 | `reports/PHASE_NEGATIVE_1_GOVERNANCE_VALIDATION.md` | reports | Phase −1 governance validation | no | accepted | Phase −1 | no | no | 2026-07-27 | evidence |
| DOC-RPT-003 | `reports/PHASE_NEGATIVE_1_H_DRIVE_COMPLIANCE.md` | reports | Phase −1 H-drive compliance | no | accepted | Phase −1 | no | no | 2026-07-27 | evidence |
| DOC-RPT-004 | `reports/PHASE_NEGATIVE_1_PREFLIGHT_AUDIT.md` | reports | Phase −1 preflight | no | accepted | Phase −1 | no | no | 2026-07-27 | evidence |
| DOC-RPT-005 | `reports/PHASE_0_BASELINE_AUDIT.md` | reports | Phase 0 baseline | no | accepted | Phase 0 start | no | no | 2026-07-27 | evidence |
| DOC-RPT-006 | `reports/PHASE_0_DOCUMENTATION_INVENTORY.md` | reports | Phase 0 inventory | no | in_progress | Inventory script | no | no | 2026-07-27 | evidence |
| DOC-RPT-007 | `reports/PHASE_0_DOCUMENTATION_FOUNDATION_VALIDATION.md` | reports | Phase 0 validation | no | in_progress | Validator | no | no | 2026-07-27 | evidence |
| DOC-RPT-008 | `reports/PHASE_0_SCOPE_CONTROL_AUDIT.md` | reports | Phase 0 scope control | no | in_progress | Scope | no | no | 2026-07-27 | evidence |
| DOC-RPT-009 | `reports/PHASE_0_H_DRIVE_COMPLIANCE.md` | reports | Phase 0 H-drive | no | in_progress | Verify script | no | no | 2026-07-27 | evidence |
| DOC-RPT-010 | `reports/PHASE_0_COMPLETION_REPORT.md` | reports | Phase 0 completion | no | planned | Phase 0 end | no | no | none | evidence |
| DOC-DOCS-000 | `docs/README.md` | docs | Docs tree index | yes | accepted | — | no | no | 2026-07-27 | operating |

---

## Registry counts (operating snapshot)

| Bucket | Approx count | Notes |
|---|---|---|
| Root dashboards | 15 | Includes this registry |
| Governance binding | 12 | Phase −1 accepted |
| Vision–future planning specs | 80+ | §12 paths `in_progress` |
| Gate audits (Phase 7) | 12 | `planned` until executed |
| Machine JSON | 13 | mirrors + core state |
| Legacy ADR bodies | 2 | superseded; archive/reconcile in Phase 0 |

---

## Related documents

- `PHASE_ROADMAP.md`
- `BUILD_QUEUE.md`
- `.project/DOCUMENTATION_REGISTRY.json`
- `docs/00-governance/DOCUMENTATION_GATE.md`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
