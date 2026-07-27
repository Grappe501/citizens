# Rollback Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 rollback plan for code, content, configuration, and deploy failures once GitHub→Netlify is connected. Planning only; no production rollback drills are claimed as already executed.

## Purpose

Define how Citizens returns to a known-good public state after a bad deploy, content integrity failure, security incident, or broken intake path—preferring Git revert/forward-fix on `main` so Netlify redeploys trusted commits.

## Scope

- Rollback triggers and severity alignment with incident response
- Git-based rollback procedures (revert commits, redeploy prior SHA)
- Content emergency correction vs full deploy rollback
- Config/secret misconfiguration rollback
- Data considerations for intake (expand-only caution)
- Communication and BUILD RETURN reporting during rollback

## Out of scope

- Force-pushing rewritten history on `main` as the default
- Rolling back unrelated Steve account settings outside the project
- Database drop-and-restore as a casual content fix
- Deferred platform data migrations

## Dependencies

- `ADR-002-github-netlify-deployment.md`
- `GIT_AND_DEPLOYMENT_PROTOCOL.md`
- `NETLIFY_SETUP.md`
- `docs/11-security-privacy/INCIDENT_RESPONSE_PLAN.md`
- `DEPLOYMENT_RETURN_FORMAT.md`
- `FAILURE_AND_RECOVERY_PROTOCOL.md`

## Decisions already made

1. Known-good Git commits are the preferred restore mechanism once Netlify is connected.
2. Burt executes technical rollback under authorization; Steve owns public messaging and go/no-go.
3. Honesty in deploy status reporting is mandatory.
4. H-drive protocol still applies during incident recovery work.
5. Legal hard-boundary violations in published content are emergency triggers.
6. Gate CLOSED; plan exists before live deploys.

## Open questions

1. Maximum time-to-rollback target for production (RTO).
2. Whether Netlify locked “previous production deploy” buttons are approved as secondary path.
3. Who can approve emergency content hotfix commits during freeze.
4. Intake backlog handling if forms are disabled during rollback.

## Required outputs

### Triggers

| Trigger | Typical response |
|---|---|
| Broken production build/site | Redeploy last known-good commit |
| Security-compromised deploy | Take compromised version off; rotate secrets; redeploy clean SHA |
| Illegal/false hard-boundary claim published | Immediate content fix or full rollback; legal gate re-entry |
| Intake outage | Fix forward or roll back app commit; consider temporary form disable messaging |
| Bad env var | Restore previous Netlify env values; redeploy if needed |

### Preferred procedure

1. Identify last known-good commit SHA that passed checks.
2. Steve authorizes rollback/hotfix if outside normal slice flow.
3. Burt reverts or forward-fixes on `main` under `H:\citizens`.
4. Push to GitHub; verify Netlify deploy of good SHA.
5. Verify public/private boundary and critical UAT smokes.
6. Report via BUILD RETURN with accurate deploy URL and hash.
7. Write short incident/rollback note under `reports\` or audits.

### Data caution

Rolling back application code may not remove intake rows already collected. Do not “fix” privacy issues by deleting production data without Steve authorization and privacy-model alignment.

## Acceptance criteria

- Git-based restore is primary
- Triggers include security and legal integrity
- Reporting requirements specified
- Force-push is not default
- Plan usable when Netlify becomes connected

## Documentation-gate impact

Rollback planning is a deployment readiness gate input. It does not authorize production traffic or open the documentation gate.

## Related documents

- `NETLIFY_SETUP.md`
- `docs/11-security-privacy/INCIDENT_RESPONSE_PLAN.md`
- `docs/15-launch/LAUNCH_CONTENT_FREEZE.md`
- `DEPLOYMENT_RETURN_FORMAT.md`
- `DOMAIN_AND_DNS_PLAN.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
