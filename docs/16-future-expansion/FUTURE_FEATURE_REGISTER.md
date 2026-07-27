# Future Feature Register

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

**Deferred feature register. Items listed here are not authorized for launch implementation** unless and until Steve issues a written scope change, related roadmaps/ADRs are updated, and appropriate gates for that future program are followed. This register prevents idea loss without permitting scope creep during Phase 0 or the 24-hour launch sprint.

## Purpose

Provide a single inventory of deferred and parked capabilities spanning volunteer management, field organizing, referendum readiness, legislative networks, and training/town halls—so Burt and Ernie can log ideas without building them, and Steve can prioritize later.

## Scope

- Register of deferred capabilities with status, source roadmap, and launch exclusion flag
- Rules for adding items during sprints
- Promotion path from register → approved program → implementation
- Explicit global statement that register items are not launch work

## Out of scope

- Treating register entries as sprint tasks for launch
- Implementing items because they appear “small”
- Paid-canvasser or contradictory out-of-state money solicitation flows
- Any feature that would publish private supporter data publicly

## Dependencies

- All roadmaps in `docs/16-future-expansion/`
- `SCOPE_BOUNDARIES.md`
- `CHANGE_CONTROL_PROTOCOL.md`
- `POST_LAUNCH_OBSERVATION_PLAN.md` learning capture
- Privacy/security docs for future impact assessment

## Decisions already made

1. Deferred scope list in `SCOPE_BOUNDARIES.md` is binding for launch.
2. New ideas during launch are logged here (or in decisions), not built.
3. **Every register item is deferred / not authorized for launch implementation by default.**
4. Steve approval required to promote an item into active build scope.
5. Architecture may remain compatible without implementing deferred features.
6. Documentation gate CLOSED; registering ideas is allowed.

## Open questions

1. Steve’s preferred prioritization method (RICE, simple MoSCoW, or executive order).
2. Whether a separate post-launch program charter will supersede parts of this register.
3. Funding/resourcing assumptions for the first deferred wave.
4. Which deferred item is first after launch stabilization.

## Required outputs

### Register rules

1. Add an ID, name, summary, linked roadmap, and status.
2. Status values: `Deferred`, `Blocked on launch`, `Under consideration`, `Approved for future program`, `Rejected`.
3. `Deferred` and `Blocked on launch` mean **not authorized for launch implementation**.
4. Only `Approved for future program` plus Steve authorization unlocks planning-to-build transition for that item.
5. Rejected items remain listed for history.

### Initial register

| ID | Feature | Summary | Roadmap | Status |
|---|---|---|---|---|
| FF-001 | Volunteer CRM | Full volunteer records beyond intake review | `VOLUNTEER_MANAGEMENT_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-002 | Shift scheduling | Volunteer shift create/signup/reminders | `VOLUNTEER_MANAGEMENT_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-003 | Advanced RBAC | Fine-grained roles beyond basic admin | `VOLUNTEER_MANAGEMENT_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-004 | Volunteer self-service accounts | End-user logins for volunteers | `VOLUNTEER_MANAGEMENT_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-005 | Turf / canvass management | Walk lists and turf cutting | `FIELD_ORGANIZING_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-006 | Phone banking | Dialer workflows | `FIELD_ORGANIZING_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-007 | Peer-to-peer texting | P2P text platforms | `FIELD_ORGANIZING_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-008 | Petition circulation management | Packet tracking for circulators | `REFERENDUM_READINESS_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-009 | Signature validation | Petition signature checking workflows | `REFERENDUM_READINESS_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-010 | Voter-file matching | Match intakes to voter file | `FIELD_ORGANIZING_ROADMAP.md` / data future | Deferred — not authorized for launch implementation |
| FF-011 | Legislative action automation | Alerts, whip tools, bill-tracking product | `LEGISLATIVE_ACTION_NETWORK_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-012 | Training LMS | Courses, progress, certifications | `TRAINING_AND_TOWN_HALL_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-013 | Internal messaging | Organizer chat/inbox product | `TRAINING_AND_TOWN_HALL_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-014 | Event operations suite | Full town-hall RSVP/logistics platform | `TRAINING_AND_TOWN_HALL_ROADMAP.md` | Deferred — not authorized for launch implementation |
| FF-015 | Donor-management platform | Donor CRM | Scope boundaries exclusion | Deferred — not authorized for launch implementation |
| FF-016 | Full campaign OS | Combined operating system | Scope boundaries exclusion | Deferred — not authorized for launch implementation |

### Promotion path

```text
Idea logged → Steve reviews → Approved for future program → ADR/docs updated → Build only under that program’s authorization
```

Never:

```text
Idea logged → built during launch because there was time
```

## Acceptance criteria

- Global and per-item deferred / not authorized for launch implementation language present
- Initial register covers scope-boundaries deferred list
- Add/promote rules defined
- Roadmaps cross-linked
- No item marked as launch-required

## Documentation-gate impact

The register is mandatory future-expansion evidence for scope-control audits. Its completeness strengthens the documentation gate’s ability to prove deferred work is documented—not implemented. It does not authorize implementation of listed features for launch.

## Related documents

- `VOLUNTEER_MANAGEMENT_ROADMAP.md`
- `FIELD_ORGANIZING_ROADMAP.md`
- `REFERENDUM_READINESS_ROADMAP.md`
- `LEGISLATIVE_ACTION_NETWORK_ROADMAP.md`
- `TRAINING_AND_TOWN_HALL_ROADMAP.md`
- `docs/00-governance/SCOPE_BOUNDARIES.md`
- `docs/00-governance/CHANGE_CONTROL_PROTOCOL.md`
- `docs/15-launch/POST_LAUNCH_OBSERVATION_PLAN.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
DEFERRED SCOPE: NOT AUTHORIZED FOR LAUNCH IMPLEMENTATION
```
