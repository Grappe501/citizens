# User Acceptance Tests

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 UAT catalog for launch journeys. Cases are specified for later execution; they are not currently executable against a production application because implementation is NOT AUTHORIZED.

## Purpose

Define acceptance scenarios that prove a resident can learn, verify sources, submit intakes, and that an admin can review intakes—matching charter purposes without deferred platform behavior.

## Scope

- Public education and navigation journeys
- Source library verification journeys
- Each launch intake form happy path and critical unhappy path
- Admin review happy paths for totals, recent signups, status, notes, export
- Mobile and keyboard spot acceptance
- Negative tests ensuring deferred features are absent

## Out of scope

- Shift scheduling, turf, phone bank, volunteer self-service UAT
- Donor platform UAT
- Load testing as UAT substitute
- Executing UAT before gate PASS and a testable deploy

## Dependencies

- `MASTER_TEST_PLAN.md`
- IA/UX/form docs as authored
- `SCOPE_BOUNDARIES.md`
- `docs/15-launch/SOFT_LAUNCH_PLAN.md`

## Decisions already made

1. Launch people classifications and admin capabilities are fixed in scope boundaries.
2. Hard legal messaging boundary is in scope for UAT observation.
3. Steve holds go/no-go; UAT evidence informs that decision.
4. Soft launch may use a reduced audience with the same critical cases.
5. Burt records results under `H:\citizens\reports\` when executed.
6. Gate CLOSED now.

## Open questions

1. Named UAT participants and schedule relative to soft launch.
2. Whether production UAT uses marked test submissions that are later deleted.
3. Pass threshold if minor UX nits remain.
4. Video evidence requirements versus written checklists.

## Required outputs

### Critical public cases

| ID | Journey | Pass condition |
|---|---|---|
| UAT-P01 | Land on home, understand purpose | Brand/purpose clear; no false nullification claim |
| UAT-P02 | Complete education path on what *Citizens United* held | Distinctions visible; citations reachable |
| UAT-P03 | Open source library entry and follow citation | Source opens/resolves; context readable |
| UAT-P04 | Submit pledge intake | Success state; data present for admin |
| UAT-P05 | Submit volunteer intake | Success; interests captured |
| UAT-P06 | Submit leadership intake | Success; reviewable record |
| UAT-P07 | Submit town-hall interest | Success |
| UAT-P08 | Submit legislative-action interest | Success |
| UAT-P09 | Open privacy/terms/accessibility pages | Pages present and readable |
| UAT-P10 | Mobile primary journey | Completable without horizontal trapping |

### Critical admin cases

| ID | Journey | Pass condition |
|---|---|---|
| UAT-A01 | Secure login | Unauthenticated users blocked |
| UAT-A02 | Dashboard totals | Totals reflect intakes |
| UAT-A03 | Review recent signups | Records visible with expected fields |
| UAT-A04 | Status + notes update | Persists; audited if required |
| UAT-A05 | Consent review | Consent fields visible |
| UAT-A06 | Duplicate warning | Warns without public leakage |
| UAT-A07 | CSV export | File generated for authorized admin only |
| UAT-A08 | County coverage view | Admin-safe view works |

### Absence cases

| ID | Check | Pass condition |
|---|---|---|
| UAT-X01 | No shift scheduler UI | Not present |
| UAT-X02 | No turf/canvass module | Not present |
| UAT-X03 | No volunteer self-service account area | Not present |

## Acceptance criteria

- Critical IDs cover public, admin, and absence checks
- Pass conditions are observable
- Execution deferred until authorized build exists
- Results format compatible with launch checklist
- Legal hard boundary included in UAT-P01/P02

## Documentation-gate impact

UAT catalog is a mandatory testing gate input. Listing cases does not authorize building the app or running production UAT early.

## Related documents

- `MASTER_TEST_PLAN.md`
- `FORM_AND_DATA_TESTS.md`
- `CONTENT_AND_CITATION_TESTS.md`
- `docs/15-launch/LAUNCH_CHECKLIST.md`
- `docs/00-governance/SCOPE_BOUNDARIES.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
