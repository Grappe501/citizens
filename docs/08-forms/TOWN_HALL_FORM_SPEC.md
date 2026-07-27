# Town Hall Form Specification

**Project:** Citizens / Citizens United Arkansas Initiative
**Form ID:** `FORM-TH-001`
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 specification for town-hall interest (attend, host, speak, provide venue). Does not create event-management software or public calendars automatically. Research not claimed complete. Gate closed; implementation not authorized.

## Purpose

Collect structured interest in attending or hosting educational town halls—including venue capacity and accessibility notes when hosting—so organizers can follow up, while keeping venue/home addresses private and avoiding auto-publishing events from raw submissions.

## Scope

- Fields for attend/host/speak/provide venue paths
- Conditional venue fields when hosting
- Consent, privacy, mapping, success/error
- Accessibility information capture for venues

## Out of scope

- Full event CMS, ticket sales, shift staffing boards (deferred CRM-adjacent / not launch-authorized as volunteer platform features)
- Implementing the form
- Public map pins of private homes
- Auto-approving hosts on submit

## Dependencies

- `FORM_MASTER_SPECIFICATION.md`, `CONSENT_LANGUAGE_PLAN.md`
- `../05-user-experience/USER_JOURNEYS.md`, `FORM_EXPERIENCE.md`
- `../07-data/CONCEPTUAL_ENTITY_MODEL.md`, `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../09-admin/RECORD_REVIEW_WORKFLOW.md`

## Decisions already made

- Collect host information; county; city; venue; capacity; preferred dates; accessibility information; local partners; notes—as applicable to selected interests.
- Attend-only path minimizes fields; host/venue path collects venue details privately.
- Venue/street addresses are private admin data—**never public addresses** on county pages from this form.
- Consent never preselected.
- Success: interest recorded; hosting not confirmed until reviewed; no automatic public event listing from the raw form alone.
- Deferred volunteer event-staffing platform features are not launch-authorized.

## Open questions

- Whether preferred dates use free text or a structured multi-date control.
- Hybrid/online town-hall options at launch.
- Insurance/liability questionnaire depth (keep minimal; avoid legal advice).

## Required outputs

### Fields

| Field | Type | Required | PII | Notes |
|---|---|---|---|---|
| First name | text | Yes | Yes | |
| Last name | text | Yes | Yes | |
| Email | email | Yes | Yes | |
| Phone | tel | Conditional | Yes | Required if hosting |
| ZIP | text | Yes | Yes | |
| County | select | Yes | Yes | |
| City | text | Yes if hosting | Yes | |
| Interests | multi-select | Yes (≥1) | Soft | Attend; host; speak; provide venue |
| Venue name | text | If host/venue | Soft | Private |
| Venue street address | text | If host/venue | Yes | **Private; never public** |
| Estimated capacity | number | If host/venue | Soft | |
| Accessibility information | textarea | If host/venue | Soft | Entrance, seating, transit notes |
| Preferred dates | text | No | Soft | |
| Local partners | text | No | Soft | |
| Notes | textarea | No | Yes | |
| Email consent | checkbox | Optional channel | Consent | Unchecked default |
| Text consent | checkbox | Optional channel | Consent | Unchecked default |
| Phone consent | checkbox | Optional channel | Consent | Unchecked default |

### Validation

- ≥1 interest; conditional required venue fields when host/provide venue selected.
- Capacity positive integer when provided.

### Consent language hooks

Event coordination follow-up; channel-specific; never preselected.

### Privacy notice

Venue and contact details private until organizers intentionally publish an event with appropriate venue publicity permissions; home addresses not placed on public county maps.

### Success behavior

Interest received; review before confirmation; attenders may receive details later only via consented channels.

### Error behavior

Standard + spam + duplicate soft handling.

### Spam protection

Per spam plan; hosting claims need admin scrutiny.

### Database mapping

Person upsert; TownHallInterest record; Consent; private venue fields.

### Notification behavior

Admin town-hall queue; optional user acknowledgment.

### Analytics events (conceptual)

`townhall_start`, `townhall_submit_success`, `townhall_submit_error`.

### Accessibility requirements

Conditional fields announced; accessibility textarea labeled as venue accessibility; AA target. Capturing venue accessibility supports inclusive events later.

## Acceptance criteria

- Conditional host fields defined; venue addresses private/never public; consent unchecked; no auto-publish; deferred event CRM excluded.
- Gate closed; not implemented.

## Documentation-gate impact

Required form definition for gate. Gate remains CLOSED.

## Related documents

- `FORM_MASTER_SPECIFICATION.md`
- `../07-data/PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../09-admin/RECORD_REVIEW_WORKFLOW.md`
- `CONSENT_LANGUAGE_PLAN.md`
- `VOLUNTEER_FORM_SPEC.md`

### Planning notes — legal accuracy risks

Town-hall content still must follow message guardrails; form thank-you should not invent legal outcomes.

### Planning notes — privacy

Venue/home addresses are high sensitivity.

### Planning notes — accessibility

Collecting venue accessibility is necessary but not sufficient; event pages later need AA too.

### Planning notes — future compatibility

Interest records can seed future Events tables without being events themselves.

### Planning notes — public trust

Do not list “upcoming town halls” that are merely unverified form spam.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
