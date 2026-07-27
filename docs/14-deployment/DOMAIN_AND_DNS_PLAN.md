# Domain and DNS Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 plan for production domain selection, DNS attachment to Netlify, TLS expectations, and cutover timing. Domain registration and DNS edits are Steve account-level actions. No production domain cutover is authorized solely by this document while the gate is CLOSED and the application is unimplemented.

## Purpose

Coordinate hostname strategy (apex and `www`), DNS records for Netlify, HTTPS, preview vs production hostnames, and soft-launch cutover so public traffic does not hit an unfinished or legally unverified site.

## Scope

- Hostname roles: production, optional staging/preview aliases
- DNS record types typically required for Netlify (documentation level)
- TLS/HTTPS expectations
- Cutover prerequisites tied to launch and legal gates
- Apex vs www canonicalization planning
- Failure/rollback notes if DNS points too early

## Out of scope

- Burt registering domains on Steve’s behalf without request
- Final choice of registrar product as a stack decision
- Email DNS (SPF/DKIM/DMARC) beyond noting it becomes required if transactional email launches
- Declaring a live marketing launch without checklist PASS

## Dependencies

- `NETLIFY_SETUP.md`
- `docs/15-launch/LAUNCH_CHECKLIST.md`
- `docs/15-launch/SOFT_LAUNCH_PLAN.md`
- `docs/15-launch/LEGAL_VERIFICATION_GATE.md`
- `ROLLBACK_PLAN.md`
- `ADR-002-github-netlify-deployment.md`

## Decisions already made

1. Netlify hosts the public site when connected; DNS should target that host at cutover.
2. Steve performs account-level domain/DNS actions.
3. HTTPS is required for production.
4. Soft launch may use a Netlify subdomain before custom domain cutover.
5. Legal verification and content freeze apply before broad public promotion of a custom domain.
6. Gate CLOSED; planning only.

## Open questions

1. Exact production hostname Steve will use.
2. Whether `www` or apex is canonical.
3. Whether a separate staging hostname is desired beyond Netlify previews.
4. Email-sending domain alignment if transactional email is enabled.

## Required outputs

### Hostname roles

| Role | Purpose | Cutover rule |
|---|---|---|
| Netlify default subdomain | Technical previews and early verification | Allowed when site connected; not a substitute for legal gate on content claims |
| Production custom domain | Public brand entry | Only after launch checklist + legal verification gate allow |
| Optional staging hostname | Stakeholder review | Non-production data rules apply |

### DNS planning checklist (Steve-executed when ready)

1. Decide canonical host.
2. In Netlify, start domain configuration to learn required records.
3. At registrar/DNS host, create required records only.
4. Wait for propagation; confirm TLS issued.
5. Set redirect from non-canonical host to canonical.
6. Verify HTTPS and basic smoke tests.
7. Burt records Deployment URL accurately in BUILD RETURN.

### Early-pointing risk control

Do not point the public marketing domain at an incomplete site that still fails legal or accessibility blockers. Prefer soft launch on preview URL until gates clear.

## Acceptance criteria

- Steve/Burt responsibility split is clear
- Custom domain cutover prerequisites reference launch/legal gates
- HTTPS required
- Soft-launch-via-subdomain option documented
- No invented final hostname presented as already purchased if unknown

## Documentation-gate impact

Domain/DNS planning is a deployment launch-readiness input. DNS cutover is explicitly not documentation-gate passage and remains unauthorized as a public launch act until launch docs say otherwise.

## Related documents

- `NETLIFY_SETUP.md`
- `docs/15-launch/SOFT_LAUNCH_PLAN.md`
- `docs/15-launch/LAUNCH_CHECKLIST.md`
- `ROLLBACK_PLAN.md`
- `docs/15-launch/LEGAL_VERIFICATION_GATE.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
