# ADR-013: Git and Netlify Deployment

- **Status:** Accepted (baseline); details to be completed in Phase 5
- **Date:** 2026-07-27
- **Deciders:** Steve (authority); Ernie (design); Burt (implementation)
- **Phase:** -1 baseline

## Context

Deployment must be repeatable and must not depend on Steve running manual Netlify commands. GitHub is the deployment authority.

## Decision

1. Local work lives in `H:\citizens`.
2. Burt commits approved work at the end of every successful interaction.
3. Burt pushes to GitHub when a remote is connected.
4. Netlify deploys automatically from GitHub (preview and/or production as configured).
5. Manual Netlify CLI production deploys are not the normal path.
6. Until Steve connects GitHub and Netlify, Burt reports “not connected” and does not invent credentials.

## Consequences

- Every Burt return must include commit hash and deploy status fields.
- Failed validation blocks production pushes of knowingly broken work.
- Full site/build settings will be recorded in `docs/14-deployment/GITHUB_SETUP.md` and `NETLIFY_SETUP.md` during later phases.

## Related

- `docs/00-governance/GIT_AND_DEPLOYMENT_PROTOCOL.md`
- `docs/14-deployment/DEPLOYMENT_RETURN_FORMAT.md`
