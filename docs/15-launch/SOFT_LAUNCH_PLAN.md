# Soft Launch Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 soft-launch plan for a limited public or semi-public exposure before broad announcement. Soft launch still requires documentation-gate PASS, legal verification for published claims, and Steve go decision—softness refers to audience size and blast radius, not to skipped quality.

## Purpose

Reduce launch risk by exposing the real production (or production-like) system to a limited audience, verifying intake and admin paths with real conditions, and capturing issues under the observation plan before wide promotion or custom-domain marketing push.

## Scope

- Soft-launch objectives and non-objectives
- Entry criteria from launch checklist
- Audience and communication limits
- Success/fail metrics for exiting soft launch
- Domain strategy options (Netlify subdomain vs custom domain)
- Coordination with freeze and incident response

## Out of scope

- Soft-launching deferred volunteer-platform modules
- Paid acquisition campaigns that contradict funding principles
- Using soft launch to collect data for undeclared purposes
- Skipping accessibility or security blockers

## Dependencies

- `LAUNCH_CHECKLIST.md`
- `LEGAL_VERIFICATION_GATE.md`
- `LAUNCH_CONTENT_FREEZE.md`
- `POST_LAUNCH_OBSERVATION_PLAN.md`
- `DOMAIN_AND_DNS_PLAN.md`
- `USER_ACCEPTANCE_TESTS.md`

## Decisions already made

1. Soft launch is optional in sequencing but, if used, must still meet blockers list.
2. Steve decides soft-launch go/no-go.
3. Honest deploy and gate reporting continue.
4. Private data remains protected; limited audience is not an excuse for public PII.
5. Content freeze should be active or exceptions controlled.
6. Documentation gate must be PASS before soft-launching an application.

## Open questions

1. Audience composition (trusted reviewers, county leads, public quiet URL).
2. Duration target (e.g., 24–72 hours) Steve prefers.
3. Whether intakes during soft launch are production-retained.
4. Criteria to abort soft launch back to maintenance mode.

## Required outputs

### Entry criteria

- Documentation gate PASS + implementation authorized earlier in the program
- Launch checklist Section B items complete or Steve-waived in writing
- Legal verification gate cleared for published content
- Critical UAT/security/a11y evidence recorded under `H:\citizens\reports\`
- Rollback path ready
- Observation owner identified

### Soft-launch operating rules

1. Prefer limited distribution of URL.
2. Monitor form submissions and error rates.
3. Admin reviews sample intakes end-to-end.
4. Log issues with severity; fix blockers immediately.
5. Do not enable deferred automation.
6. Prepare broad-launch decision packet for Steve.

### Exit criteria

| Result | Condition |
|---|---|
| Promote to broad launch | No open blockers; Steve go |
| Extend soft launch | Minor issues remain; Steve extends |
| Abort / roll back | Blocker legal, security, or data-loss issues |

## Acceptance criteria

- Soft launch does not waive blockers
- Entry/exit criteria defined
- Domain options referenced
- Observation plan linked
- Deferred features excluded

## Documentation-gate impact

Soft-launch planning is a launch-domain documentation input. Soft launch itself is forbidden while the documentation gate is CLOSED because application implementation is NOT AUTHORIZED.

## Related documents

- `POST_LAUNCH_OBSERVATION_PLAN.md`
- `LAUNCH_CHECKLIST.md`
- `24_HOUR_SPRINT_PLAN.md`
- `docs/14-deployment/DOMAIN_AND_DNS_PLAN.md`
- `docs/11-security-privacy/INCIDENT_RESPONSE_PLAN.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
