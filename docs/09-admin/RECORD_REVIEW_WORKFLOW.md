# Record Review Workflow

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 planning for how launch admins review intake records across pledges, volunteers, leadership, town halls, and legislative action reports. No workflow engine implemented. Deferred CRM assignment workflows are not launch-authorized. Research not claimed complete. Gate closed.

## Purpose

Standardize intake review so organizers classify records, honor consent, resolve duplicates carefully, and update statuses honestly—without auto-publishing PII or treating form spam as leadership.

## Scope

- Review states and transitions for launch record types
- Duplicate handling steps
- Consent checks before outreach
- Quarantine/spam handling
- Documentation of decisions via notes
- Boundaries against deferred assignment/scheduling workflows

## Out of scope

- Implementing ticket systems or CRM pipelines in code now
- Turf assignment, shift fulfillment, phone bank dispositions (not launch-authorized)
- Public moderation of educational comments (not a launch feature)

## Dependencies

- `LAUNCH_ADMIN_SCOPE.md`, `ADMIN_USER_JOURNEYS.md`, `ROLE_MODEL_PLAN.md`
- `../07-data/PERSON_IDENTITY_AND_DEDUPLICATION.md`, `CONCEPTUAL_ENTITY_MODEL.md`
- `../08-forms/` specs and `FORM_SECURITY_AND_SPAM_PLAN.md`
- `../05-user-experience/ERROR_AND_CONFIRMATION_EXPERIENCE.md`

## Decisions already made

- Every sensitive intake type has a reviewable status field; leadership never auto-approves on submit.
- Reviewers check consent before initiating text/phone/email outreach.
- Duplicate warnings require human judgment; merges follow identity rules without exposing PII publicly.
- Quarantined spam is not treated as valid county coverage.
- Notes are internal-sensitive.
- No workflow step publishes street addresses to public pages.
- Scheduling/turf steps are excluded as not launch-authorized.

## Open questions

- Exact status enums per record type after organizer preference pass.
- SLA aspirations for leadership response times (communicate honestly when set).
- Whether legislative reports need verification beyond self-report (launch assumes self-report).

## Required outputs

### Shared review loop

```text
New record
→ Spam/quarantine screen
→ Duplicate check
→ Consent read
→ Classify / status update
→ Optional note
→ Optional consented outreach (human)
→ Done / watchlist
```

### Status sets (planning baselines)

| Record type | Example statuses |
|---|---|
| Pledge | received; contacted; active; withdrawn |
| Volunteer interest | received; contacted; nurturing; paused; closed |
| Leadership | received; in_review; needs_info; approved; declined; withdrawn |
| Town hall | received; hosting_review; scheduled_offline; declined; closed |
| Legislative action | received; acknowledged; follow_up; closed |

Offline “scheduled” for town halls means organizers planned an event outside the deferred CRM—not a launch scheduler product.

### Duplicate steps

1. Open warning.
2. Compare email/phone/name/ZIP.
3. Prefer attach role to existing Person when confident.
4. If uncertain, note and leave unmerged.
5. Never show merge candidates on public site.

### Consent gate

Before SMS/phone/email outreach: verify channel consent and non-revocation. If missing, use only non-channel methods (e.g., no contact, or postal only if that exists—postal not planned by default) or request consent through compliant means.

### Leadership-specific rules

- Read motivation/experience.
- Confirm county.
- Ensure applicant saw expectations (process).
- Approve only with Owner/Administrator/Leadership reviewer authority.
- Declines get optional courteous response via consented email.

### Town-hall-specific rules

- Hosting claims require venue plausibility review.
- Addresses remain private.
- Do not auto-list events from unreviewed rows.

## Acceptance criteria

- Shared loop + per-type statuses + consent gate + duplicate rules + no public address publish + deferred CRM exclusion.
- Gate closed; not implemented.

## Documentation-gate impact

Supports admin and forms audits. Gate remains CLOSED.

## Related documents

- `ADMIN_USER_JOURNEYS.md`
- `ROLE_MODEL_PLAN.md`
- `EXPORT_AND_DELETION_WORKFLOW.md`
- `../08-forms/LEADERSHIP_FORM_SPEC.md`
- `../07-data/PERSON_IDENTITY_AND_DEDUPLICATION.md`

### Planning notes — legal accuracy risks

Reviewer notes must not be pasted into public pages without legal/content review.

### Planning notes — privacy

Minimize forwarding raw CSV in email; use secure channels.

### Planning notes — accessibility

Queue UIs need filters and text status, not color-only priority.

### Planning notes — future compatibility

Status names should remain meaningful when CRM assignments appear later under authorization.

### Planning notes — public trust

Careful review prevents fake leaders and fake events.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
