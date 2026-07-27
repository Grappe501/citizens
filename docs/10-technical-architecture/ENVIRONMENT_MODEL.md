# Environment Model

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 plan for local, preview, and production environments. Planning only. Does not create environment config files for an application that is not yet authorized.

## Purpose

Define environment types, their purposes, data rules, secret handling expectations, and promotion path so implementation (when authorized) does not mix production PII into previews or local scratch spaces, and so H-drive discipline remains intact on the development machine.

## Scope

- Environment catalog: local workstation, GitHub-connected preview, production
- Data classification rules per environment
- Secret and configuration boundaries
- Promotion and freeze relationships to launch docs
- Alignment with Netlify preview/production when connected

## Out of scope

- Creating `.env` files with real secrets
- Provisioning live Netlify site IDs or domains
- Selecting final framework env var naming beyond the planning catalog in `ENVIRONMENT_VARIABLE_PLAN.md`
- Using production supporter data in local or preview copies

## Dependencies

- `H_DRIVE_ONLY_PROTOCOL.md`
- `GIT_AND_DEPLOYMENT_PROTOCOL.md`
- `docs/14-deployment/ENVIRONMENT_VARIABLE_PLAN.md`
- `docs/14-deployment/NETLIFY_SETUP.md`
- `SYSTEM_CONTEXT.md`
- Privacy and admin security documents under `docs/11-security-privacy/`

## Decisions already made

1. Local work occurs under `H:\citizens` with project-local TEMP/cache/logs.
2. `main` is the production branch baseline unless change control amends it.
3. Netlify auto-deploy from GitHub is the normal path when connected; ad-hoc local production publish is not the normal path.
4. Secrets must not be committed to Git.
5. Private intake data is not public content and must not be copied casually across environments.
6. Documentation gate CLOSED; no app environment wiring as product implementation.

## Open questions

1. Will preview deploys use fully isolated empty data stores, synthetic fixtures, or read-only stubs for admin demos?
2. Who among Steve-authorized operators may access production admin credentials at launch?
3. What retention applies to preview deploy logs versus production operational logs?
4. How will content freezes map to environment promotions during the 24-hour sprint?

## Required outputs

### Environment definitions

| Environment | Purpose | Source of truth for code | Typical data |
|---|---|---|---|
| Local | Burt builds/validates after authorization | Working tree on `H:\citizens` | Fixtures or empty private store; never unexplained production PII dumps |
| Preview | Stakeholder review of branches/PRs or Netlify previews | GitHub + Netlify preview when connected | Non-production data; no live supporter export mirrors |
| Production | Public site + live intake + live admin | `main` via GitHub→Netlify | Real private intake under access controls |

### Cross-cutting rules

1. **H-drive:** Local tooling paths remain under `H:\citizens\temp`, `cache`, `logs`, `reports`.
2. **Secrets:** Production secrets live in Netlify (or equivalent host secret store) when connected; local secrets stay untracked.
3. **Promotion:** Docs and content pass legal/accessibility checks before production promotion; see launch freeze docs.
4. **Admin:** Production admin endpoints must not be enabled on public marketing surfaces without auth.
5. **Analytics:** Environment tags must prevent mixing preview noise into production metrics when analytics exist.

### Failure isolation

- Preview failure must not take down production.
- Local validation failure blocks commit/push per Git protocol.
- Missing GitHub or Netlify connection is reported as “not connected,” not invented success.

## Acceptance criteria

- Three environments are defined with distinct data rules
- Production PII is forbidden as a casual local/preview default
- Promotion path matches GitHub→Netlify ADR
- H-drive local path expectations are explicit
- No claim that environments are already provisioned if accounts remain pending

## Documentation-gate impact

Environment model is a required technical-architecture gate input. Completing it does not open the gate or authorize creating application env scaffolding.

## Related documents

- `SYSTEM_CONTEXT.md`
- `ERROR_HANDLING.md`
- `docs/14-deployment/ENVIRONMENT_VARIABLE_PLAN.md`
- `docs/14-deployment/ROLLBACK_PLAN.md`
- `docs/15-launch/LAUNCH_CONTENT_FREEZE.md`
- `docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
