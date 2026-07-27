# Conceptual Entity Model

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 conceptual entity model. Not a physical schema, SQL, Prisma migrations, or provider-specific DDL. Field lists guide form specs and future schema design. Research not claimed complete. Implementation not authorized.

## Purpose

Describe launch entities and relationships so forms, admin review, privacy boundaries, and future compatibility share one vocabulary—centered on one Person with many roles and events.

## Scope

- Conceptual entities: Person, Role associations, Consent, Pledge, Volunteer Interest, Leadership Application, Legislative Action, Town Hall Interest, County, and supporting audit/metadata concepts
- Relationship cardinality at conceptual level
- Status fields needed for intake review
- Explicit non-entities at launch (deferred CRM objects)

## Out of scope

- Creating tables or enums in code
- Voter, donor, petition-signature-validity, shift, turf, or message-blast entities as launch builds (deferred; not launch-authorized)
- Public profile entities

## Dependencies

- `DATA_STRATEGY.md`, `PERSON_IDENTITY_AND_DEDUPLICATION.md`, `COUNTY_AND_GEOGRAPHY_MODEL.md`
- `FUTURE_COMPATIBILITY.md`, `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../08-forms/` specifications
- `../09-admin/LAUNCH_ADMIN_SCOPE.md`

## Decisions already made

- Person is the hub; role-specific data hangs off Person rather than separate people silos.
- Consent is stored with language version, timestamp, source, and channel flags/records.
- Pledge stores pledge type, language version, status, and interest flags.
- County is a reference entity with official naming and slug; public counts are derived aggregates, not a reason to store public PII on County.
- Leadership applications carry review status and internal notes (admin-only).
- Street address fields, when present, are private.
- Soft delete / deletion request states belong in retention planning and must be representable.
- Deferred entities are reserved in `FUTURE_COMPATIBILITY.md` only.

## Open questions

- Whether roles are boolean flags on Person, a PersonRole link table, or event-sourced classifications—conceptual model allows any; physical ADR later.
- Exact enum values for leadership review status after admin workflow finalization.
- IP/user-agent retention necessity and duration for consent audit (legal review).

## Required outputs

### Relationship overview

```text
Person 1──* Consent
Person 1──* Pledge
Person 1──* VolunteerInterest
Person 1──* LeadershipApplication
Person 1──* LegislativeAction
Person 1──* TownHallInterest
Person *──1 County (primary organizing county, optional until known)
County 1──* Person (many residents/supporters associated)
```

### Person

| Field group | Conceptual fields |
|---|---|
| Identity | Person ID; first name; last name; preferred name |
| Contact | Email; phone |
| Geography | Address lines (private if collected); city; county FK/slug; ZIP; state |
| Metadata | Created/updated timestamps; record source; duplicate status |
| Classification helpers | Derived or related role indicators for admin filters |

### Consent

Person ID; email consent; text consent; phone consent; consent language version; timestamp; source page; technical audit fields where appropriate; revocation timestamp; purpose notes as needed for volunteer coordination consent if separate.

### Pledge

Person ID; pledge type; pledge language version; status; date pledged; county; future petition interest; legislative-action interest; referendum-network interest.

### Volunteer Interest

Person ID; interest areas; availability; skills; travel willingness; county preference; city preference; notes; submitted timestamp; review status for follow-up.

### Leadership Application

Person ID; role interests; county; city; experience; availability; motivation; review status; internal notes; submitted timestamp. References only if later approved—default launch planning avoids unnecessary reference PII.

### Legislative Action

Person ID; legislator-contact pledge and/or report type; action type; date; reported result; follow-up permission; private notes.

### Town Hall Interest

Person ID; attend; host; speak; provide venue; county; city; estimated capacity; venue details when hosting (private); accessibility notes; preferred dates; local partners; notes.

### County

Official county name; slug; region (optional planning attribute); supporter count; pledge count; volunteer count; leadership status; town-hall status—as aggregates or derived views for public/admin as appropriate.

### Supporting concepts

| Concept | Purpose |
|---|---|
| FormSubmission metadata | Form ID, page, timestamp, spam score signals |
| AdminNote | Internal note on a record |
| ExportEvent | Who exported what when (planning for audit) |
| DeletionRequest | User or admin initiated erasure workflow |

### Launch non-entities (do not build)

Team roster graphs; Shift; Turf; CanvassAssignment; PhoneBankSession; TrainingModuleProgress; VolunteerAccount; MessageAutomation; VoterMatch; DonorGift—deferred, not launch-authorized.

## Acceptance criteria

- Hub-and-spoke Person model documented with launch entities and excluded deferred entities.
- Private address treatment and consent versioning included.
- No physical schema claimed as implemented.
- Gate closed.

## Documentation-gate impact

Primary data-model artifact for gate audits, complemented by identity, geography, retention, and boundary docs. Gate remains CLOSED.

## Related documents

- `DATA_STRATEGY.md`
- `PERSON_IDENTITY_AND_DEDUPLICATION.md`
- `COUNTY_AND_GEOGRAPHY_MODEL.md`
- `FUTURE_COMPATIBILITY.md`
- `DATA_RETENTION_AND_DELETION.md`
- `../08-forms/FORM_MASTER_SPECIFICATION.md`

### Planning notes — legal accuracy risks

Do not model “overturn status” as a Person field. Legal content stays in reviewed content systems.

### Planning notes — privacy

Admin notes and addresses are sensitive; limit roles that can read them.

### Planning notes — accessibility

Entity field counts drive form UX; keep optional fields optional.

### Planning notes — future compatibility

Stable Person IDs and event tables enable later assignments without migration nightmares.

### Planning notes — public trust

Derived public county stats must not re-identify individuals.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
