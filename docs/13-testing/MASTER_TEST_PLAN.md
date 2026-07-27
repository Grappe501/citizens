# Master Test Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 master test plan. Defines strategy, layers, environments, and exit criteria for launch. No application test suites are executed as product tests while the documentation gate is CLOSED; H-drive and governance validations remain in force now.

## Purpose

Unify testing across UAT, content/citations, forms/data, accessibility, security, and H-drive compliance so Burt’s later implementation slices have a single quality bar and Ernie can audit evidence against named plans.

## Scope

- Test layers: static/docs validation, unit/component (post-implementation), integration, end-to-end journeys, accessibility, security, content accuracy, operational/H-drive
- Environments: local, preview, production smoke
- Roles: Burt executes; Ernie designs audit instructions; Steve accepts go/no-go
- Traceability from requirements docs to test docs in this folder

## Out of scope

- Running product E2E suites before application implementation is authorized
- Performance benchmarking as a primary launch gate (smoke only unless Steve expands)
- Testing deferred CRM/scheduling/turf features as if in scope
- Destructive testing on production without Steve authorization

## Dependencies

- All sibling plans in `docs/13-testing/`
- Requirements across `docs/03`–`docs/12`, `docs/14`, `docs/15`
- `DEFINITION_OF_DONE.md`, `DOCUMENTATION_GATE.md`
- `H_DRIVE_ONLY_PROTOCOL.md`

## Decisions already made

1. Definition of done includes validation appropriate to the slice.
2. H-drive compliance is required on BUILD RETURNs.
3. Accessibility target is WCAG 2.2 AA with manual + automated evidence when UI exists.
4. Legal/content accuracy tests are first-class, not optional.
5. Security tests must cover public/private boundary and admin authz.
6. Gate CLOSED; this plan is documentation, not permission to code tests against a non-existent app.

## Open questions

1. Minimum E2E browser set for launch sign-off.
2. Whether preview environment data fixtures are synthetic-only (expected yes).
3. Who signs UAT besides Steve for soft launch.
4. Quarantine policy for flaky tests during the 24-hour sprint.

## Required outputs

### Test documentation map

| Plan | Focus |
|---|---|
| `USER_ACCEPTANCE_TESTS.md` | Journey-level acceptance |
| `CONTENT_AND_CITATION_TESTS.md` | Claims, citations, distinctions |
| `FORM_AND_DATA_TESTS.md` | Intake integrity, consent, boundary |
| `ACCESSIBILITY_TESTS.md` | WCAG 2.2 AA evidence |
| `SECURITY_TESTS.md` | Authz, secrets, exposure |
| `H_DRIVE_COMPLIANCE_TEST.md` | Workspace path discipline |

### Entry / exit

**Documentation-gate entry:** plans exist, no unfinished placeholders, scope aligned.
**Implementation test entry:** gate PASS + Steve authorization + testable build.
**Launch exit:** critical UAT, content, form, a11y, security, and H-drive results PASS or waived in writing by Steve; blockers listed.

### Defect severity for launch

| Severity | Launch rule |
|---|---|
| Blocker | Must fix or Steve written deferral |
| Major | Fix before broad launch; soft launch only with Steve acceptance |
| Minor | Track; must not violate legal hard boundaries |

### Evidence location

All intentional reports under `H:\citizens\reports\` (and docs audits under `docs/18-audits/`).

## Acceptance criteria

- All six sibling test docs exist and cross-link
- Layers and exit criteria are defined
- Deferred features excluded from required suites
- H-drive compliance included as standing test
- No false claim that product tests already passed

## Documentation-gate impact

Master and sibling test plans are mandatory testing-domain gate inputs. Their existence does not authorize application implementation or imply product readiness.

## Related documents

- Sibling files in `docs/13-testing/`
- `docs/15-launch/LAUNCH_CHECKLIST.md`
- `docs/00-governance/DEFINITION_OF_DONE.md`
- `docs/12-accessibility/ACCESSIBILITY_ACCEPTANCE_CHECKLIST.md`
- `docs/18-audits/AUDIT_INDEX.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
