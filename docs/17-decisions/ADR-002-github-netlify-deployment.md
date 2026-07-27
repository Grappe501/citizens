# ADR-002: GitHub and Netlify Deployment Model

| Field | Value |
|---|---|
| **ID** | ADR-002 |
| **Title** | GitHub and Netlify deployment model |
| **Status** | Accepted (high-level) |
| **Date** | 2026-07-27 |
| **Decision owner** | Steve (authority); Ernie (design); Burt (operations) |

## Context

Deployment must be repeatable and must not depend on Steve running ordinary terminal, Git, or manual Netlify production commands. GitHub is the canonical remote; Netlify deploys from GitHub. Repository and site identifiers are pending Steve’s account-level setup.

## Decision

1. GitHub is the canonical remote for this project.
2. `main` is the production branch (launch baseline).
3. Netlify auto-deploys from GitHub (preview and/or production as configured later).
4. Repository name/URL and Netlify site IDs remain **pending Steve**.
5. Manual production deploy (e.g. ad-hoc Netlify CLI production publish) is **not** the normal path.
6. Until GitHub and Netlify are connected, Burt reports “not connected” and does not invent credentials or site IDs.

## Alternatives

| Alternative | Why not |
|---|---|
| Local-only publish as normal path | Not auditable; depends on Steve/Burt machine state. |
| Non-GitHub primary remote | Breaks intended Netlify Git integration and team protocol. |
| Manual Netlify production deploy as default | Violates Ernie–Burt–Steve deployment authority model. |

## Consequences

- Burt commits approved work under `H:\citizens` and pushes when a remote exists.
- Every Burt return includes commit hash and deploy status fields (or “not connected”).
- Full site/build settings land in `docs/14-deployment/` in later phases.
- This ADR does not authorize a live product site before the documentation gate passes.

## Risks

- Remote and Netlify remain blocked until Steve connects accounts.
- Early `main` commits may exist without a deploy target.

**Mitigation:** Document blockers; connect GitHub first, then Netlify; keep gate closed until Phase 6 audits pass.

## Security implications

Secrets must not be committed. Production env vars live in Netlify (or equivalent) when connected. No credentials invented locally.

## Privacy implications

None at the high-level model; privacy of form/data flows is covered by later ADRs and `11-security-privacy`.

## Accessibility implications

None at the deployment-model level.

## Migration implications

Changing host or branch strategy requires a superseding ADR and updates to `GIT_AND_DEPLOYMENT_PROTOCOL.md` and deployment docs.

## Reversal plan

Steve authorizes a superseding ADR. Update protocols, handoffs, and deployment docs; mark this record Superseded. Prefer GitHub revert commits so Netlify redeploys known-good states once connected.

## Related documents

- `docs/00-governance/GIT_AND_DEPLOYMENT_PROTOCOL.md`
- `docs/14-deployment/` (planning artifacts in later phases)
- `docs/17-decisions/ADR_INDEX.md`
