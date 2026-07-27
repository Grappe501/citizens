# Incident Response Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 incident response plan for launch-era security, privacy, content-integrity, and availability incidents. Operational playbook in planning form. Does not authorize production on-call tooling setup before gate PASS and Steve readiness.

## Purpose

Define how the project detects, classifies, contains, eradicates, recovers, and communicates about incidents affecting the public site, private intake data, admin access, or deploy pipeline—so Burt, Ernie, and Steve share one response language during soft launch and beyond.

## Scope

- Incident classes: data exposure, account compromise, defacement/content integrity, deploy pipeline compromise, availability/abuse, secrets leakage in Git
- Severity levels and notification expectations
- Containment and rollback pointers
- Evidence handling and post-incident documentation under `H:\citizens\reports\` or `docs/18-audits/` as appropriate
- Relationship to Burt BUILD RETURN honesty rules

## Out of scope

- Retainer contracts with specific IR firms (Steve may add later)
- Automated SOAR playbooks
- Incidents on deferred systems that are not implemented
- Deleting unrelated C: files as “remediation”

## Dependencies

- `THREAT_MODEL.md`, `ADMIN_ACCESS_SECURITY.md`, `PRIVACY_MODEL.md`
- `docs/14-deployment/ROLLBACK_PLAN.md`
- `docs/00-governance/FAILURE_AND_RECOVERY_PROTOCOL.md`
- `docs/00-governance/CURSOR_RETURN_PROTOCOL.md`
- `docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md`

## Decisions already made

1. Steve is final authority for public statements and regulatory notifications decisions.
2. Burt must not falsely report deploy or security success.
3. Rollback via known-good Git commits is preferred once Netlify is connected.
4. Secrets found in Git require immediate rotation planning and history remediation under Steve authority.
5. H-drive protocol forbids unrelated C: cleanup as incident response.
6. Private PII incidents invoke privacy model obligations.

## Open questions

1. Named incident commander and backup for soft-launch window.
2. External counsel/contact for breach assessment if PII is involved.
3. Public status communication channel (social, banner, email) Steve will use.
4. Mandatory reporting timelines Steve adopts for this project’s jurisdictions and policies.

## Required outputs

### Severity model

| Severity | Examples | Immediate actions |
|---|---|---|
| S1 Critical | Confirmed PII bulk exposure; admin takeover; malicious production deploy | Contain, revoke access, roll back, notify Steve immediately |
| S2 High | Suspected credential leak; defacement; secrets in repo | Contain, rotate, verify integrity, Steve notify same day |
| S3 Medium | Abuse flooding forms; limited info leak mitigated quickly | Rate-limit/mitigate, document, schedule fix |
| S4 Low | Minor availability blip; suspicious but blocked login noise | Monitor, log, include in post-launch notes |

### Response phases

1. **Detect:** Hosting alerts, admin reports, Burt validation anomalies, researcher reports.
2. **Classify:** Use severity table; note data classes involved.
3. **Contain:** Disable compromised credentials; take vulnerable routes offline if needed; freeze risky deploys.
4. **Eradicate:** Remove bad commits/content; patch; rotate secrets.
5. **Recover:** Roll forward from known-good `main`; verify public/private boundary; re-enable carefully.
6. **Communicate:** Steve-approved messaging only; no speculative legal claims.
7. **Learn:** Write incident note under reports/audits; update threat model if needed.

### Roles

| Role | Responsibility |
|---|---|
| Steve | Authority, external comms, secret provision, go/no-go |
| Ernie | Analysis support, instruction design for remediation slices |
| Burt | Technical containment/rollback execution under authorization; truthful returns |

## Acceptance criteria

- Severity classes and phases are defined
- Rollback and secret-leak paths are referenced
- Privacy incidents explicitly escalate to Steve
- No unrelated C: destruction as remediation
- Soft-launch observation plan can invoke this document

## Documentation-gate impact

Incident response planning is a security readiness gate input. Having the plan does not mean production is live or that the gate is open.

## Related documents

- `THREAT_MODEL.md`
- `docs/14-deployment/ROLLBACK_PLAN.md`
- `docs/15-launch/POST_LAUNCH_OBSERVATION_PLAN.md`
- `docs/00-governance/FAILURE_AND_RECOVERY_PROTOCOL.md`
- `ADMIN_ACCESS_SECURITY.md`
- `PRIVACY_MODEL.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
