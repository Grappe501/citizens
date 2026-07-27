# Citizens United Arkansas Initiative

**Codename:** Citizens  
**Local project root:** `H:\citizens`  
**Primary public purpose:** Educate Arkansas citizens about *Citizens United v. Federal Election Commission*, explain lawful state-level responses, build a statewide citizen network, and recruit supporters, volunteers, and local leaders.

## Build partners

| Partner | Role |
|---|---|
| Ernie (ChatGPT) | Planning, architecture, research direction, auditing, Cursor instruction design |
| Burt (Cursor) | File creation, implementation, validation, Git operations, deployment verification |
| Steve | Project owner and final authority |

## Current phase

**Phase -1 — Governance and H-drive control** (foundation established).  
Next: **Phase 0 — Master documentation foundation**.

```text
DOCUMENTATION GATE: CLOSED
IMPLEMENTATION: NOT AUTHORIZED
```

## Quick links

- [START_HERE.md](./START_HERE.md)
- [MASTER_BUILD_PLAN.md](./MASTER_BUILD_PLAN.md)
- [PROJECT_STATUS.md](./PROJECT_STATUS.md)
- [CHANGELOG.md](./CHANGELOG.md)
- [Governance](./docs/00-governance/)
- [H-drive protocol](./docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md)
- [Documentation gate](./docs/00-governance/DOCUMENTATION_GATE.md)
- [Scope boundaries](./docs/00-governance/SCOPE_BOUNDARIES.md)

## Nonnegotiable rules (summary)

1. **H-drive only** — all project artifacts under `H:\citizens`.
2. **No manual command burden on Steve** — Burt runs ordinary operations.
3. **Documentation before implementation** — no production app code until the gate passes.
4. **GitHub after every successful interaction** — commit, push when remote exists, report deploy status.
5. **Automatic Netlify deployment** — GitHub is the deploy authority.
6. **Legal integrity** — never claim Arkansas can directly overturn a U.S. Supreme Court decision by state act alone.
7. **Launch-scope discipline** — intake and education first; full volunteer-management platform deferred.

## H-drive environment

```powershell
. .\scripts\h-drive-env.ps1
.\scripts\validate-h-drive.ps1
.\scripts\run-with-h-drive.ps1 <command>
```

## Repository and hosting

Git is initialized in this folder when Phase -1 completes. GitHub remote and Netlify site connection require Steve’s account-level actions when requested.
