# Admin User Journeys

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 planning for organizer/admin journeys in the launch intake-and-review console. No admin app implementation. Deferred CRM organizer journeys (turf pulls, phone banks) are not launch-authorized. Research not claimed complete. Gate closed.

## Purpose

Describe how authorized organizers log in, triage signups, review consents, update statuses, inspect county coverage, export data, and handle deletion requests—without turning launch admin into a volunteer operating system.

## Scope

- Primary admin journeys for launch capabilities
- Decision points for duplicates, leadership review, and quarantine/spam flags
- Privacy behaviors (no publishing PII publicly from admin)
- Handoffs to export/deletion workflows

## Out of scope

- Building admin UI
- Journeys for shift bosses, canvass captains, SMS blast operators (deferred; not launch-authorized)
- Public user “my account” journeys

## Dependencies

- `LAUNCH_ADMIN_SCOPE.md`, `ROLE_MODEL_PLAN.md`, `RECORD_REVIEW_WORKFLOW.md`, `EXPORT_AND_DELETION_WORKFLOW.md`
- `../07-data/PERSON_IDENTITY_AND_DEDUPLICATION.md`, `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../08-forms/` specs
- `../05-user-experience/ERROR_AND_CONFIRMATION_EXPERIENCE.md`

## Decisions already made

- Admin journeys assume authenticated roles from `ROLE_MODEL_PLAN.md`.
- Review is human-driven; automation is limited to sorting/filtering/flags.
- Admin cannot publish street addresses to public county pages.
- Consent cannot be invented via bulk toggle to bypass user choice.
- Export and deletion are deliberate journeys with confirmation.
- Deferred CRM journeys are excluded from launch success definitions.

## Open questions

- Notification cadence when new leadership applications arrive (email to reviewers vs dashboard only).
- Whether read-only analysts may export (role plan leans no unless granted).

## Required outputs

### Journey Admin-A — Daily triage

```text
Login
→ Dashboard totals + recent signups
→ Open new records
→ Filter by form type / county / status
→ Open record detail
→ Add note / update status
→ Logout
```

Success: new intakes are seen and classified without contacting anyone via non-consented channels.

### Journey Admin-B — Leadership review

```text
Leadership queue
→ Read expectations alignment & application
→ Check duplicate warning
→ Set status (in review / needs follow-up / approved / declined)
→ Note rationale
→ Follow up only on consented channels
```

Success: applicant not auto-approved; decision recorded; no public bio publish by default.

### Journey Admin-C — Consent audit

```text
Record detail
→ View channel consents + versions + timestamps
→ Confirm outreach eligibility
→ If user requested withdrawal (via ops process), record revocation
```

Success: outreach respects captured consent; no preselected/fake consent.

### Journey Admin-D — County coverage gap analysis

```text
County coverage view
→ Sort by missing leadership / low volunteers
→ Open related private records as needed
→ Plan human outreach offline or via consented channels
```

Success: organizers see gaps; public site still shows aggregates only.

### Journey Admin-E — Export

```text
Apply filters
→ Request CSV export
→ Confirm purpose awareness
→ Download
→ Store securely outside public web roots
```

Detail in `EXPORT_AND_DELETION_WORKFLOW.md`.

### Journey Admin-F — Deletion request

```text
Receive request via privacy contact process
→ Verify control of email
→ Optional export for requester
→ Delete/de-identify
→ Confirm completion
```

### Anti-journeys (not launch)

Assign turf; start phone bank; schedule shifts; blast SMS to all volunteers regardless of consent; publish addresses to `/counties`.

## Acceptance criteria

- Admin-A–F documented with privacy/consent constraints.
- Deferred CRM anti-journeys explicit.
- Gate closed; not implemented.

## Documentation-gate impact

Supports admin, privacy, and scope audits. Gate remains CLOSED.

## Related documents

- `LAUNCH_ADMIN_SCOPE.md`
- `RECORD_REVIEW_WORKFLOW.md`
- `EXPORT_AND_DELETION_WORKFLOW.md`
- `ROLE_MODEL_PLAN.md`
- `FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md`

### Planning notes — legal accuracy risks

Admin outreach scripts (offline) must still respect message guardrails.

### Planning notes — privacy

Every journey that views PII is privileged; no screenshots into public decks.

### Planning notes — accessibility

Admin journeys must be keyboard-completable in later UI.

### Planning notes — future compatibility

Statuses set here should map to future CRM without rewriting history.

### Planning notes — public trust

Disciplined admin handling is invisible infrastructure for trust.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
