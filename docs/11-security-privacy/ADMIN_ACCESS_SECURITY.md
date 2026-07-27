# Admin Access Security

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 plan for securing the launch admin intake-and-review console. Does not select a final auth vendor and does not authorize building admin UI while the gate is CLOSED.

## Purpose

Define authentication, authorization, session, audit, and export controls for launch admin capabilities listed in scope boundaries—so privileged access stays least-privilege, reviewable, and distinct from deferred advanced role systems.

## Scope

- Launch admin capabilities: secure login, dashboard totals, recent signups, record review, county coverage, search/filter/status/notes, CSV export, duplicate warning, consent review
- AuthN/AuthZ principles, session lifetime expectations, MFA posture as a requirement to decide
- Audit events for privileged actions
- Separation from public site and from future volunteer self-service accounts

## Out of scope

- Advanced multi-role permission matrices of a full campaign OS (deferred)
- Volunteer user accounts and internal messaging (deferred)
- Implementing auth code or inviting production users before gate PASS
- Shared “team password” as an accepted long-term pattern

## Dependencies

- `SCOPE_BOUNDARIES.md`
- `THREAT_MODEL.md`, `PRIVACY_MODEL.md`, `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `docs/09-admin/` planning as authored
- `docs/10-technical-architecture/INTEGRATION_BOUNDARIES.md`
- `docs/13-testing/SECURITY_TESTS.md`

## Decisions already made

1. Launch admin is an intake-and-review console, not a volunteer-management platform.
2. Admin routes and APIs require authentication; obscurity is insufficient.
3. CSV export and consent review are privileged.
4. Secrets and admin credentials are not stored in Git.
5. Auditability of privileged actions is required by the threat model.
6. Deferred advanced roles must not be half-built at launch without Steve authorization.

## Open questions

1. MFA enforcement timeline for all production admin users (required answer before go-live).
2. How many admin seats exist at soft launch and who owns offboarding.
3. Session idle timeout and absolute session lifetime Steve will accept.
4. Whether exports require re-auth or dual control for bulk downloads.

## Required outputs

### Control requirements

| Control | Launch requirement |
|---|---|
| Authentication | Unique credentials per admin; strong auth via accepted ADR |
| MFA | Steve decision required before production; plan assumes MFA is the default target |
| Authorization | Only authenticated admins perform review/export; no anonymous admin APIs |
| Sessions | Secure cookies/tokens; logout; idle timeout |
| Transport | TLS on all admin traffic in hosted environments |
| Audit | Log login success/failure, exports, bulk status changes, record deletes if allowed |
| Export | Explicit action; treat files as sensitive; no public URLs for CSV |
| Separation | Admin app/routes not linked as marketing CTAs without auth gate |

### Capability-to-risk notes

- **Duplicate warning:** Useful; must not become a public enumeration tool.
- **Notes:** May contain sensitive judgments; admin-private forever at launch.
- **County coverage:** Identifiable drill-downs stay admin-only.

### Offboarding

When an admin leaves, access must be revoked promptly; sessions invalidated; ownership of exports reviewed.

## Acceptance criteria

- Launch capabilities map to controls in the table
- Deferred advanced RBAC is explicitly not required for launch but also not fake-implemented
- Audit events list covers login and export at minimum
- Security tests can verify unauthenticated access is denied
- No auth vendor locked without ADR

## Documentation-gate impact

Admin access security is a mandatory security and admin-domain gate input. Implementation of admin auth remains unauthorized until PASS + Steve authorization.

## Related documents

- `THREAT_MODEL.md`
- `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `INCIDENT_RESPONSE_PLAN.md`
- `docs/09-admin/README.md`
- `docs/13-testing/SECURITY_TESTS.md`
- `docs/10-technical-architecture/STACK_DECISION_FRAMEWORK.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
