# START HERE

**Project:** Citizens United Arkansas Initiative  
**Codename:** Citizens  
**Root:** `H:\citizens`  

---

## Current state (Phase -1 complete when this file says so)

1. Read `PROJECT_STATUS.md` for live progress.
2. Read `docs/00-governance/ERNIE_BURT_STEVE_PROTOCOL.md` for how work moves.
3. Read `docs/00-governance/DOCUMENTATION_GATE.md` — **implementation is not authorized until the gate passes**.
4. Read `MASTER_BUILD_PLAN.md` for the full blueprint outline.
5. Next authorized slice after Phase -1:  
   `CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0`

## Steve’s role

Steve reviews results and makes decisions. Steve creates/connects GitHub and Netlify when asked and provides secrets that cannot be generated locally. Steve should not run ordinary terminal, Git, or deploy commands.

## Burt’s role

Burt performs all ordinary project operations under `H:\citizens` using the H-drive environment wrapper.

## H-drive commands (Burt only)

```powershell
. H:\citizens\scripts\h-drive-env.ps1
H:\citizens\scripts\validate-h-drive.ps1
H:\citizens\scripts\run-with-h-drive.ps1 <command>
```

## Gate banner

```text
DOCUMENTATION GATE: CLOSED
IMPLEMENTATION: NOT AUTHORIZED
```
