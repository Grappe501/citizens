# Error and Confirmation Experience

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 UX planning for errors, empty states, loading, and confirmations across public journeys and launch admin review. Does not authorize implementation. Does not claim research complete.

## Purpose

Ensure failures and successes communicate truthfully: users know what happened, what to do next, and that private data was not exposed—without blame-heavy or manipulative messaging.

## Scope

- Public form validation errors, network/server failures, duplicate warnings, and spam/friction states
- Confirmation pages/panels after Forms 1–6
- Educational empty states (missing county data, no sources yet on a stub—stubs must not publish unverified law)
- Admin-facing error/confirmation expectations at planning level (detail in admin docs)
- Accessibility of status messages (assertive/polite announcements planned for implementation)

## Out of scope

- Implementing toast libraries, error monitoring products, or email providers
- Deferred CRM failure modes (shift cancel storms, turf sync)—not launch-authorized
- Legal appeals or petition challenge workflows

## Dependencies

- `FORM_EXPERIENCE.md`, `USER_JOURNEYS.md`, `CONVERSION_WITHOUT_MANIPULATION.md`
- `../08-forms/FORM_SECURITY_AND_SPAM_PLAN.md`
- `../07-data/PERSON_IDENTITY_AND_DEDUPLICATION.md`
- `../10-technical-architecture/` error-handling plan (planned)
- `../09-admin/RECORD_REVIEW_WORKFLOW.md`

## Decisions already made

- User-facing errors must be safe: no stack traces, no existence leaks that reveal another person’s private data in duplicate handling.
- Confirmations must name the action completed and the real next step (including human review where applicable).
- Optional consent declined is a success path, not an error.
- Partial success (saved record but email receipt failed) must be explainable without claiming full notification success.
- Public pages never confirm by displaying the user’s full address back in a shareable public URL.
- Fake success (recording failure presented as success) is prohibited.
- Launch admin receives enough signal to retry or note failures; full ops automation is deferred.

## Open questions

- Exact copy deck for each error code after plain-language review.
- Whether confirmations are dedicated routes (`/take-action/pledge/thank-you`) or in-page panels—IA decision pending.
- Retry idempotency keys and user messaging when double-submit occurs (technical ADR later).

## Required outputs

### Error categories (public)

| Category | User experience | Trust rule |
|---|---|---|
| Field validation | Inline + summary; focus moves to first error | Specific, calm |
| Duplicate email soft warning | Explain record may already exist; offer continue or update path without showing others’ PII | No account enumeration beyond necessary |
| Rate limit / spam friction | Ask to wait or complete an accessible challenge | Do not accuse “bot” harshly if uncertain |
| Server / dependency outage | Apologize; ask retry; offer contact path | Do not pretend submit worked |
| Consent incomplete when required acknowledgment exists | Distinguish privacy acknowledgment from optional marketing consents | Never auto-check to “fix” |
| Offline / network | Browser-native or custom retry | Preserve entered non-sensitive state when practical |

### Confirmation requirements by action

| Action | Must state | Must not state |
|---|---|---|
| Join network | Received; optional next education/action links | That the user is publicly listed |
| Pledge | Pledge type/version received; organizing follow-up only if consented | That a measure is qualified or on the ballot |
| Volunteer | Interest received; team will follow up as capacity allows | Shift assigned / turf assigned |
| Leadership | Application received; under review | Approved as county leader |
| Town hall | Interest recorded; hosting not confirmed until reviewed | Event published automatically |
| Legislative report | Private report recorded; thank you | Public naming of the legislator interaction without user intent |

### Loading and empty states

- Loading indicators must not obscure consent text at the moment of choice.
- Empty county aggregate states say coverage is early—not that a person “failed.”
- Research library empty categories must not be filled with placeholder legal conclusions.

### Admin confirmations (launch)

- Status changes and exports confirm what was changed or downloaded.
- Deletion/export workflows follow `../09-admin/EXPORT_AND_DELETION_WORKFLOW.md` with irreversible-action clarity.

## Acceptance criteria

- Error and confirmation matrices cover launch public forms and key failure classes.
- Declined optional consent is success; fake success prohibited; no public address echo in confirmations.
- Deferred CRM errors excluded.
- Gate closed banners present.

## Documentation-gate impact

Supports UX, accessibility, security, and forms audits. Technical error-handling ADR/docs still required before implementation. Gate remains CLOSED.

## Related documents

- `FORM_EXPERIENCE.md`
- `../08-forms/FORM_MASTER_SPECIFICATION.md`
- `../08-forms/FORM_SECURITY_AND_SPAM_PLAN.md`
- `../09-admin/EXPORT_AND_DELETION_WORKFLOW.md`
- `../10-technical-architecture/README.md`

### Planning notes — legal accuracy risks

Error and success strings are still public content; they must not introduce overclaims (“You’re now defeating Citizens United”).

### Planning notes — privacy

Duplicate and error messages must not leak whether a phone number belongs to someone else beyond carefully designed anti-enumeration policy in security docs.

### Planning notes — accessibility

Status messages need programmatic announcement plans; color alone insufficient for errors.

### Planning notes — future compatibility

Error codes should be stable strings for later monitoring without rewriting user copy carelessly.

### Planning notes — public trust

Honest outage messaging preserves trust better than silent drop or false confirmation.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
