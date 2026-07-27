# Volunteer Management Roadmap

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

**Deferred roadmap. Not authorized for launch implementation.** Binding as a future-expansion planning artifact only. Launch remains limited to intake-and-review admin capabilities. Building a full volunteer-management platform during the launch sprint or while the documentation gate is CLOSED is prohibited.

## Purpose

Describe the intended later volunteer-management platform so launch data architecture can remain compatible—without authorizing CRM, scheduling, or self-service volunteer account work in the first public release.

## Scope

- Deferred capability themes: volunteer profiles, assignments, hours, communication preferences advanced beyond launch consent, leadership hierarchies
- Compatibility notes for launch intake fields
- Sequencing assumptions after Steve authorizes a post-launch program
- Explicit non-authorization statements for current phases

## Out of scope

- Implementing any deferred volunteer-management features now
- Expanding launch admin into a full CRM “quietly”
- Paid-canvasser program workflows
- Voter-file matching as a launch dependency

## Dependencies

- `SCOPE_BOUNDARIES.md` deferred list
- `FUTURE_FEATURE_REGISTER.md`
- Data future-compatibility notes under `docs/07-data/` as authored
- Privacy/consent models (future features must not violate them)
- Steve written scope change before any build

## Decisions already made

1. Full volunteer CRM is deferred from launch.
2. Launch admin is intake-and-review only.
3. Architecture may anticipate future needs without implementing them.
4. Steve must approve scope expansion via change control.
5. **Deferred / not authorized for launch implementation.**
6. Documentation gate CLOSED; roadmap writing is allowed, coding these features is not.

## Open questions

1. Priority order among CRM modules after launch stabilization.
2. Whether volunteer self-service accounts are desired in the first post-launch wave.
3. Data migration path from launch intake tables to CRM entities.
4. Integration boundaries for future messaging tools.

## Required outputs

### Deferred capability outline

| Theme | Examples | Launch status |
|---|---|---|
| Volunteer CRM | Rich profiles, history, tags | Deferred — not authorized for launch implementation |
| Scheduling | Shifts, signups, reminders | Deferred — not authorized for launch implementation |
| Org structure | Roles beyond basic admin | Deferred — not authorized for launch implementation |
| Self-service | Volunteer logins | Deferred — not authorized for launch implementation |

### Compatibility guidance for launch (design only)

- Prefer stable person identifiers and consent records that future CRM can import.
- Avoid inventing dozens of unused launch fields “for later.”
- Keep public/private boundary intact when CRM arrives.

### Authorization gate for this roadmap

Work enters build backlog only when:

1. Launch is stable,
2. Steve issues written scope approval,
3. Docs/ADRs updated,
4. Documentation/implementation gates appropriate to that future program are followed.

## Acceptance criteria

- Document states deferred / not authorized for launch implementation prominently and repeatedly where required
- Launch vs future capabilities are separated
- Steve authorization path is explicit
- No implementation tasks disguised as launch requirements
- Register cross-link present

## Documentation-gate impact

Future-expansion documentation is required so gate audits can confirm deferred scope is documented and not smuggled into launch. Completing this roadmap must never be interpreted as authorization to implement it for launch.

## Related documents

- `FUTURE_FEATURE_REGISTER.md`
- `FIELD_ORGANIZING_ROADMAP.md`
- `docs/00-governance/SCOPE_BOUNDARIES.md`
- `docs/11-security-privacy/PRIVACY_MODEL.md`
- `docs/09-admin/README.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
DEFERRED SCOPE: NOT AUTHORIZED FOR LAUNCH IMPLEMENTATION
```
