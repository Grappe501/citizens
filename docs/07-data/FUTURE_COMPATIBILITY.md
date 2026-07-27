# Future Compatibility

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 planning for data expandability toward a deferred volunteer-management platform. This document reserves concepts; it does **not** authorize building those features. Deferred volunteer CRM features are not launch-authorized. Research not claimed complete. Gate closed.

## Purpose

Ensure launch intake data and identifiers can later support teams, assignments, training, shifts, events, contact history, petition tooling, turf, communications history, permissions, and audit logs—without implementing those systems in the first release or forcing public users into CRM accounts now.

## Scope

- Reserved future entity families and extension points on Person and County
- Rules that keep launch schema from painting the project into silos
- Explicit statement of what remains deferred and not launch-authorized
- Compatibility with consent purpose separation when automation arrives later

## Out of scope

- Implementing volunteer CRM features, migrations for shifts/turf, or volunteer self-service accounts
- Promising delivery dates for the future platform
- Expanding launch admin into a campaign OS during the sprint because “time remains”

## Dependencies

- `DATA_STRATEGY.md`, `CONCEPTUAL_ENTITY_MODEL.md`
- `../09-admin/FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md`
- `../00-governance/SCOPE_BOUNDARIES.md`, `CHANGE_CONTROL_PROTOCOL.md`
- `../16-future-expansion/README.md`

## Decisions already made

- Launch may anticipate future capabilities in architecture and documentation only.
- Deferred capabilities include: full volunteer CRM; shift scheduling; turf; petition circulation management; phone banking; peer-to-peer texting; automated communications; volunteer accounts; advanced role permissions; training platform; internal messaging; canvass management; petition signature validation; voter-file matching; donor-management platform; full campaign OS.
- Launch uses one Person hub so future assignments reference Person IDs rather than form-specific silos.
- Interest and skills vocabularies should be stable enums/taxonomies where practical.
- Consent purposes must remain separable so later automation cannot claim broader permission than captured.
- Public site remains education + intake; future volunteer tools may be separate authenticated surfaces under later authorization.
- Steve’s written scope change is required before deferred features become launch scope.

## Open questions

- Whether future platform lives in the same deployable app or a sibling system sharing a database.
- Event/attendance model granularity.
- How petition circulator workflows interact with Arkansas legal procedure once researched (research not complete).

## Required outputs

### Extension map (reserved, not built)

| Future concept | Launch hook |
|---|---|
| Teams / organizers | Person roles + admin notes; no team graph yet |
| Assignments | Stable Person and County IDs |
| Training | Skills/interests fields as precursors |
| Shifts / events / attendance | Town-hall interest ≠ event management; keep separate future tables |
| Volunteer hours | Do not fake hour fields at launch |
| Contact history | Consent + optional legislative action reports only at launch |
| Relationship strength | Not scored at launch |
| Petition signature tracking | Pledge interest flags only; no signature validity engine |
| Petition circulators | Volunteer interest option; no circulator OS |
| Turf | County-level coverage only at launch |
| Legislative districts | Geography model reserves future attributes |
| Action campaigns | Form source page + campaign codes optional later |
| Communications history | Consent versioning now; message log later |
| Permissions / audit logs | Minimal admin auth now; richer RBAC later |
| Volunteer accounts | Not launch-default |

### Compatibility rules for launch design

1. Do not store pledges in a disconnected spreadsheet-only mindset without Person IDs in the planned system of record.
2. Do not overload “status” fields to mean shift attendance.
3. Do not publicly display future CRM fields.
4. Do not capture consent text that claims “all future products forever” without purpose limits.
5. Do not implement deferred tables “empty for later” in ways that imply product readiness in the public UI.

### Change control reminder

New ideas discovered during documentation or sprint time are logged under future expansion or ADRs; they are not implemented until Steve authorizes a scope change.

## Acceptance criteria

- Reserved future concepts listed with launch hooks.
- Clear statement that deferred volunteer CRM features are not launch-authorized.
- Consent separability and Person-hub rules included.
- Gate closed; no implementation of deferred features.

## Documentation-gate impact

Required evidence that future-expansion boundaries exist for scope-control audits. Gate remains CLOSED; this file must not be misread as authorization.

## Related documents

- `../09-admin/FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md`
- `../00-governance/SCOPE_BOUNDARIES.md`
- `CONCEPTUAL_ENTITY_MODEL.md`
- `../16-future-expansion/README.md`
- `DATA_STRATEGY.md`

### Planning notes — legal accuracy risks

Future petition tools must wait for verified Arkansas procedure research before public operational claims.

### Planning notes — privacy

Future contact history increases sensitivity; launch consent must not blank-check it.

### Planning notes — accessibility

Future authenticated apps will need their own AA plan; public site AA remains required now as planning.

### Planning notes — future compatibility

This document is the compatibility contract; physical schema ADRs must cite it.

### Planning notes — public trust

Do not advertise a volunteer platform that is not launch-authorized as if it were already live.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
