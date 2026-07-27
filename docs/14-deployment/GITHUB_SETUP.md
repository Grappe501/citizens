# GitHub Setup

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 deployment planning for GitHub as the canonical remote. Account-level repository creation/connection may be pending Steve. This document does not invent repository URLs or credentials and does not authorize application implementation.

## Purpose

Describe how the GitHub remote will be created, connected, protected, and used with Burt’s commit/push cadence and Netlify auto-deploy—so when Steve completes account actions, Burt can attach the remote without reinventing policy.

## Scope

- Canonical remote role and `main` production branch baseline
- Steve vs Burt responsibilities for account vs operational Git
- Branch protection and review expectations (planning)
- Secrets exclusion and `.gitignore` discipline (planning)
- Pending-connection reporting rules
- Relationship to BUILD RETURN GitHub fields

## Out of scope

- Creating a GitHub repo under Steve’s account without Steve
- Force-pushing to main or rewriting published history without explicit Steve request
- Implementing GitHub Actions application CI before gate PASS and ADR detail
- Treating GitHub connection as documentation-gate PASS

## Dependencies

- `ADR-002-github-netlify-deployment.md`
- `docs/00-governance/GIT_AND_DEPLOYMENT_PROTOCOL.md`
- `NETLIFY_SETUP.md`
- `DEPLOYMENT_RETURN_FORMAT.md`
- `CURSOR_RETURN_PROTOCOL.md`

## Decisions already made

1. GitHub is the canonical remote.
2. `main` is the production branch unless change control amends.
3. Burt commits and pushes after successful interactions when remote exists.
4. Steve is not asked to run routine Git commands.
5. Until connected, Burt reports “remote not connected” honestly.
6. Documentation gate CLOSED; docs planning is allowed.

## Open questions

1. Exact organization/user ownership and repository name (Steve).
2. Public vs private repository visibility for launch.
3. Required reviewers / branch protection rules Steve wants on `main`.
4. Whether environment secrets live only in Netlify or also GitHub Environments later.

## Required outputs

### Setup sequence (account + ops)

1. Steve creates or designates the GitHub repository.
2. Steve grants Burt’s operating environment push access as needed.
3. Burt adds remote under `H:\citizens` without inventing URLs in docs before they exist.
4. Burt pushes authorized commits; verifies remote branch state.
5. Branch protections applied per Steve policy.
6. Netlify linked only after GitHub exists (see Netlify setup).

### Standing operating rules

- Commit message pattern: `citizens(<phase>): <concise description>`
- No secrets in commits
- No `--force` to main unless Steve explicitly requests and risks are stated
- Validation before commit per active slice + standing protocols

### Reporting language when pending

Use exact honesty:

```text
GitHub push: remote not connected — Steve action required
```

Do not fabricate a repository URL.

## Acceptance criteria

- Responsibilities split Steve/Burt clearly
- Pending state reporting is mandatory and non-fictional
- Branch and commit policies align with governance protocols
- No application CI claimed as already live
- Connection pending does not block writing this plan

## Documentation-gate impact

GitHub setup planning is a deployment-domain gate input. Connecting the remote is a Steve action and still does not authorize application implementation while the gate is CLOSED.

## Related documents

- `NETLIFY_SETUP.md`
- `DEPLOYMENT_RETURN_FORMAT.md`
- `docs/00-governance/GIT_AND_DEPLOYMENT_PROTOCOL.md`
- `docs/17-decisions/ADR-002-github-netlify-deployment.md`
- `ROLLBACK_PLAN.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
