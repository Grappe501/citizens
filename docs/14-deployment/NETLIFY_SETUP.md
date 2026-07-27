# Netlify Setup

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 planning for Netlify as the site host deploying from GitHub. Site IDs and account linkage may be pending Steve. No live production cutover is authorized by this document while the documentation gate is CLOSED and the app is unimplemented.

## Purpose

Define the intended Netlify configuration model—Git-connected deploys, preview vs production, environment variables location, verification duties for Burt, and honest “not connected” reporting—without making local CLI production publish the normal path.

## Scope

- GitHub-connected deploy model
- Production vs preview deploy expectations
- Env var hosting in Netlify (planning catalog cross-link)
- Burt verification steps after push
- Rollback relationship
- Domain attachment pointers to DNS plan

## Out of scope

- Inventing Netlify site IDs or auth tokens
- Manual production publish as standard operating procedure
- Implementing build settings for an unauthorized application scaffold
- Declaring the public site live before launch gates pass

## Dependencies

- `ADR-002-github-netlify-deployment.md`
- `GITHUB_SETUP.md`
- `ENVIRONMENT_VARIABLE_PLAN.md`
- `DOMAIN_AND_DNS_PLAN.md`
- `ROLLBACK_PLAN.md`
- `GIT_AND_DEPLOYMENT_PROTOCOL.md`

## Decisions already made

1. Netlify auto-deploys from GitHub when connected.
2. Manual local Netlify production deploy is not the normal path.
3. Burt verifies deploy evidence when connected and reports status in BUILD RETURN.
4. Until connected: report “not connected,” never fake success.
5. Secrets live in Netlify (or equivalent host store), not Git.
6. Gate CLOSED; planning only.

## Open questions

1. Netlify team/account ownership and site name (Steve).
2. Whether deploy previews run on all branches/PRs or a subset.
3. Build command and publish directory—deferred until stack ADR after gate-related planning, still not selected here.
4. Production domain attachment timing relative to soft launch.

## Required outputs

### Connection sequence

1. Steve creates Netlify site / completes auth.
2. Steve connects the GitHub repository.
3. Configure production branch `main`.
4. Place secrets in Netlify env UI per environment variable plan.
5. Burt pushes; confirms deploy status via Netlify UI/API evidence without asking Steve to run CLI.
6. Attach domain only when DNS plan and launch readiness allow.

### Verification checklist (when connected)

- Deploy triggered from expected commit SHA
- Build result success/fail recorded
- Preview vs production URL recorded accurately
- Failed deploy blocks claiming production success

### Reporting language when pending

```text
Netlify deploy: not connected — Steve action required
Deployment URL: n/a
```

## Acceptance criteria

- Auto-deploy from GitHub is the stated normal path
- Pending connection language is mandatory
- Env vars and DNS cross-linked
- No final build command falsely locked without stack ADR
- Planning does not equal live site authorization

## Documentation-gate impact

Netlify setup planning is required for deployment readiness audits. Connecting Netlify does not open the documentation gate or authorize building the application.

## Related documents

- `GITHUB_SETUP.md`
- `ENVIRONMENT_VARIABLE_PLAN.md`
- `DOMAIN_AND_DNS_PLAN.md`
- `DEPLOYMENT_RETURN_FORMAT.md`
- `docs/10-technical-architecture/ENVIRONMENT_MODEL.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
