# Security Tests

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 security test specification derived from the threat model and privacy boundary. Execution against a live app awaits gate PASS and authorization; secret-scanning and repo hygiene checks may apply earlier to documentation phases.

## Purpose

Prove that admin routes are protected, private intake data cannot be read publicly, secrets are absent from Git, exports are authorized, and common web risks on launch surfaces are checked before go-live.

## Scope

- AuthN/AuthZ negative tests for admin
- Public PII exposure scans
- Secret leakage checks in repository and build artifacts
- CSRF/session basics appropriate to chosen stack (post-ADR)
- Rate limiting/abuse smoke for forms
- Deploy pipeline integrity smoke (branch protections when configured)
- Dependency vulnerability review when lockfiles exist (post-implementation)

## Out of scope

- Full penetration test engagement unless Steve commissions one
- Testing deferred CRM integrations
- Destructive production attacks
- Selecting final SAST/DAST vendors in this document

## Dependencies

- `docs/11-security-privacy/THREAT_MODEL.md`
- `ADMIN_ACCESS_SECURITY.md`
- `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `FORM_AND_DATA_TESTS.md`
- `docs/14-deployment/ENVIRONMENT_VARIABLE_PLAN.md`

## Decisions already made

1. Security-by-obscurity is insufficient for admin.
2. Secrets must not be in Git.
3. Public/private boundary is testable and blocking.
4. False reporting of security posture is forbidden.
5. Incident plan covers confirmed failures in production.
6. Gate CLOSED; no product attack surface should exist yet beyond docs/repo.

## Open questions

1. Whether Steve requires an external pen-test before broad launch or only after soft launch.
2. Branch protection and required reviews on GitHub once remote exists.
3. Security header baseline for Netlify once site exists.
4. Bug-reporting contact published on the site.

## Required outputs

### Test cases

| ID | Case | Pass condition |
|---|---|---|
| SEC-01 | Admin without auth | Sensitive admin pages/APIs deny access |
| SEC-02 | Privilege | Non-admin identities cannot export or mutate intakes |
| SEC-03 | Session | Logout invalidates session; cookies secure attributes in prod |
| SEC-04 | Public PII | No intake PII in public routes, sitemaps, or static bundles |
| SEC-05 | Secrets in Git | No API keys/passwords/tokens committed |
| SEC-06 | Env exposure | Client bundle lacks server secrets |
| SEC-07 | Form abuse | Basic rate limit or equivalent control observed |
| SEC-08 | Export | CSV requires auth; not world-readable URL |
| SEC-09 | Headers/TLS | Hosted site serves HTTPS; baseline headers per ADR when set |
| SEC-10 | Dependency review | Known critical vulns in direct deps addressed or waived by Steve |
| SEC-11 | Content integrity | Unauthorized publish path blocked (deploy from trusted pipeline) |

### Pre-implementation checks (allowed now)

- Repository secret pattern scans on docs/scripts
- Confirm no application secret files staged
- H-drive compliance (related operational security of workspace)

## Acceptance criteria

- Cases trace to threat model assets
- Boundary and admin tests are mandatory blockers
- Pre-implementation vs post-implementation checks separated
- No vendor lock-in presented as final
- Evidence stored under `H:\citizens\reports\` when run

## Documentation-gate impact

Mandatory security testing input. Passing doc audit on this plan is required for gate readiness; it is not a passing pen-test.

## Related documents

- `docs/11-security-privacy/THREAT_MODEL.md`
- `docs/11-security-privacy/INCIDENT_RESPONSE_PLAN.md`
- `MASTER_TEST_PLAN.md`
- `H_DRIVE_COMPLIANCE_TEST.md`
- `FORM_AND_DATA_TESTS.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
