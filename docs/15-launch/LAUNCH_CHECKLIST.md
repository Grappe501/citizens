# Launch Checklist

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 go-live checklist spanning documentation gate, legal, content, accessibility, security, tests, deploy, and Steve authorization. During Phase 0, completing this file means the checklist exists; unchecked implementation items remain incomplete until after gate PASS.

## Purpose

Provide a single ordered checklist Steve can use for go/no-go, with Ernie-auditable evidence pointers, so schedule pressure never skips legal accuracy, privacy, or accessibility blockers.

## Scope

- Pre-implementation documentation gate items
- Pre-soft-launch and pre-broad-launch technical/content items
- Explicit blockers vs advisory items
- Cross-links to specialized gates (legal, content freeze, a11y)
- Post-checklist observation handoff

## Out of scope

- Self-authorization by Burt
- Launching deferred volunteer-platform features
- Treating Netlify subdomain experiments as full public launch without Steve decision
- Skipping H-drive compliance

## Dependencies

- `DOCUMENTATION_GATE.md`
- All specialized launch docs in this folder
- Testing and accessibility acceptance docs
- Deployment setup docs
- `SCOPE_BOUNDARIES.md`

## Decisions already made

1. Steve alone authorizes implementation after Ernie’s audit recommendation, and Steve alone makes launch go/no-go.
2. Hard legal boundary claims are blockers.
3. WCAG 2.2 AA acceptance evidence is required for launch claims.
4. Private data must not be public.
5. GitHub→Netlify path is the deploy model when connected.
6. Gate is CLOSED now.

## Open questions

1. Soft-launch audience definition and duration.
2. Whether custom domain is required for soft launch or only broad launch.
3. Final on-call contacts for the first 72 hours.
4. Public announcement channel sequencing.

## Required outputs

### Section A — Documentation gate (must precede implementation)

- [ ] Required planning domains populated per `DOCUMENTATION_GATE.md`
- [ ] Ernie-designed audit executed with evidence under `docs/18-audits/`
- [ ] Audit recommendation recorded
- [ ] Steve authorization recorded for gate PASS
- [ ] Banner updated only after true PASS

### Section B — Pre-soft-launch (after implementation authorized)

- [ ] Launch scope matches `SCOPE_BOUNDARIES.md` (no deferred feature creep)
- [ ] Legal verification gate cleared for published claims
- [ ] Content freeze in effect or exceptions logged
- [ ] UAT critical cases passed
- [ ] Form/data/consent tests passed
- [ ] Accessibility acceptance checklist implementation section passed
- [ ] Security tests SEC-01–SEC-08 (and applicable others) passed
- [ ] Public/private boundary scan passed
- [ ] Privacy/terms/accessibility pages published and consistent
- [ ] Admin auth MFA posture accepted by Steve
- [ ] GitHub connected; Netlify connected; deploy from known commit verified
- [ ] Rollback path understood
- [ ] H-drive compliance PASS on release interaction
- [ ] Steve soft-launch go decision recorded

### Section C — Broad launch / custom domain

- [ ] Soft-launch observation issues reviewed
- [ ] DNS cutover prerequisites met (`DOMAIN_AND_DNS_PLAN.md`)
- [ ] Production smoke after DNS
- [ ] Steve broad-launch go decision recorded

### Blockers (cannot launch)

- Documentation gate still CLOSED without Steve PASS
- Hard-boundary legal violation present
- PII on public pages
- Critical forms broken
- Admin publicly writable/readable without auth
- Major WCAG blockers on primary journeys

## Acceptance criteria

- Checklist separates gate, soft launch, and broad launch
- Blockers are explicit
- Specialized gates are referenced rather than duplicated wholesale
- Phase 0 cannot mark implementation boxes as done without evidence
- Future expansion items are absent from required launch boxes

## Documentation-gate impact

This checklist is a launch-domain gate input and later an execution tool. Having the checklist does not open the documentation gate.

## Related documents

- `24_HOUR_SPRINT_PLAN.md`
- `LEGAL_VERIFICATION_GATE.md`
- `LAUNCH_CONTENT_FREEZE.md`
- `SOFT_LAUNCH_PLAN.md`
- `POST_LAUNCH_OBSERVATION_PLAN.md`
- `docs/12-accessibility/ACCESSIBILITY_ACCEPTANCE_CHECKLIST.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
