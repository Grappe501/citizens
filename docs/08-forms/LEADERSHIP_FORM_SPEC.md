# Leadership Form Specification

**Project:** Citizens / Citizens United Arkansas Initiative
**Form ID:** `FORM-LEAD-001`
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 specification for county/city leadership applications. No form implementation. Applicant review is human intake-and-review, not automated approval or a full CRM. Research not claimed complete. Gate closed.

## Purpose

Define fields and decisions for residents applying to lead in a county or major city—including expectations disclosure, experience, availability, motivation—and clear messaging that applications are reviewed, citizen-powered, and not a paid-canvasser hiring pipeline.

## Scope

- Leadership application fields, consent, review status mapping, success/error
- Role expectation disclosure requirements before submit
- Privacy of application packets

## Out of scope

- Implementing advanced recruiting ATS features, training LMS, or team permissions graphs (deferred / not launch-authorized)
- Building the form UI
- Public leader directories with home addresses
- Paid canvasser employment onboarding (excluded from launch product)

## Dependencies

- `FORM_MASTER_SPECIFICATION.md`, `CONSENT_LANGUAGE_PLAN.md`
- `../05-user-experience/USER_JOURNEYS.md` Journey E
- `../09-admin/RECORD_REVIEW_WORKFLOW.md`, `ROLE_MODEL_PLAN.md`
- `../00-governance/PROJECT_CHARTER.md` (no-paid-canvasser)
- `../07-data/CONCEPTUAL_ENTITY_MODEL.md`

## Decisions already made

- Collect county or city leadership interest; relevant experience; public speaking; team management; community relationships; availability; motivation.
- References only if later approved—default launch avoids collecting third-party PII without need.
- Show role expectations before fields, including citizen-powered posture and review process.
- Consent never preselected; leadership follow-up may request email/phone consents explicitly.
- Review status starts as `received` / `in_review`; never auto-`approved` on submit.
- Application narratives are private admin data; no public addresses on county pages from this form.
- Deferred volunteer platform leadership tools are not launch-authorized beyond intake review.

## Open questions

- Whether street address or meeting-location preference is collected at application or only after approval.
- Exact role interest enum (county lead, city lead, co-lead, issue lead).
- Minimum age or eligibility statements pending policy.

## Required outputs

### Pre-form expectations (required content block)

- What leaders do (education, local convening, volunteer coordination intake—not deferred CRM ops as a product promise)
- What leaders do not do (paid canvassing program; claiming legal authority the project lacks)
- Review timeline posture (honest ranges when known; no fake SLAs)
- Privacy of application

### Fields

| Field | Type | Required | PII | Notes |
|---|---|---|---|---|
| First name | text | Yes | Yes | |
| Last name | text | Yes | Yes | |
| Email | email | Yes | Yes | |
| Phone | tel | Yes | Yes | Coordination likely needed |
| ZIP | text | Yes | Yes | |
| County | select | Yes | Yes | |
| City | text | No | Yes | For city leadership interest |
| Role interests | multi-select | Yes | Soft | County/city leadership types |
| Experience | textarea | Yes | Yes | |
| Public speaking comfort | select | No | Soft | |
| Team management experience | textarea/select | No | Soft | |
| Community relationships | textarea | No | Yes | |
| Availability | text/select | Yes | Soft | |
| Motivation | textarea | Yes | Yes | Why lead |
| Email consent | checkbox | Optional channel | Consent | Unchecked default |
| Text consent | checkbox | Optional channel | Consent | Unchecked default |
| Phone consent | checkbox | Optional channel | Consent | Unchecked default |

### Validation

- Required narratives non-empty with reasonable max lengths.
- County required; phone format validation.
- Expectations acknowledgment control if used: unchecked by default, required to submit (distinct from marketing consent).

### Consent language hooks

Leadership follow-up purposes; channel-specific; never preselected.

### Privacy notice

Applications reviewed privately; not published with addresses; link privacy.

### Success behavior

“Application received; under review; we will follow up using channels you consented to.” No instant leader badge.

### Error behavior

Standard + spam + duplicate soft handling.

### Spam / abuse protection

Leadership form is impersonation-sensitive; per spam plan plus admin review mandatory.

### Database mapping

Person upsert; LeadershipApplication with review status `received`; Consent records; admin notes empty initially.

### Notification behavior

Notify leadership reviewers (admin); optional applicant acknowledgment.

### Analytics events (conceptual)

`leadership_start`, `leadership_submit_success`, `leadership_submit_error`.

### Accessibility requirements

Long textareas labeled; expectations block structured headings; AA target.

## Acceptance criteria

- Expectations-before-fields, review-not-auto-approve, consent unchecked, private packets, no public addresses, no paid-canvasser onboarding, deferred CRM excluded.
- Gate closed; not implemented.

## Documentation-gate impact

Required form definition; ties to admin review workflow audit. Gate remains CLOSED.

## Related documents

- `FORM_MASTER_SPECIFICATION.md`
- `../09-admin/RECORD_REVIEW_WORKFLOW.md`
- `VOLUNTEER_FORM_SPEC.md`
- `CONSENT_LANGUAGE_PLAN.md`
- `../00-governance/PROJECT_CHARTER.md`

### Planning notes — legal accuracy risks

Leaders must not be trained via thank-you copy to overclaim SCOTUS nullification.

### Planning notes — privacy

Applications are sensitive; limit admin access roles.

### Planning notes — accessibility

Long form → progressive steps recommended in UX.

### Planning notes — future compatibility

Review status enums should remain stable when CRM arrives later.

### Planning notes — public trust

Transparent review process beats fake instant authority.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
