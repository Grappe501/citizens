# Role Model Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 planning for launch administrative roles and permissions. Not an implemented RBAC system. Public supporter accounts are not launch-default. Advanced permission matrices for volunteer CRM are deferred and not launch-authorized. Research not claimed complete. Gate closed.

## Purpose

Define minimal launch roles—Owner, Administrator, Data reviewer, Leadership reviewer, Read-only analyst—so access to private intake data stays least-privilege while enabling intake-and-review operations.

## Scope

- Launch role definitions and permission matrix at planning level
- Separation of public users vs admin users
- Rules for export, deletion, consent mutation, and leadership decisions
- Explicit deferral of advanced CRM roles

## Out of scope

- Implementing SSO/RBAC code now
- Volunteer rank hierarchies, canvasser roles, SMS operator roles (not launch-authorized)
- Granting public users admin-equivalent access

## Dependencies

- `LAUNCH_ADMIN_SCOPE.md`, `RECORD_REVIEW_WORKFLOW.md`, `EXPORT_AND_DELETION_WORKFLOW.md`
- `../00-governance/PROJECT_CHARTER.md` (Steve as owner/final authority)
- `../07-data/PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../11-security-privacy/` (planned)

## Decisions already made

- Launch roles (planning set): Owner; Administrator; Data reviewer; Leadership reviewer; Read-only analyst.
- Steve is project owner and final authority on credentials and gate authorization; Owner role in software should map to that accountability when implemented.
- Public users do not receive accounts at launch unless later approved.
- Least privilege: not everyone who can review volunteers can export everything or delete records.
- Fabricating consent is prohibited for all roles.
- Publishing private addresses to public pages is prohibited for all roles (no permission exists).
- Advanced role permissions for a full volunteer platform are deferred and not launch-authorized.

## Open questions

- Whether Leadership reviewer is a subset permission of Administrator or a distinct login role.
- MFA policy by role.
- Break-glass emergency access procedure documentation depth.

## Required outputs

### Role summaries

| Role | Intent |
|---|---|
| Owner | Full admin configuration authority; credential governance; deletion oversight; aligns with Steve’s ownership accountability |
| Administrator | Operate intake console: review, status, notes, county views, managed exports |
| Data reviewer | Review signups/pledges/volunteers/town halls/legislative reports; notes; limited status updates |
| Leadership reviewer | Focused queue for leadership applications; status decisions; notes |
| Read-only analyst | View aggregates and limited records without export/delete by default |

### Permission matrix (planning)

| Permission | Owner | Administrator | Data reviewer | Leadership reviewer | Read-only |
|---|---|---|---|---|---|
| Login to admin | Yes | Yes | Yes | Yes | Yes |
| View dashboard totals | Yes | Yes | Yes | Yes | Yes |
| View person PII | Yes | Yes | Yes | Yes (applicants + related) | Limited/Yes policy |
| Edit notes | Yes | Yes | Yes | Yes | No |
| Update non-leadership statuses | Yes | Yes | Yes | Limited | No |
| Update leadership statuses | Yes | Yes | No | Yes | No |
| Consent review (read) | Yes | Yes | Yes | Yes | Yes |
| Consent fabricate/edit unchecked→checked | No | No | No | No | No |
| Record consent revocation from verified request | Yes | Yes | Limited | Limited | No |
| CSV export | Yes | Yes | Policy-limited | Policy-limited | No default |
| Deletion execute | Yes | Limited/Yes | No | No | No |
| Publish address publicly | No | No | No | No | No |
| Manage admin users | Yes | Limited | No | No | No |
| Schedule shifts / turf | No | No | No | No | No |

### Public vs admin identity

```text
Public visitor → no account (launch default)
Admin user → authenticated role above
```

### Credential hygiene (planning)

- Unique logins; no shared passwords in chat.
- Secrets outside Git.
- Revoke promptly when organizers leave.

## Acceptance criteria

- Five launch roles defined with matrix; consent fabrication and public address publish denied to all; deferred CRM roles excluded; public accounts not launch-default.
- Gate closed; not implemented.

## Documentation-gate impact

Supports security and admin scope audits. Auth ADR still required before build. Gate remains CLOSED.

## Related documents

- `LAUNCH_ADMIN_SCOPE.md`
- `ADMIN_USER_JOURNEYS.md`
- `EXPORT_AND_DELETION_WORKFLOW.md`
- `FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md`
- `../00-governance/ERNIE_BURT_STEVE_PROTOCOL.md`

### Planning notes — legal accuracy risks

Role names must not imply state office or legal authority.

### Planning notes — privacy

Least privilege is a privacy control.

### Planning notes — accessibility

Role-gated UI still needs accessible patterns when built.

### Planning notes — future compatibility

Keep role IDs stable when expanding later under change control—without implementing advanced permissions now.

### Planning notes — public trust

Tight admin roles reduce breach blast radius and insider misuse.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
