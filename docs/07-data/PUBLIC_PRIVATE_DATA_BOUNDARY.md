# Public / Private Data Boundary

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 planning for what may appear on public pages versus what remains private to authenticated admin review. No implementation. Research not claimed complete. Gate closed.

## Purpose

Draw a hard line: private supporter information—including street addresses—never appears on public pages; public county and network metrics stay aggregated and non-identifying; admin tools alone handle identifiable intake records.

## Scope

- Classification of data elements as Public, Private-admin, or Internal-sensitive
- Rules for county pages, confirmations, source library, and about pages
- Export and screenshot risks
- Alignment with UX county network and admin scope
- Small-number aggregation caution

## Out of scope

- Implementing field-level encryption or row-level security code now
- Public volunteer directories or leader bios from application packets (not launch scope)
- Deferred CRM shared walk lists (not launch-authorized)
- Publishing home addresses under any “transparency” rationale

## Dependencies

- `DATA_STRATEGY.md`, `CONCEPTUAL_ENTITY_MODEL.md`, `COUNTY_AND_GEOGRAPHY_MODEL.md`
- `../05-user-experience/COUNTY_NETWORK_EXPERIENCE.md`
- `../09-admin/LAUNCH_ADMIN_SCOPE.md`
- `../11-security-privacy/` (planned)
- `../00-governance/PROJECT_CHARTER.md`

## Decisions already made

- Never publicly display private supporter information.
- Do not expose home addresses publicly—**no public addresses**.
- Public county totals must be aggregated and must not expose identities.
- Confirmation pages may echo what the user just submitted back to that user in a private response context, but must not create shareable public profile URLs containing address or phone.
- Admin CSV exports are private and access-controlled; exporting does not make data public.
- Consent statuses are private admin/review data except for the user’s own controls.
- Leadership application narratives are private.
- Deferred volunteer tools must inherit this boundary; walk lists are not a launch public feature and are not launch-authorized.

## Open questions

- Exact small-n suppression rule (hide counts below N vs bucket as “<5”).
- Whether first-name-only testimonials ever appear, and only with explicit separate consent (default launch: no public testimonials system).
- CDN caching rules for pages that might accidentally include personalized fragments (architecture later must avoid personalization in public caches).

## Required outputs

### Classification matrix (representative)

| Data element | Classification | Public rule |
|---|---|---|
| Educational content & citations | Public | Allowed |
| Legal-limits explanations | Public | Required where relevant |
| Statewide/county aggregate counts | Public | Aggregates only; small-n policy |
| County leadership status (non-identifying) | Public | No names by default |
| Person name | Private-admin | Not on county pages |
| Email / phone | Private-admin | Never public |
| Street address / venue private details | Private-admin / sensitive | **Never public** |
| ZIP on person | Private-admin | Not listed publicly per person |
| Consent flags | Private-admin | User sees own choices on form only |
| Admin notes | Internal-sensitive | Admin only |
| Legislative action reports | Private-admin | Not public by default |
| Duplicate warnings | Internal | Admin only |

### Boundary diagram

```text
Public site
  ✓ education, sources, aggregate coverage, CTAs, policies
  ✗ names, emails, phones, street addresses, private notes

Launch admin (authenticated)
  ✓ intake records, consents, notes, exports, duplicate review
  ✗ not a public page; not deferred CRM automation
```

### Engineering/planning implications

- Public queries must not select PII columns for county pages.
- Personalized thank-you routes should use one-time or session context, not permanent public tokens with PII.
- Logs must avoid writing address/email to public analytics tools without scrubbing (analytics plan later).
- Screenshots in marketing must not include admin PII.

## Acceptance criteria

- Explicit no-public-addresses rule and aggregate-only county metrics.
- Classification matrix covers core Person and organizing fields.
- Deferred CRM walk lists excluded from launch public scope.
- Gate closed.

## Documentation-gate impact

Central artifact for privacy and scope-control audits. Gate remains CLOSED until broader privacy docs and implementations are authorized post-PASS.

## Related documents

- `../05-user-experience/COUNTY_NETWORK_EXPERIENCE.md`
- `COUNTY_AND_GEOGRAPHY_MODEL.md`
- `../09-admin/EXPORT_AND_DELETION_WORKFLOW.md`
- `../11-security-privacy/README.md`
- `DATA_RETENTION_AND_DELETION.md`

### Planning notes — legal accuracy risks

Do not publish unverified procedural claims to “fill” public county pages.

### Planning notes — privacy

This document is the privacy boundary contract for data display.

### Planning notes — accessibility

Public aggregates and status text must remain intelligible without implying private map pins.

### Planning notes — future compatibility

Future volunteer apps need authenticated zones; do not weaken public boundary to “make CRM easier.”

### Planning notes — public trust

Protecting supporters’ addresses is non-negotiable credibility.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
