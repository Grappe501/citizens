# Data Strategy

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 data planning. Defines strategy only—no databases, migrations, ORMs, or production schemas. Does not claim research complete. Implementation not authorized. Gate closed.

## Purpose

Establish the core data principle—one person, many roles—and the minimization, classification, consent, and future-compatibility rules that govern launch intake without building a volunteer CRM.

## Scope

- Guiding principles for launch data collection and use
- Entity families and relationship strategy at conceptual level
- Public vs private classification posture
- Consent as first-class data
- Compatibility hooks for a deferred volunteer-management platform
- Alignment with admin intake-and-review capabilities

## Out of scope

- Creating databases or provisioning providers
- Voter-file matching, donor CRM, or petition signature validation systems (deferred / not launch-authorized)
- Implementing automated communications products
- Publishing private supporter datasets

## Dependencies

- `CONCEPTUAL_ENTITY_MODEL.md`, `PERSON_IDENTITY_AND_DEDUPLICATION.md`, `COUNTY_AND_GEOGRAPHY_MODEL.md`
- `FUTURE_COMPATIBILITY.md`, `DATA_RETENTION_AND_DELETION.md`, `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../08-forms/` field specs and consent plan
- `../00-governance/SCOPE_BOUNDARIES.md`, `PROJECT_CHARTER.md`
- `../09-admin/FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md`

## Decisions already made

- Core principle:

```text
One person record
      ↓
Many roles, pledges, interests, actions, and consent records
```

- Do not create separate disconnected databases for pledges, volunteers, and leaders.
- Launch collects only what organizing intake and accurate follow-up need; minimize by default.
- Consent for email, text, and phone are separate records/fields with language version and timestamp; never preselected at capture.
- Private supporter data—including street addresses—never appears on public pages.
- County public metrics are aggregates only.
- Launch admin is intake-and-review; deferred volunteer CRM features are not launch-authorized but must not be made impossible by siloed data.
- Paid-canvasser program data models are out of launch scope.
- Secrets and credentials never live in Git or public datasets.

## Open questions

- Exact database provider and hosting (ADR pending)—strategy must stay portable.
- Small-number suppression thresholds for public aggregates.
- Whether phone is required for any launch form or always optional.
- Retention period numeric defaults pending privacy/legal review (framework in retention doc).

## Required outputs

### Strategy pillars

| Pillar | Rule |
|---|---|
| Unity | One Person; roles are relations/flags/events |
| Minimization | Collect for stated purpose; progressive forms |
| Consent integrity | Channel-specific; versioned; revocable; never preselected |
| Boundary | Public aggregates ≠ private records |
| Reviewability | Admin can search, filter, note, export, flag duplicates |
| Expandability | Stable IDs and normalized interests for future platform |
| Honesty | Data model must not require fake “assignment” objects at launch |

### Launch classification (people)

Supporter; pledge signer; volunteer; leadership applicant; town-hall host/interest; legislative action participant—attached to one Person.

### Data purposes (launch)

| Purpose | Examples |
|---|---|
| Education follow-up | Email updates if consented |
| Organizing intake | Volunteer interests, leadership applications |
| Coverage planning | County aggregates and admin gap analysis |
| Accountability | Consent proof, timestamps, form source page |
| Legal/privacy ops | Export and deletion requests |

### Non-purposes at launch

Scheduling labor; turf routing; auto-SMS blasts beyond consented product decisions later; public directories; voter-file enrichment.

### Quality principles

- Prefer user-confirmed county over silent inferred-only geography when inference is uncertain.
- Record pledge and consent language versions for auditability.
- Soft-deduplicate on email with human review; do not merge destructively without rules in deduplication doc.

## Acceptance criteria

- One-person-many-roles principle is explicit.
- Minimization, consent-never-preselected, no public addresses, and deferred CRM boundary are explicit.
- No database implementation authorized.
- Gate closed banners present.

## Documentation-gate impact

A data model is required for gate PASS. This strategy plus entity/identity/geography/retention/boundary docs form the Phase 0 core. Gate remains CLOSED until audits PASS and Steve authorizes implementation.

## Related documents

- `CONCEPTUAL_ENTITY_MODEL.md`
- `PERSON_IDENTITY_AND_DEDUPLICATION.md`
- `COUNTY_AND_GEOGRAPHY_MODEL.md`
- `FUTURE_COMPATIBILITY.md`
- `DATA_RETENTION_AND_DELETION.md`
- `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../09-admin/FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md`
- `../08-forms/FORM_MASTER_SPECIFICATION.md`

### Planning notes — legal accuracy risks

Do not store or display “legal conclusions” as user attributes that could be mistaken for advice. Keep claims in content/CMS with review status, separate from Person PII.

### Planning notes — privacy

PII minimization and purpose limitation are binding planning commitments.

### Planning notes — accessibility

Data strategy affects form field counts; progressive disclosure supports cognitive accessibility.

### Planning notes — future compatibility

Normalized Person and event tables beat per-form silos when a volunteer platform arrives later (still deferred, not launch-authorized).

### Planning notes — public trust

People trust organizers who do not over-collect or publicly expose them.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
