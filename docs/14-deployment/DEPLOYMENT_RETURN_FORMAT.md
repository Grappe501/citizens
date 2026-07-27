# Deployment Return Format

**Project:** Citizens  
**Document status:** Binding for every Burt interaction return  

---

Every Burt return to Steve (for Ernie’s audit) must include:

```text
Interaction status:
Files created:
Files modified:
Files deleted:
Validation commands:
Validation result:
H-drive compliance:
Commit message:
Commit hash:
GitHub push:
Netlify deploy:
Deployment URL:
Known issues:
Documentation updated:
Next recommended slice:
```

## Field guidance

| Field | Guidance |
|---|---|
| Interaction status | SUCCESS / PARTIAL / BLOCKED |
| Files created / modified / deleted | Paths relative to `H:\citizens` |
| Validation commands | Exact commands Burt ran |
| Validation result | Pass/fail summary |
| H-drive compliance | PASS/FAIL + report path |
| Commit message | Exact message |
| Commit hash | Full or short SHA |
| GitHub push | Pushed / remote not connected / failed (with reason) |
| Netlify deploy | Triggered / not connected / failed / N/A (docs-only pre-site) |
| Deployment URL | Preview or production URL if available |
| Known issues | Blockers and Steve actions required |
| Documentation updated | Status/changelog/gate docs touched |
| Next recommended slice | Exact next slice name when known |

## Additional required statements (Phase -1 through gate)

Also state clearly:

```text
DOCUMENTATION GATE: CLOSED | PASS
IMPLEMENTATION: NOT AUTHORIZED | AUTHORIZED
```

## Example (Phase -1 style)

```text
Interaction status: SUCCESS
Files created: [list]
Files modified: [list]
Files deleted: none
Validation commands: scripts\validate-h-drive.ps1
Validation result: PASS
H-drive compliance: PASS (reports/h-drive-compliance.md)
Commit message: ...
Commit hash: ...
GitHub push: remote not connected — Steve action required
Netlify deploy: not connected — Steve action required
Deployment URL: n/a
Known issues: GitHub and Netlify account connection pending
Documentation updated: PROJECT_STATUS.md, CHANGELOG.md
Next recommended slice: CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0

DOCUMENTATION GATE: CLOSED
IMPLEMENTATION: NOT AUTHORIZED
```
