# Threat Model

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 security planning threat model for the launch product. Assumes education site + intake + admin intake-and-review. Does not authorize security tooling implementation or production hardening work while the gate is CLOSED.

## Purpose

Identify credible threats to confidentiality, integrity, and availability of Citizens launch systems and data; map them to mitigations that must appear in design and later tests; and keep deferred platform attack surface out of the launch design so unused CRM features are not introduced “for later.”

## Scope

- Assets: public content integrity, private intake PII, admin access, deploy pipeline, secrets, reputation/legal accuracy
- Adversaries: opportunistic attackers, credential stuffers, scrapers, malicious insiders with stolen admin access, supply-chain risks on dependencies (post-implementation)
- STRIDE-style analysis at planning granularity
- Launch-boundary threats only, with notes where deferred features would expand risk

## Out of scope

- Penetration-test execution during documentation-only phases
- Selecting a WAF vendor as final
- Modeling full volunteer CRM, turf apps, or voter-file systems as if they were launching
- Physical security of Steve’s personal devices beyond ordinary secret-handling guidance

## Dependencies

- `SYSTEM_CONTEXT.md`, `INTEGRATION_BOUNDARIES.md`
- Sibling privacy and admin security docs in this folder
- `SCOPE_BOUNDARIES.md`, `H_DRIVE_ONLY_PROTOCOL.md`
- `docs/13-testing/SECURITY_TESTS.md`
- `INCIDENT_RESPONSE_PLAN.md`

## Decisions already made

1. Private supporter data must not appear on public pages.
2. Admin is privileged intake-and-review only at launch.
3. Secrets must not be committed to Git.
4. GitHub→Netlify is the deploy path; false deploy success reporting is forbidden.
5. Documentation gate CLOSED; no production attack-surface expansion via unauthorized code.
6. Minimization of collection reduces breach impact.

## Open questions

1. What MFA requirement will Steve mandate for all production admin users?
2. What IP allowlisting or additional admin network controls, if any, are desired beyond auth?
3. What is the maximum acceptable RTO/RPO for site restore after a bad deploy or content integrity incident?
4. Who is on-call for security incidents during soft launch?

## Required outputs

### Assets

| Asset | Impact if compromised |
|---|---|
| Public educational content | Misinformation, legal exposure, trust loss |
| Intake PII and consent records | Privacy harm, legal/regulatory exposure |
| Admin credentials / sessions | Mass export or silent alteration of records |
| Deploy pipeline / GitHub | Malicious code or secret exfiltration |
| Domain/DNS | Phishing, brand hijack |

### Threat → mitigation map (launch)

| Threat | Example | Required design mitigations |
|---|---|---|
| Spoofing | Fake admin login | Strong auth (ADR), session controls, lockout/rate limits |
| Tampering | Edited citations on production | Reviewed content pipeline, deploy from trusted `main`, rollback plan |
| Repudiation | Admin denies export | Audit log of privileged actions |
| Information disclosure | PII on public JSON/routes | Public/private boundary tests; least data in client bundles |
| Denial of service | Form spam floods | Rate limits, abuse controls, hosting protections |
| Elevation of privilege | Visitor hits admin APIs | AuthZ on all admin operations; no security-by-obscurity |
| Supply chain | Malicious dependency | Lockfiles when authorized; review; minimize deps |
| Social engineering | Phish Steve for secrets | Steve-only secret handling; no secrets in chat commits |

### Explicit non-goals for launch threat reduction

Do not “reduce risk” by building deferred CRM modules early. Unused surface area increases risk.

## Acceptance criteria

- Assets, threats, and mitigations cover public site, intake, admin, and deploy pipeline
- PII disclosure paths are called out
- Deferred systems are excluded from launch attack surface by design
- Security tests and incident plan trace to this model
- No claim that pen-tests already passed

## Documentation-gate impact

Threat model is a mandatory security-domain gate input. Completing it does not authorize implementing controls in application code.

## Related documents

- `PRIVACY_MODEL.md`
- `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `ADMIN_ACCESS_SECURITY.md`
- `INCIDENT_RESPONSE_PLAN.md`
- `docs/13-testing/SECURITY_TESTS.md`
- `docs/14-deployment/ROLLBACK_PLAN.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
