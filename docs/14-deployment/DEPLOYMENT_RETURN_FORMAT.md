# Deployment Return Format

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Binding for every Burt interaction return

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding reporting standard that unifies the Phase -1 compact deployment field block with the canonical **BUILD RETURN** structure from `CURSOR_RETURN_PROTOCOL.md`. Burt must satisfy both: the numbered BUILD RETURN body for Ernie’s audit, and the deployment field semantics for GitHub/Netlify/H-drive honesty. This file supersedes the earlier short-only version by expansion, not by deleting Phase -1 compatibility.

## Purpose

Ensure every Burt return remains auditable by Ernie, transferable by Steve without reinterpretation, and honest about gate state, H-drive compliance, Git commits, GitHub push, and Netlify deploy—especially while GitHub/Netlify account connections may still be pending and while application implementation remains unauthorized.

## Scope

- Canonical BUILD RETURN structure (required)
- Phase -1 compatible deployment field block (required semantics; may appear inside BUILD RETURN sections)
- Field guidance for SUCCESS/PARTIAL/BLOCKED and COMPLETE variants
- Pending remote / pending Netlify language
- Gate banner requirements
- Examples for documentation-only phases and future build phases

## Out of scope

- Asking Steve to run routine terminal, Git, test, or deploy commands
- Inventing repository URLs, site IDs, or deploy successes
- Using a return format to self-authorize gate PASS
- Replacing failure/recovery protocols

## Dependencies

- `docs/00-governance/CURSOR_RETURN_PROTOCOL.md`
- `docs/00-governance/GIT_AND_DEPLOYMENT_PROTOCOL.md`
- `docs/00-governance/FAILURE_AND_RECOVERY_PROTOCOL.md`
- `GITHUB_SETUP.md`, `NETLIFY_SETUP.md`
- `docs/13-testing/H_DRIVE_COMPLIANCE_TEST.md`

## Decisions already made

1. BUILD RETURN numbered sections 1–18 are mandatory.
2. GitHub is canonical remote; Netlify deploys from GitHub when connected.
3. H-drive compliance must be reported every time.
4. Documentation gate is CLOSED until Steve authorizes after Ernie’s audit recommendation.
5. “Not connected” is a valid honest state for GitHub/Netlify.
6. Steve action required lists only unavoidable account-level or authority actions.

## Open questions

1. Whether Steve wants an additional machine-readable JSON copy of returns in `reports\` for later automation.
2. How long deploy URLs for previews should be retained in handoff docs.
3. Naming convention for report filenames tied to slice IDs.
4. Whether partial Netlify connects (auth yes, site no) need a distinct status token.

## Required outputs

### A. Canonical BUILD RETURN (always)

Burt must use this structure exactly:

```text
BUILD RETURN

Slice:
Status:

1. Summary
2. Preflight findings
3. Files created
4. Files modified
5. Files deleted
6. Commands executed
7. Validation results
8. H-drive compliance
9. Documentation gate
10. Git status
11. Commit
12. GitHub push
13. Netlify deployment
14. Blockers
15. Risks or concerns
16. Project progress bars
17. Next recommended slice
18. Steve action required
```

### B. Phase -1 compatible deployment field block (semantics required)

Every return must make these fields answerable inside the BUILD RETURN (explicitly in sections 7–13 and related notes). For compact paste/transfer, Burt may also emit this block verbatim in addition to BUILD RETURN:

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

### Field guidance

| Field / section | Guidance |
|---|---|
| Interaction status / Status | SUCCESS or COMPLETE variants; PARTIAL; BLOCKED/FAILED — no hype |
| Files created/modified/deleted | Paths under `H:\citizens`; `None` if empty |
| Validation commands / Commands executed | Exact material commands run |
| Validation result | Pass/fail summary tied to slice requirements |
| H-drive compliance | PASS/FAIL + report path under `reports\` |
| Commit message / Commit | Exact message and hash, or why no commit |
| GitHub push | Pushed / remote not connected / failed (reason) |
| Netlify deploy | Triggered / not connected / failed / N/A (docs-only pre-site) / verified |
| Deployment URL | Preview or production URL if available; else `n/a` |
| Known issues / Blockers | Concrete only |
| Documentation updated | Status/changelog/gate docs touched |
| Next recommended slice | Exact next slice name when known |
| Documentation gate | CLOSED + NOT AUTHORIZED until truly opened |
| Steve action required | `None` unless account-level/authority action exists |

### Required gate statements

Also state clearly:

```text
DOCUMENTATION GATE: CLOSED | PASS
APPLICATION IMPLEMENTATION: NOT AUTHORIZED | AUTHORIZED
```

Equivalent short form `IMPLEMENTATION: NOT AUTHORIZED | AUTHORIZED` may accompany, with the same meaning.

### Compatibility rules

1. If a compact Phase -1 block is emitted, it must not contradict the BUILD RETURN.
2. Prefer BUILD RETURN as the primary audit artifact; compact block is a transfer aid.
3. During docs-only phases, `Netlify deploy: N/A (docs-only pre-site)` or `not connected` are acceptable; fabricated URLs are not.
4. After implementation authorization and connection, deploy verification becomes mandatory after pushes that should trigger builds.

## Acceptance criteria

### Example — documentation phase (Phase -1 / Phase 0 style)

```text
BUILD RETURN

Slice: CITIZENS-PHASE-0-TECH-SECURITY-A11Y-TEST-DEPLOY-LAUNCH-FUTURE-1.0
Status: COMPLETE

1. Summary: Wrote Phase 0 planning Markdown under docs/10–16; no application code.
2. Preflight findings: Gate CLOSED; GitHub/Netlify may be pending.
3. Files created: [paths]
4. Files modified: [paths]
5. Files deleted: None
6. Commands executed: [validation/H-drive as run]
7. Validation results: [pass/fail]
8. H-drive compliance: PASS|FAIL (reports\...)
9. Documentation gate: DOCUMENTATION GATE: CLOSED; APPLICATION IMPLEMENTATION: NOT AUTHORIZED
10. Git status: [branch/cleanliness]
11. Commit: [hash/message or none]
12. GitHub push: remote not connected — Steve action required (if applicable)
13. Netlify deployment: not connected — Steve action required (if applicable)
14. Blockers: [or None]
15. Risks or concerns: [or None]
16. Project progress bars: [from PROJECT_STATUS.md]
17. Next recommended slice: [name]
18. Steve action required: [connect GitHub/Netlify if pending, else None]
```

Compact companion (optional paste):

```text
Interaction status: SUCCESS
Files created: [list]
Files modified: [list]
Files deleted: none
Validation commands: scripts\verify-h-drive-only.ps1
Validation result: PASS
H-drive compliance: PASS (reports/h-drive-compliance.md)
Commit message: ...
Commit hash: ...
GitHub push: remote not connected — Steve action required
Netlify deploy: not connected — Steve action required
Deployment URL: n/a
Known issues: GitHub and Netlify account connection pending
Documentation updated: PROJECT_STATUS.md, CHANGELOG.md (when touched)
Next recommended slice: [name]

DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

### Example — future BUILD RETURN after gate PASS (shape only; not authorized now)

When gate is PASS and implementation authorized, sections 9 and 12–13 must reflect real authz and real deploy verification. Until then, do not use PASS/AUTHORIZED banners.

## Documentation-gate impact

This return format is governance/deployment reporting infrastructure. Using it correctly is mandatory while the gate is CLOSED and after it opens. Emitting a return never changes gate state by itself.

## Related documents

- `docs/00-governance/CURSOR_RETURN_PROTOCOL.md`
- `docs/00-governance/GIT_AND_DEPLOYMENT_PROTOCOL.md`
- `GITHUB_SETUP.md`
- `NETLIFY_SETUP.md`
- `ROLLBACK_PLAN.md`
- `docs/13-testing/H_DRIVE_COMPLIANCE_TEST.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
