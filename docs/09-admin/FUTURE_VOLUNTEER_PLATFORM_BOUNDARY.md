# Future Volunteer Platform Boundary

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 hard-boundary document separating launch intake-and-review admin from a future volunteer-management platform. Deferred volunteer CRM features are **not launch-authorized**. This file must not be read as permission to build those features. Research not claimed complete. Gate closed; application implementation not authorized.

## Purpose

Prevent scope creep during documentation and any future sprint pressure by listing deferred capabilities, stating what launch admin may do instead, and requiring Steve’s written scope change plus documentation updates before deferred work becomes authorized.

## Scope

- Explicit deferred feature inventory
- Launch-allowed substitutes (intake fields, manual follow-up)
- Data compatibility pointers without implementing CRM
- Change-control requirements to cross the boundary
- Communication rules (do not advertise deferred tools as live)

## Out of scope

- Designing full CRM UX or schemas for implementation now
- Building any deferred feature “empty for later” behind public navigation
- Paid-canvasser systems (separately excluded by charter)

## Dependencies

- `../00-governance/SCOPE_BOUNDARIES.md`, `CHANGE_CONTROL_PROTOCOL.md`, `DOCUMENTATION_GATE.md`
- `LAUNCH_ADMIN_SCOPE.md`, `ROLE_MODEL_PLAN.md`
- `../07-data/FUTURE_COMPATIBILITY.md`, `DATA_STRATEGY.md`
- `../16-future-expansion/README.md`

## Decisions already made

- Initial admin is an **intake-and-review console**, not a complete volunteer-management platform.
- Deferred and **not launch-authorized**: full volunteer CRM; shift scheduling; turf; petition circulation management; phone banking; peer-to-peer texting; automated communications; volunteer accounts; advanced role permissions; training platform; internal messaging; canvass management; petition signature validation; voter-file matching; donor-management platform; full campaign operating system.
- Launch may collect classifications and interests that a future platform could use later.
- Silence during a sprint is not permission to expand into deferred features.
- Public site must not present deferred tools as available.
- Crossing this boundary requires written note in decisions/status, Steve approval, and updates to scope documents.

## Open questions

- Sequencing of which deferred module should come first after launch (logged for future expansion, not decided here as authorization).
- Same app vs sibling app for the future platform.

## Required outputs

### Boundary table

| Capability | Launch posture |
|---|---|
| Intake forms + Person hub | Allowed (after gate PASS + Steve auth to implement) |
| Admin review, notes, statuses, exports | Allowed at launch scope |
| County aggregate public + admin coverage | Allowed |
| Consent capture/review | Allowed |
| Shift scheduling | Deferred — not launch-authorized |
| Turf / walk lists / canvass routes | Deferred — not launch-authorized |
| Phone banking dialer | Deferred — not launch-authorized |
| P2P texting product | Deferred — not launch-authorized |
| Automated drip/blast console | Deferred — not launch-authorized |
| Volunteer self-service accounts | Deferred — not launch-authorized |
| Advanced RBAC / team graphs | Deferred — not launch-authorized |
| Training LMS | Deferred — not launch-authorized |
| Internal team messaging | Deferred — not launch-authorized |
| Petition signature validation engine | Deferred — not launch-authorized |
| Voter-file matching | Deferred — not launch-authorized |
| Donor management platform | Deferred — not launch-authorized |

### Launch substitutes (human process)

- Scheduling → offline spreadsheets/calendar until platform authorized
- Turf → county-level gap lists in admin only
- Banking → personal phone calls only with consented numbers, manually
- Training → links to educational site content, not an LMS

### Data bridge (documentation only)

Follow `../07-data/FUTURE_COMPATIBILITY.md`: stable Person IDs, interest taxonomies, separable consents. Do not create public CRM screens.

### Change-control gate to cross boundary

1. Written proposal in `docs/17-decisions/` and/or `PROJECT_STATUS.md` and future-expansion docs.
2. Steve explicit approval.
3. Update `SCOPE_BOUNDARIES.md`, this file, launch checklist, and related plans.
4. If application work would be involved, documentation gate rules still apply for new domains as required.

### Messaging rule

Do not tell volunteers “log into the volunteer portal” if that portal is deferred. Do not put deferred routes in the public nav “grayed out” as fake promises.

## Acceptance criteria

- Deferred inventory explicit with **not launch-authorized** language.
- Launch substitutes and change-control path documented.
- No implementation of deferred features authorized by this document.
- Gate closed banners present.

## Documentation-gate impact

Essential for scope-control audits. Misreading this as a build ticket must be rejected. Gate remains CLOSED; application implementation NOT AUTHORIZED.

## Related documents

- `../00-governance/SCOPE_BOUNDARIES.md`
- `../07-data/FUTURE_COMPATIBILITY.md`
- `LAUNCH_ADMIN_SCOPE.md`
- `../16-future-expansion/README.md`
- `../00-governance/CHANGE_CONTROL_PROTOCOL.md`

### Planning notes — legal accuracy risks

Future petition tools still require verified Arkansas procedure research before operational claims—research not complete.

### Planning notes — privacy

Future CRM increases data sensitivity; launch consent must not blank-check it.

### Planning notes — accessibility

Future authenticated tools need their own AA plan under later authorization.

### Planning notes — future compatibility

This boundary protects clean architecture by forbidding half-built CRM in launch.

### Planning notes — public trust

Promise only what launch can deliver: education, honest intake, careful review.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
