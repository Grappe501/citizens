# Join Network Form Specification

**Project:** Citizens / Citizens United Arkansas Initiative
**Form ID:** `FORM-JOIN-001`
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 field and decision specification for the Join the Network intake form. Does not create a form implementation. Copy remains subject to content/legal review; research not claimed complete. Gate closed.

## Purpose

Define the minimal entry form that lets an Arkansas resident (or ally, if accepted) join the citizen network with name, email, ZIP, optional basic role interest, and explicit communication consents—without over-collecting or implying CRM enrollment beyond intake.

## Scope

- Fields, validation, consent, mapping, success/error for FORM-JOIN-001
- Relationship to deeper forms (pledge/volunteer/lead) as optional next steps
- Privacy and accessibility requirements for this form

## Out of scope

- Building the form UI/API
- Auto-enrolling users into shifts, lists for paid canvass, or automated blast products (deferred CRM / not launch-authorized)
- Collecting street address on this minimal form by default
- Public listing of joiners

## Dependencies

- `FORM_MASTER_SPECIFICATION.md`, `CONSENT_LANGUAGE_PLAN.md`, `FORM_SECURITY_AND_SPAM_PLAN.md`
- `../05-user-experience/FORM_EXPERIENCE.md`, `USER_JOURNEYS.md`
- `../07-data/CONCEPTUAL_ENTITY_MODEL.md`, `PERSON_IDENTITY_AND_DEDUPLICATION.md`

## Decisions already made

- Join is the minimal funnel: name, email, ZIP, optional role interest, consent choices.
- Consent never preselected; optional channel consents may be declined without blocking join.
- No street address field on Join by default.
- Submissions create/update Person and supporter classification; may set interest flags for follow-up forms.
- No public addresses or public joiner directory.
- Success must not claim volunteer scheduling or leadership approval.
- Deferred volunteer platform features are not launch-authorized.

## Open questions

- Exact role-interest chip set (learn more / pledge / volunteer / lead / town hall / legislator contact).
- Whether ZIP is required or strongly encouraged with county optional.
- Post-join redirect preference (county network vs take-action hub).

## Required outputs

### Purpose statement

Capture a low-friction network join that establishes contactability under explicit consent and basic geography for county coverage planning.

### Fields

| Field | Type | Required | PII | Notes |
|---|---|---|---|---|
| First name | text | Yes | Yes | |
| Last name | text | Yes | Yes | |
| Email | email | Yes | Yes | Primary identity key |
| Phone | tel | No | Yes | Optional |
| ZIP code | text | Yes | Yes | Minimal geography |
| County | select | No | Yes | Encouraged; may prefill from county pages |
| Role interests | multi-select | No | No/soft | Non-exclusive interests |
| Email consent | checkbox | No (optional channel) | Consent | Default unchecked |
| Text consent | checkbox | No | Consent | Default unchecked |
| Phone consent | checkbox | No | Consent | Default unchecked |
| Privacy acknowledgment | checkbox | Decision pending content | Consent/legal | If used, default unchecked; not a marketing opt-in |

### Validation (planning)

- Email format; ZIP length/pattern for US; names non-empty trimmed.
- At least one intentional submit; honeypot/spam per security plan.
- Do not require text consent to join.

### Consent language hooks

Use CONSENT plan versions for email/text/phone. Join purpose is network updates and organizing follow-up within stated purposes—not unrelated third-party sale.

### Privacy notice

Inline summary: why we ask; data not published publicly; link to `/privacy`; no public addresses.

### Success behavior

Confirmation that join was received; invite optional next actions (pledge, volunteer, learn); if email consent given, describe follow-up honestly without promising instant messages before providers exist.

### Error behavior

Per `ERROR_AND_CONFIRMATION_EXPERIENCE.md`; duplicate email soft-handling without leaking others’ PII.

### Spam protection

Per `FORM_SECURITY_AND_SPAM_PLAN.md`.

### Database mapping

Person upsert by email; supporter role; optional interest flags; Consent records with version/timestamp/source page `join`.

### Notification behavior

Admin-visible recent signup; user receipt email only if consented and provider configured (future implementation).

### Analytics event (conceptual)

`join_network_submit_success` / `join_network_submit_error` / `join_network_start`.

### Accessibility requirements

Labeled fields; visible focus; error summary; consent labels wrap usable hit areas; WCAG 2.2 AA target.

## Acceptance criteria

- Minimal field set documented; consents default unchecked; no default street address; no public listing; Person mapping clear.
- Deferred CRM excluded.
- Gate closed; form not implemented.

## Documentation-gate impact

Part of required form definitions for gate audit. Gate remains CLOSED.

## Related documents

- `FORM_MASTER_SPECIFICATION.md`
- `PLEDGE_FORM_SPEC.md`
- `VOLUNTEER_FORM_SPEC.md`
- `CONSENT_LANGUAGE_PLAN.md`
- `../07-data/DATA_STRATEGY.md`

### Planning notes — legal accuracy risks

Avoid join CTA copy that claims state nullification of SCOTUS.

### Planning notes — privacy

Minimal PII; never public.

### Planning notes — accessibility

Short form helps mobile and cognitive load; still fully labeled.

### Planning notes — future compatibility

Role interest flags feed later volunteer platform segmentation without building it now.

### Planning notes — public trust

Low friction with honest consent beats dark-pattern growth.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
