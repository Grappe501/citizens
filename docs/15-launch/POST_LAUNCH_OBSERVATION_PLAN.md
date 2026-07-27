# Post-Launch Observation Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 plan for watching the system after soft or broad launch. Observation does not authorize building deferred features in response to excitement; new ideas go to the future feature register.

## Purpose

Define what to monitor, how often, who responds, and when to escalate to incident response or rollback—so the first days after launch produce learning without sacrificing privacy, accuracy, or scope control.

## Scope

- Observation windows (first 24 hours, first week)
- Signals: uptime, form success/failure, admin access anomalies, content integrity reports, accessibility defect reports, deploy health
- Triage and escalation paths
- Evidence and notes under `H:\citizens\reports\`
- Feedback loop into change control and future register

## Out of scope

- 24/7 NOC tooling selection as final
- Automated marketing optimization loops
- Quietly implementing volunteer CRM features discovered as “needs”
- Ignoring hard-boundary content complaints

## Dependencies

- `SOFT_LAUNCH_PLAN.md`, `LAUNCH_CHECKLIST.md`
- `ERROR_HANDLING.md`, `ANALYTICS_PLAN.md`
- `INCIDENT_RESPONSE_PLAN.md`, `ROLLBACK_PLAN.md`
- `docs/16-future-expansion/FUTURE_FEATURE_REGISTER.md`
- `CHANGE_CONTROL_PROTOCOL.md`

## Decisions already made

1. Accuracy and privacy issues escalate immediately.
2. Scope expansion requires Steve approval and documentation updates.
3. Burt continues honest BUILD RETURNs for remediation slices.
4. Analytics, if any, follow privacy plan; PII stays out of analytics tools.
5. Observation notes are project artifacts on H:.
6. Gate CLOSED now; observation applies after a real launch.

## Open questions

1. Primary observer schedule across the first 72 hours.
2. Public feedback inbox address.
3. Thresholds for error-rate rollback.
4. Weekly review meeting owner after week one.

## Required outputs

### Observation checklist (first 24 hours)

| Signal | Watch for | Action if bad |
|---|---|---|
| Site availability | Deploy failures, 5xx | Rollback/fix forward |
| Intake funnel | Spike in errors | Form fix; consider disable messaging |
| Security | Auth anomalies, scrape/abuse | Rate limits; incident plan |
| Content reports | Hard-boundary or citation errors | Legal gate emergency path |
| Accessibility reports | Blockers on primary journeys | Fix or acknowledge severity with Steve |
| Admin ops | Export/login issues | Auth/session remediation |
| H-drive (ops machine) | Compliance fails during fixes | Re-enter workspace; re-verify |

### Cadence

- Hours 0–6: elevated watch
- Hours 6–24: periodic checks
- Days 2–7: daily summary note
- After week 1: move to scheduled reviews unless incidents continue

### Learning capture

1. Defects → remediation slices.
2. Feature ideas → `FUTURE_FEATURE_REGISTER.md` (deferred; not authorized for launch implementation).
3. Process gaps → governance/doc updates via change control.

## Acceptance criteria

- Signals and escalations defined
- Scope-creep diversion to future register explicit
- Incident/rollback links present
- Evidence path is H-drive compliant
- Plan does not claim launch already happened

## Documentation-gate impact

Observation planning is a launch-domain gate input. It executes only after an authorized launch; it does not open the documentation gate.

## Related documents

- `SOFT_LAUNCH_PLAN.md`
- `docs/11-security-privacy/INCIDENT_RESPONSE_PLAN.md`
- `docs/14-deployment/ROLLBACK_PLAN.md`
- `docs/16-future-expansion/FUTURE_FEATURE_REGISTER.md`
- `docs/10-technical-architecture/ANALYTICS_PLAN.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
