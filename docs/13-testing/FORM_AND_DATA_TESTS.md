# Form and Data Tests

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 tests for intake forms, consent records, validation, persistence, admin visibility, exports, and public/private boundary enforcement on data paths.

## Purpose

Ensure launch forms collect only approved fields, honor consent rules, store reviewable records, and never leak private data to public surfaces—including error paths and client bundles.

## Scope

- Each launch form: required fields, validation, success, failure
- Consent default and persistence
- Duplicate warning behavior (admin)
- CSV export authorization
- Public route negative tests for PII absence
- County aggregate suppression if public aggregates exist
- Retention/deletion process hooks at test level (manual OK at launch)

## Out of scope

- Voter-file matching tests
- Automated drip-campaign tests
- Full CRM merge/dedup engines beyond duplicate warning
- Executing data tests against production before authorization

## Dependencies

- `docs/08-forms/`, `docs/07-data/` as authored
- `docs/11-security-privacy/CONSENT_AND_COMMUNICATION_RULES.md`
- `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `FORM_ACCESSIBILITY_RULES.md`
- `USER_ACCEPTANCE_TESTS.md`

## Decisions already made

1. Launch form set is defined in scope boundaries.
2. Consent is not preselected for optional channels.
3. Admin export and consent review are in scope.
4. Private data must not appear on public pages.
5. Minimization forbids silent deferred-platform fields.
6. Gate CLOSED; specifications precede implementation tests.

## Open questions

1. Exact validation regex/rules per field from final form dictionary.
2. Duplicate matching keys (email-only vs email+phone).
3. Export column allowlist finalization.
4. Test data disposal procedure in production.

## Required outputs

### Form matrix tests

| ID | Target | Pass condition |
|---|---|---|
| FDT-01 | Pledge | Valid submission persists; invalid blocked with field errors |
| FDT-02 | Volunteer | Interests stored; required fields enforced |
| FDT-03 | Leadership | Application fields stored for admin review |
| FDT-04 | Town-hall | Interest stored |
| FDT-05 | Legislative action | Interest stored |
| FDT-06 | Consent | Optional channel controls default unchecked; grant stored with timestamp/purpose |
| FDT-07 | Spam/abuse | Excessive submits rate-limited or equivalently controlled |
| FDT-08 | Admin list | Records appear with expected fields |
| FDT-09 | Status/notes | Updates persist |
| FDT-10 | Duplicate warning | Triggers for designed match key |
| FDT-11 | CSV export | Only authenticated admin; columns allowlisted |
| FDT-12 | Public PII scan | Public HTML/JSON/sitemap lack intake PII |
| FDT-13 | Aggregate suppression | Public county figures respect minimum-n when enabled |
| FDT-14 | Field minimization | No unauthorized deferred-platform fields in launch schemas |

### Evidence

Store request/response redacted samples and scan outputs under `H:\citizens\reports\` when executed.

## Acceptance criteria

- All launch forms covered
- Consent and boundary tests mandatory
- Export auth tested
- Deferred fields explicitly tested for absence
- No execution claimed during CLOSED gate for product APIs

## Documentation-gate impact

Mandatory testing/privacy/forms gate input. Does not authorize standing up databases or handlers.

## Related documents

- `MASTER_TEST_PLAN.md`
- `SECURITY_TESTS.md`
- `docs/11-security-privacy/PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `docs/11-security-privacy/CONSENT_AND_COMMUNICATION_RULES.md`
- `ACCESSIBILITY_TESTS.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
