# Legislative Action Report Form Specification

**Project:** Citizens / Citizens United Arkansas Initiative
**Form ID:** `FORM-LEG-001`
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 specification for reporting legislator contact or related legislative-action commitments. Does not implement legislator lookup APIs or lobbying registration systems. Research on Arkansas legislative process not claimed complete. Gate closed; implementation not authorized.

## Purpose

Allow supporters to pledge to contact legislators and/or privately report that they contacted a legislator—without requiring public disclosure of their identity or address—so organizers can understand engagement while protecting privacy.

## Scope

- Fields for commitment vs report modes
- Privacy defaults (private report)
- Consent, mapping, success/error
- Relationship to Journey C guidance pages

## Out of scope

- Building official legislator directory products beyond planning links
- Implementing grassrootslobbying compliance engines
- Public testimonial walls with addresses
- Deferred CRM legislative power-ranking dashboards (not launch-authorized)

## Dependencies

- `FORM_MASTER_SPECIFICATION.md`, `CONSENT_LANGUAGE_PLAN.md`
- `../05-user-experience/USER_JOURNEYS.md` Journey C
- `../07-data/CONCEPTUAL_ENTITY_MODEL.md`, `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../03-content/` legislative path content (planned; unverified procedure must not be published as settled)

## Decisions already made

- Form supports legislator-contact pledge and/or report-of-contact without public disclosure requirement.
- Reports are private admin-review data by default.
- No public addresses; do not ask for home address for this form without a documented purpose (default: do not collect street address).
- Consent never preselected; follow-up permission is explicit.
- Success thanks the supporter; does not publish their name.
- Guidance content linked from Journey C must remain legally careful; this form does not certify legal outcomes.
- Deferred CRM automation of legislative campaigns is not launch-authorized.

## Open questions

- Whether office (state house/senate/federal) is required structured data or free text at launch.
- Integration with district lookup later vs manual “who did you contact?” text now.
- Whether “reported result” enums (spoke with staff, emailed, undecided response, etc.) are fixed lists.

## Required outputs

### Fields

| Field | Type | Required | PII | Notes |
|---|---|---|---|---|
| First name | text | Yes | Yes | |
| Last name | text | Yes | Yes | |
| Email | email | Yes | Yes | |
| Phone | tel | No | Yes | |
| ZIP | text | Yes | Yes | District hinting later |
| County | select | No | Yes | |
| Action mode | select | Yes | Soft | Pledge to contact; report contact made; both |
| Action type | select | Yes | Soft | Email; call; write; meeting; other |
| Office / legislator identifier | text/select | Encouraged | Soft | Avoid overclaiming precision before lookup exists |
| Date of action | date | If report | Soft | |
| Reported result | select/text | No | Soft | Private |
| Follow-up permission | checkbox | Optional | Consent-like | Unchecked default; not marketing consent substitute |
| Email consent | checkbox | Optional channel | Consent | Unchecked default |
| Text consent | checkbox | Optional channel | Consent | Unchecked default |
| Phone consent | checkbox | Optional channel | Consent | Unchecked default |
| Notes | textarea | No | Yes | Private |

### Validation

- Mode required; if report mode, date not in far future; email/ZIP valid.
- Street address not present.

### Consent language hooks

Updates about legislative campaigns only with channel consents; follow-up permission explained plainly; never preselected.

### Privacy notice

Reports are not published publicly by default; no public addresses; link privacy.

### Success behavior

Private report recorded / pledge recorded; thank you; link back to legislative path education and legal-limits as relevant.

### Error behavior

Standard + spam + duplicate soft handling.

### Spam protection

Per spam plan; watch for scripted political spam.

### Database mapping

Person upsert; LegislativeAction record; Consent records.

### Notification behavior

Admin legislative-action queue; no public feed.

### Analytics events (conceptual)

`leg_action_start`, `leg_action_submit_success`, `leg_action_submit_error`.

### Accessibility requirements

Mode selection clear; date inputs accessible; AA target.

## Acceptance criteria

- Private-by-default reports; no street address field; consent unchecked; no public disclosure requirement; deferred CRM excluded; legal-caution noted.
- Gate closed; not implemented.

## Documentation-gate impact

Required form definition; ties to privacy boundary audit. Gate remains CLOSED.

## Related documents

- `FORM_MASTER_SPECIFICATION.md`
- `../07-data/PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `PLEDGE_FORM_SPEC.md`
- `CONSENT_LANGUAGE_PLAN.md`
- `../05-user-experience/USER_JOURNEYS.md`

### Planning notes — legal accuracy risks

Do not use this form’s UI to assert unverified contact rules or guaranteed legislative outcomes.

### Planning notes — privacy

Default private is essential for constituent safety and trust.

### Planning notes — accessibility

Journey C guidance pages linked from success must also meet AA when built.

### Planning notes — future compatibility

Structured action types support later campaign analytics without building them now.

### Planning notes — public trust

Private reporting respects supporters who fear doxxing.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
