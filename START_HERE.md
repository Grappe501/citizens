# START HERE

**Canonical orientation document for Citizens**

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## 1. Project identity

| Field | Value |
|---|---|
| Project name | Citizens |
| Working title | Citizens United Arkansas Initiative |
| Codename | Citizens |
| Project owner | Steve |
| Planning partner | Ernie / ChatGPT |
| Implementation partner | Burt / Cursor |
| Canonical local root | `H:\citizens` |
| Primary repository branch | `main` |
| Deployment target | Netlify through GitHub |

## 2. Current phase

**Phase -1 — Governance and H-drive control** (completing under slice `CITIZENS-PHASE-NEGATIVE-1-GOVERNANCE-AND-H-DRIVE-CONTROL-1.0`).

## 3. Canonical root

All project artifacts must remain under `H:\citizens`.

## 4. H-drive-only rule

Nothing related to this project may intentionally write to `C:\`, including caches, temp files, node modules, build output, logs, research downloads, and Cursor scratch files created for this project. Enter the workspace with `scripts\enter-citizens-workspace.ps1`.

## 5. No manual-command burden for Steve

Steve copies messages between Ernie and Burt and performs only unavoidable account-level actions (GitHub repo creation/connection, Netlify connection, secrets, domain). Burt performs ordinary filesystem, terminal, Git, validation, and documentation work.

## 6. Documentation-first requirement

No production application implementation until the documentation gate passes.

## 7. GitHub-after-every-interaction requirement

After every successful Burt interaction: validate, update status docs, commit, push when remote exists, and report deploy status truthfully.

## 8. Netlify deployment model

```text
Burt changes files → validates → commits → pushes to GitHub → GitHub triggers Netlify → Burt verifies deployment
```

Manual production Netlify deploys are not the normal path.

## 9. Sources of truth

See `docs/00-governance/SOURCE_OF_TRUTH_HIERARCHY.md`.

## 10. Current scope

Governance, documentation system scaffolding, H-drive controls, Git/deployment protocols, status reporting, and the closed documentation gate. Public website functionality is not authorized in this slice.

## 11. Deferred scope

Full volunteer CRM, shift scheduling, turf, petition circulation management, phone banking, peer-to-peer texting, automated communications, volunteer accounts, advanced permissions, training platform, internal messaging, canvass management, petition signature validation, voter-file matching, donor-management platform, and full campaign OS.

## 12. Current blockers

- GitHub remote: pending Steve account-level setup
- Netlify: pending GitHub repository and site connection

## 13. Required reading order

```text
1. START_HERE.md
2. MASTER_BUILD_PLAN.md
3. PROJECT_STATUS.md
4. docs/00-governance/SOURCE_OF_TRUTH_HIERARCHY.md
5. docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md
6. docs/00-governance/ERNIE_BURT_STEVE_PROTOCOL.md
7. docs/00-governance/DOCUMENTATION_GATE.md
8. docs/00-governance/SCOPE_BOUNDARIES.md
9. docs/00-governance/GIT_AND_DEPLOYMENT_PROTOCOL.md
10. docs/19-handoffs/CURRENT_THREAD_HANDOFF.md
```

## 14. Prohibited actions (this phase)

Do not build the website, install frameworks, create public pages/forms/databases/API routes/components, design-system code, authentication, Netlify Functions, or production application logic. Do not download legal sources or draft final public legal claims in Phase -1.

## 15. Current next slice

```text
CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0
```
