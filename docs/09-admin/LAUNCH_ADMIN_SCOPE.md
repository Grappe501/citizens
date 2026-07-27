# Launch Admin Scope

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 planning for the launch administrative console. Specifies an **intake-and-review** toolset only. Does not authorize admin application code. Deferred volunteer CRM features are not launch-authorized. Research not claimed complete. Gate closed.

## Purpose

Bound exactly what organizers may do at launch—secure login, totals, recent signups, record review, county coverage, search/filter, status updates, notes, CSV export, duplicate warning, consent review—so the product cannot silently expand into a campaign operating system.

## Scope

- Allowed admin capabilities and screens at planning level
- Data classes visible to admin vs public
- Alignment with forms 1–6 and Person-hub data
- Explicit deferred exclusions list
- Security and privacy expectations for admin use

## Out of scope

- Implementing admin apps, auth stacks, or dashboards in code now
- Full volunteer CRM: scheduling, turf, phone/P2P banking, training LMS, internal messaging, advanced permissions matrices, voter-file matching, donor CRM (not launch-authorized)
- Public user accounts for supporters

## Dependencies

- `../00-governance/SCOPE_BOUNDARIES.md`, `PROJECT_CHARTER.md`
- `ADMIN_USER_JOURNEYS.md`, `ROLE_MODEL_PLAN.md`, `RECORD_REVIEW_WORKFLOW.md`, `EXPORT_AND_DELETION_WORKFLOW.md`, `FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md`
- `../07-data/` strategy and entity docs
- `../08-forms/` specs

## Decisions already made

- Launch admin is an intake-and-review console, not a complete volunteer-management platform.
- Allowed capabilities: secure login; dashboard totals; recent signups; review for pledges, volunteers, leadership, town halls (and legislative action reports); county coverage views; search; filters; status updates; notes; CSV export; duplicate warning; consent review.
- Admin may view private PII including addresses when collected; public site may not.
- No public addresses ever—admin tools must not offer “publish address to county page.”
- Consent review shows channel decisions and versions; admin must not “fix” consent by secretly checking boxes on behalf of users without a documented lawful process (default: never fabricate consent).
- Deferred CRM features remain out of scope without Steve’s written approval.
- Analytics vanity features that expose PII publicly are out.

## Open questions

- Exact auth provider (ADR later).
- Whether legislative action reports share the same table UI as pledges or a dedicated queue.
- MFA requirements for all admin roles vs owner only.

## Required outputs

### Capability checklist (launch-allowed)

| Capability | Launch |
|---|---|
| Secure login | Yes |
| Dashboard totals | Yes |
| Recent signups | Yes |
| Pledge review | Yes |
| Volunteer review | Yes |
| Leadership application review | Yes |
| Town-hall interest review | Yes |
| Legislative action report review | Yes |
| County coverage (identifiable in-admin) | Yes |
| Search / filters | Yes |
| Status updates | Yes |
| Internal notes | Yes |
| CSV export | Yes (controlled) |
| Duplicate warning | Yes |
| Consent review | Yes |
| Shift scheduling | No — not launch-authorized |
| Turf / canvass | No — not launch-authorized |
| Phone/P2P banking | No — not launch-authorized |
| Volunteer self-service accounts | No — not launch-authorized |
| Automated blast console | No — not launch-authorized |

### Screen inventory (planning)

1. Login
2. Dashboard
3. People / signups list
4. Record detail (role tabs or sections)
5. County coverage
6. Export
7. (Optional) Deletion request queue linking to export/deletion workflow

### Guardrails

- Read/write limited by role model.
- Exports logged.
- No bulk “mark all consented to SMS.”
- No publish-to-public-site control for PII fields.

## Acceptance criteria

- Allowed vs deferred capabilities listed; intake-and-review identity clear; no public address publication path; consent integrity protected.
- Gate closed; admin not implemented.

## Documentation-gate impact

Supports security, data, scope-control, and admin audits. Gate remains CLOSED.

## Related documents

- `ADMIN_USER_JOURNEYS.md`
- `ROLE_MODEL_PLAN.md`
- `RECORD_REVIEW_WORKFLOW.md`
- `EXPORT_AND_DELETION_WORKFLOW.md`
- `FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md`
- `../00-governance/SCOPE_BOUNDARIES.md`

### Planning notes — legal accuracy risks

Admin notes must not become unreviewed public educational content.

### Planning notes — privacy

Admin access is still a privacy boundary—minimize roles; log exports/deletes.

### Planning notes — accessibility

Admin UI also targets WCAG 2.2 AA planning expectations where feasible for launch.

### Planning notes — future compatibility

Status fields and Person IDs should import cleanly into a future platform without building it now.

### Planning notes — public trust

Organizers handling data carefully is part of the public promise.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
