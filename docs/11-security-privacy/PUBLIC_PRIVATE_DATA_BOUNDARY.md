# Public / Private Data Boundary

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 boundary specification separating public educational surfaces from private intake and admin data. Planning only; no schemas or APIs are created by this document.

## Purpose

Make the public/private split non-negotiable and testable: which fields and aggregates may appear on the public website, which records exist only behind admin authentication, and which derived views (such as county coverage) must suppress or omit personal identifiers.

## Scope

- Classification of data elements as Public, Internal/Admin, or Forbidden-on-public
- Rules for aggregates, search indexes, client bundles, sitemaps, and exports
- County coverage and dashboard totals as public-safe vs admin-only variants
- Citation/source library as public content (non-PII)
- Test hooks for boundary verification

## Out of scope

- Implementing row-level security code
- Publishing live county maps before accessibility alternatives and suppression rules are accepted
- Mixing deferred voter-file attributes into launch records
- Public leaderboards of named supporters without Steve’s explicit future authorization (default: forbidden)

## Dependencies

- `PRIVACY_MODEL.md`, `THREAT_MODEL.md`, `ADMIN_ACCESS_SECURITY.md`
- `docs/07-data/` county and model plans as authored
- `docs/10-technical-architecture/CONTENT_STORAGE_PLAN.md`
- `docs/13-testing/FORM_AND_DATA_TESTS.md`, `SECURITY_TESTS.md`
- `SCOPE_BOUNDARIES.md`

## Decisions already made

1. Private supporter data must not appear on public pages.
2. Launch admin can view county coverage and dashboard totals; public equivalents, if any, must be non-identifying.
3. Source library and educational pages are public after review; they are not a place to store intake PII.
4. CSV export is an admin capability, not a public download.
5. Duplicate warnings are admin-facing tools, not public oracles.
6. Documentation gate CLOSED; boundary must be designed before implementation.

## Open questions

1. Will any public “movement strength” counters ship at launch, and if so what suppression rules apply?
2. Are town-hall host names ever public, or always admin-only until a later organizing phase?
3. Do leadership applicant narratives remain admin-only indefinitely at launch?
4. What robots/sitemap rules prevent accidental exposure of admin routes?

## Required outputs

### Classification rules

| Classification | Meaning | Examples |
|---|---|---|
| Public | Safe on unauthenticated pages | Educational copy, citations, privacy/terms/accessibility pages |
| Admin-private | Authenticated intake review only | Names, emails, phones, notes, consent details, raw signups |
| Derived-public (conditional) | Aggregates only with suppression | County counts meeting minimum-n; statewide totals without identities |
| Never-public | Forbidden on public surfaces even if aggregate | Exact addresses, export files, admin notes, auth tokens |

### Hard prohibitions

1. No public JSON, HTML, or script payload may include intake emails, phones, or free-text personal notes.
2. No “supporter wall” of personal data at launch.
3. No client-side admin SDK keys that grant read of private tables.
4. Preview environments must not mirror production private datasets for convenience demos.
5. Error messages must not leak whether an email already exists beyond Steve-approved UX.

### County and dashboard boundary

- **Admin:** May show identifiable recent signups, filters, and per-record county fields.
- **Public (if enabled):** Counts or choropleth-style aggregates only, with accessibility text alternatives and suppression when counts are too small to protect identity.

## Acceptance criteria

- Every launch field maps to a classification
- Public aggregates have suppression rules before enablement
- Export and admin routes are classified admin-private
- Security and data tests can assert these rules
- Deferred voter-file fields are absent from launch boundary

## Documentation-gate impact

This boundary is a mandatory privacy and data-model gate input. Gate PASS requires the boundary to be documented and later testable; this file alone does not authorize implementation.

## Related documents

- `PRIVACY_MODEL.md`
- `ADMIN_ACCESS_SECURITY.md`
- `THREAT_MODEL.md`
- `docs/10-technical-architecture/SYSTEM_CONTEXT.md`
- `docs/12-accessibility/MAP_AND_DATA_ALTERNATIVES.md`
- `docs/13-testing/SECURITY_TESTS.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
