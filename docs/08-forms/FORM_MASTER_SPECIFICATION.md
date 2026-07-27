# Form Master Specification

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 master specification for launch intake forms. Defines structure, shared rules, and catalog of Forms 1–6. Does **not** create form UI, handlers, embeds, or schemas in code. Final pledge/consent legal wording remains subject to review; research not claimed complete. Gate closed; implementation not authorized.

## Purpose

Provide a single control document so every launch form shares identity, consent, privacy, validation, spam, accessibility, and data-mapping discipline—while per-form specs define fields and decisions.

## Scope

- Shared metadata template for each form
- Catalog of launch forms 1–6
- Cross-cutting rules: consent never preselected; minimization; no public addresses; Person-hub mapping
- Success/error/spam/accessibility requirements at master level
- Explicit exclusion of deferred CRM forms

## Out of scope

- Implementing forms or third-party form products for the launch app
- Shift signup, turf checkout, P2P texting consoles, donor checkout (deferred / not launch-authorized / excluded)
- Final published microcopy pending content and legal review

## Dependencies

- Per-form specs in this directory
- `CONSENT_LANGUAGE_PLAN.md`, `FORM_SECURITY_AND_SPAM_PLAN.md`
- `../05-user-experience/FORM_EXPERIENCE.md`, `ERROR_AND_CONFIRMATION_EXPERIENCE.md`
- `../07-data/DATA_STRATEGY.md`, `CONCEPTUAL_ENTITY_MODEL.md`
- `../00-governance/SCOPE_BOUNDARIES.md`

## Decisions already made

- Launch forms: (1) Join the Network, (2) Take the Pledge, (3) Volunteer, (4) Leadership Application, (5) Host/Town Hall interest, (6) Report Legislative Contact.
- Each form spec must cover: Form ID; purpose; fields; required/optional; validation; consent language hooks; privacy notice; success; error; spam protection; database mapping; notification behavior; analytics event; accessibility requirements.
- Consent boxes/controls are never preselected.
- Street addresses are never published; collect only with purpose.
- All forms map to one Person with role-specific child records.
- Declining optional email/text/phone consent must not block submission when those consents are optional.
- Deferred volunteer CRM forms are not launch-authorized.
- No claim that Arkansas can overturn SCOTUS by state act alone may appear in form titles, buttons, or pledge stems.

## Open questions

- Notification providers (email/SMS) pending ADR—master spec requires planning hooks only.
- Analytics vendor pending ADR—event names reserved here conceptually.
- Whether Join and Pledge remain separate entry points or linked multi-step on landing.

## Required outputs

### Shared template (every form spec must fill)

| Section | Content |
|---|---|
| Form ID | Stable identifier (e.g., `FORM-JOIN-001`) |
| Purpose | Organizing purpose in one paragraph |
| Audience | Who uses it |
| Fields | Name, type, required, PII, public/private |
| Validation | Client/server rules (planning) |
| Consent | Channels + version hooks; default unchecked |
| Privacy | Notice summary + link |
| Success | Confirmation behavior |
| Error | Validation and server failure behavior |
| Spam | Friction alignment with spam plan |
| Data mapping | Person + child entity targets |
| Notifications | Admin and user receipt posture |
| Analytics | Conceptual event names |
| Accessibility | Labels, errors, keyboard, announcements |

### Catalog

| Form ID | Name | Spec file |
|---|---|---|
| FORM-JOIN-001 | Join the Network | `JOIN_NETWORK_FORM_SPEC.md` |
| FORM-PLEDGE-001 | Take the Pledge | `PLEDGE_FORM_SPEC.md` |
| FORM-VOL-001 | Volunteer | `VOLUNTEER_FORM_SPEC.md` |
| FORM-LEAD-001 | Leadership Application | `LEADERSHIP_FORM_SPEC.md` |
| FORM-TH-001 | Town Hall Interest | `TOWN_HALL_FORM_SPEC.md` |
| FORM-LEG-001 | Legislative Action Report | `LEGISLATIVE_ACTION_REPORT_FORM_SPEC.md` |

### Shared field conventions

- Names: given and family name separately; preferred name optional where useful.
- Email: required on all launch intake forms unless a future ADR says otherwise.
- Phone: optional unless a specific form’s purpose requires it (default optional).
- ZIP: preferred geography minimal field; county encouraged or required per form.
- Consent group: email updates; text messages; phone calls—separate, unchecked.
- Source page / campaign code: hidden or system-captured metadata when available.

### Shared prohibited fields at launch

Voter registration number; government ID upload; donation card data; public biography publish toggle defaulting on; household member PII beyond the submitter without clear need.

## Acceptance criteria

- Master template and six-form catalog exist; cross-cutting consent/privacy/Person rules stated.
- Deferred CRM forms excluded.
- No form implementation authorized.
- Gate closed.

## Documentation-gate impact

Form definitions are mandatory gate inputs; form-and-consent audit depends on this master plus per-form specs and consent plan. Gate remains CLOSED.

## Related documents

- `JOIN_NETWORK_FORM_SPEC.md`
- `PLEDGE_FORM_SPEC.md`
- `VOLUNTEER_FORM_SPEC.md`
- `LEADERSHIP_FORM_SPEC.md`
- `TOWN_HALL_FORM_SPEC.md`
- `LEGISLATIVE_ACTION_REPORT_FORM_SPEC.md`
- `CONSENT_LANGUAGE_PLAN.md`
- `FORM_SECURITY_AND_SPAM_PLAN.md`
- `../07-data/CONCEPTUAL_ENTITY_MODEL.md`

### Planning notes — legal accuracy risks

Pledge stems and button labels are legal-sensitive content; they require review before publication even after fields are locked.

### Planning notes — privacy

Master rules forbid public address display and over-collection.

### Planning notes — accessibility

All forms target WCAG 2.2 AA: labels, errors, focus, accessible consent controls.

### Planning notes — future compatibility

Stable Form IDs and field names support later CRM import without relaunching meaning.

### Planning notes — public trust

Honest success states and optional consent build credibility.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
