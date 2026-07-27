# Accessibility Tests

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 accessibility test plan aligned to WCAG 2.2 AA. Tests execute against UI only after implementation is authorized; planning completeness is auditable now.

## Purpose

Specify automated and manual accessibility test procedures, sample coverage, evidence format, and fail criteria so launch acceptance cannot rest on a single scanner green check.

## Scope

- Automated scans of primary routes (when UI exists)
- Keyboard-only walkthroughs
- Screen-reader spot checks on forms and education pages
- Map/chart alternative verification
- Admin critical path checks
- Mapping to `ACCESSIBILITY_ACCEPTANCE_CHECKLIST.md`

## Out of scope

- Claiming conformance in Phase 0 without UI
- AAA testing as mandatory
- Full AT certification lab engagement unless Steve adds it
- Deferred platform screens

## Dependencies

- All `docs/12-accessibility/` rules and checklist
- `MASTER_TEST_PLAN.md`
- `USER_ACCEPTANCE_TESTS.md`
- H-drive reports path conventions

## Decisions already made

1. Target is WCAG 2.2 AA.
2. Automated + manual evidence both required when testable UI exists.
3. Form errors, focus, consent labels, and map alternatives are priority probes.
4. Reports stay under `H:\citizens\reports\`.
5. Blocker a11y defects block launch acceptance claims.
6. Gate CLOSED.

## Open questions

1. Chosen automated scanner(s) after stack ADR (tooling not finalized here).
2. Mandatory AT matrix (e.g., NVDA+Firefox, VoiceOver+Safari).
3. Soft-launch retest cadence after content edits.
4. Severity rubric mapping WCAG failures to launch blocker vs major.

## Required outputs

### Procedure

1. **Automated:** Scan home, education samples, each form, source library sample, policy pages, admin login/list (authenticated). Save reports on H:.
2. **Keyboard:** Tab through each primary journey; confirm focus visibility, order, no traps, operable controls.
3. **Forms:** Trigger validation; confirm summary, field errors, focus, unchecked consent.
4. **AT spot checks:** Read headings, links, errors, success, table headers.
5. **Graphics:** Confirm text + table alternatives and suppression.
6. **Triaging:** Map each finding to checklist item; mark blocker/major/minor.

### Required cases

| ID | Case | Pass condition |
|---|---|---|
| A11Y-01 | Home keyboard nav | All interactive elements reachable; focus visible |
| A11Y-02 | Education page structure | Headings logical; citations accessible |
| A11Y-03 | Each intake form labels | Programmatic labels present |
| A11Y-04 | Validation errors | Announced/described; focus managed |
| A11Y-05 | Consent controls | Clear names; unchecked defaults |
| A11Y-06 | Map/chart alternatives | Summary + table when graphics exist |
| A11Y-07 | Contrast sample | AA text contrast on sampled components |
| A11Y-08 | Admin review path | Keyboard operable authenticated flow |
| A11Y-09 | Reduced motion | Motion respects preference when motion used |
| A11Y-10 | Checklist completion | Implementation section completed with evidence paths |

## Acceptance criteria

- Procedures cover automated, keyboard, AT, forms, graphics, admin
- Evidence location is H-drive compliant
- Checklist linkage explicit
- Tooling not falsely finalized
- No conformance claim while gate CLOSED / UI absent

## Documentation-gate impact

Mandatory accessibility testing input for gate audits. Completing the plan is necessary; executing product scans awaits authorized UI.

## Related documents

- `docs/12-accessibility/ACCESSIBILITY_ACCEPTANCE_CHECKLIST.md`
- `MASTER_TEST_PLAN.md`
- `FORM_AND_DATA_TESTS.md`
- `CONTENT_AND_CITATION_TESTS.md`
- `docs/15-launch/LAUNCH_CHECKLIST.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
