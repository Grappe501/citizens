# Volunteer Form Specification

**Project:** Citizens / Citizens United Arkansas Initiative
**Form ID:** `FORM-VOL-001`
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 specification for volunteer interest intake. Does not create forms, shift calendars, or CRM assignments. Deferred volunteer CRM features are not launch-authorized. Research not claimed complete. Gate closed.

## Purpose

Collect county-oriented volunteer interests, skills, and availability so organizers can follow up manually—without implying the submitter is scheduled, turfed, or enrolled in phone/text banking products at launch.

## Scope

- Volunteer fields, consents, mapping, success/error
- Interest taxonomy planning for education, events, signature-gathering interest, town halls, and related launch-safe categories
- Boundary language excluding deferred CRM capabilities

## Out of scope

- Shift scheduling UI, turf assignment, canvassing routes, phone banking, P2P texting, hour tracking, volunteer accounts (not launch-authorized)
- Implementing the form
- Public volunteer directories or addresses

## Dependencies

- `FORM_MASTER_SPECIFICATION.md`, `CONSENT_LANGUAGE_PLAN.md`
- `../05-user-experience/USER_JOURNEYS.md` Journey D
- `../07-data/CONCEPTUAL_ENTITY_MODEL.md`, `FUTURE_COMPATIBILITY.md`
- `../09-admin/FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md`
- `../00-governance/SCOPE_BOUNDARIES.md`

## Decisions already made

- Form collects county; city; interests; skills; availability; event participation interest; signature-gathering interest; town-hall interest—as intake signals.
- No shift picker, turf map, or “assign me a route” control at launch.
- Consent never preselected; volunteer coordination contact still requires explicit channel consent for texts/calls/emails as applicable.
- Street address not required for general volunteering; avoid collecting it without purpose.
- Success copy: interest received; human follow-up as capacity allows—not “you are scheduled Saturday.”
- Data maps to Person + Volunteer Interest; future platform may read these fields later.
- No public addresses.

## Open questions

- Final interest/skills taxonomy lists after organizer input.
- Whether travel willingness is boolean or distance bands.
- Availability structured (weeknights/weekends) vs free text.

## Required outputs

### Fields

| Field | Type | Required | PII | Notes |
|---|---|---|---|---|
| First name | text | Yes | Yes | |
| Last name | text | Yes | Yes | |
| Email | email | Yes | Yes | |
| Phone | tel | Encouraged | Yes | Helpful for coordinating; still optional unless decided otherwise |
| ZIP | text | Yes | Yes | |
| County | select | Yes | Yes | Organizing unit |
| City | text | No | Yes | |
| Interest areas | multi-select | Yes (≥1) | Soft | Education; events; signature interest; town hall; legislative support; digital; other |
| Skills | multi-select | No | Soft | Public speaking; organizing; design; legal research aid; etc. |
| Availability | multi-select/text | No | Soft | |
| Travel willingness | select | No | Soft | |
| Notes | textarea | No | Yes | User-authored |
| Email consent | checkbox | Optional channel | Consent | Unchecked default |
| Text consent | checkbox | Optional channel | Consent | Unchecked default |
| Phone consent | checkbox | Optional channel | Consent | Unchecked default |

### Validation

- County required; ≥1 interest; email valid.
- Do not require SMS consent to volunteer interest submit.

### Consent language hooks

Volunteer coordination purposes stated; still channel-specific. No preselected boxes. Consent to email updates ≠ consent to SMS.

### Privacy notice

Volunteer details private to organizers; not published with addresses; link privacy.

### Success behavior

Thank you; clarify review/follow-up; offer learning links; explicitly avoid schedule confirmation.

### Error behavior

Standard + duplicate soft warning.

### Spam protection

Per spam plan.

### Database mapping

Person upsert; VolunteerInterest record; Consent records; county association.

### Notification behavior

Admin volunteer queue; optional user acknowledgment if consented later.

### Analytics events (conceptual)

`volunteer_start`, `volunteer_submit_success`, `volunteer_submit_error`.

### Accessibility requirements

Multi-select patterns accessible; avoid fancy tag widgets without keyboard support planning; AA target.

## Acceptance criteria

- Intake-only volunteer fields documented; CRM scheduling/turf excluded; consent unchecked; no public addresses; honest success language.
- Gate closed; not implemented.

## Documentation-gate impact

Required form definition; supports scope-control audit against deferred CRM creep. Gate remains CLOSED.

## Related documents

- `FORM_MASTER_SPECIFICATION.md`
- `../09-admin/FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md`
- `../07-data/FUTURE_COMPATIBILITY.md`
- `LEADERSHIP_FORM_SPEC.md`
- `CONSENT_LANGUAGE_PLAN.md`

### Planning notes — legal accuracy risks

Signature-gathering interest is not permission to publish unverified signature-rule instructions in the thank-you state.

### Planning notes — privacy

Keep notes and contact private.

### Planning notes — accessibility

Complex multi-selects need careful accessible design later.

### Planning notes — future compatibility

Taxonomies should remain stable for CRM import when authorized.

### Planning notes — public trust

Do not pretend a platform exists that is deferred.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
