# H-Drive Compliance Test

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 (and standing) test for H-drive-only workspace discipline. This test is executable now via project scripts and is required on every Burt BUILD RETURN.

## Purpose

Verify that intentional Citizens work uses `H:\citizens` as root, that process-scoped TEMP/cache/log paths point under the project, and that failures are remediated without deleting unrelated `C:\` files.

## Scope

- Entry script activation expectations
- `verify-h-drive-only.ps1` execution and report artifacts
- Required evidence fields on compliance reports
- Failure/remediation behavior
- Relationship to later tooling caches (npm/pnpm/playwright/netlify) when those tools become authorized

## Out of scope

- System cleanup of unrelated C: content
- Relocating the project to C: if H: is unavailable
- Guaranteeing host/IDE processes never write outside H: (document exceptions instead)
- Using compliance PASS as documentation-gate PASS

## Dependencies

- `docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md`
- `scripts\enter-citizens-workspace.ps1`
- `scripts\verify-h-drive-only.ps1`
- `docs/00-governance/CURSOR_RETURN_PROTOCOL.md`
- ADR for H-drive-only workspace under `docs/17-decisions/`

## Decisions already made

1. Canonical root is `H:\citizens`.
2. Protocol prevents new project writes outside the root; it does not authorize system cleanup.
3. Every BUILD RETURN includes H-drive compliance result.
4. TEMP/TMP/caches/logs/reports have project-local destinations.
5. If H: is unavailable, stop and report—do not move the root to C:.
6. Documentation gate CLOSED does not suspend H-drive testing.

## Open questions

1. How unavoidable IDE/OS writes should be enumerated in a standing exceptions register.
2. Whether CI (when created) mirrors the same path invariants on runners.
3. Cache size/retention policy under `H:\citizens\cache\`.
4. Alerting threshold for repeated compliance FAILs in a sprint.

## Required outputs

### Test procedure

1. Enter workspace via `H:\citizens\scripts\enter-citizens-workspace.ps1`.
2. Run `H:\citizens\scripts\verify-h-drive-only.ps1`.
3. Confirm report written under `H:\citizens\reports\`.
4. Record PASS/FAIL in BUILD RETURN.
5. On FAIL: stop nonessential dependent commands; re-enter; fix path config; re-verify; do not purge unrelated C: files.

### Minimum evidence fields

- Status (PASS/FAIL)
- Timestamp
- Project root
- Working directory
- Key environment path values (TEMP/TMP/caches as applicable)
- Failures list (if any)
- Documented unavoidable host/IDE exceptions (if any)

### Pass criteria

| ID | Check | Pass condition |
|---|---|---|
| HDC-01 | Root | Active work directory is under `H:\citizens` |
| HDC-02 | Temp | TEMP/TMP(/TMPDIR) point under `H:\citizens\temp` when entry script applied |
| HDC-03 | Caches | Configured package/test caches resolve under `H:\citizens\cache\` when used |
| HDC-04 | Logs/reports | Intentional logs/reports land under project paths |
| HDC-05 | Remediation hygiene | No unrelated C: deletion performed as “fix” |
| HDC-06 | Return reporting | BUILD RETURN includes compliance result and report path |

## Acceptance criteria

- Procedure references real scripts and paths
- Evidence fields match H-drive protocol
- Forbidden remediation is explicit
- Standing requirement for Burt returns is clear
- Compliance PASS ≠ implementation authorization

## Documentation-gate impact

H-drive compliance testing is mandatory operational evidence for audits and every interaction return. It supports gate discipline but does not open the documentation gate.

## Related documents

- `docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md`
- `MASTER_TEST_PLAN.md`
- `SECURITY_TESTS.md`
- `docs/14-deployment/DEPLOYMENT_RETURN_FORMAT.md`
- `docs/00-governance/CURSOR_RETURN_PROTOCOL.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
