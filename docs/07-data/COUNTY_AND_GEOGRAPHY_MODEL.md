# County and Geography Model

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 geography planning for Arkansas counties and related location fields. Not a GIS implementation. Official boundary datasets not yet imported; research/data acquisition not claimed complete. Gate closed; implementation not authorized.

## Purpose

Define how county, city, ZIP, address, and future district geography relate so public county network views stay aggregate-only while admin organizing can assign coverage—and so later legislative-district features can attach without redesigning Person.

## Scope

- Arkansas county reference data expectations (names, slugs, identifiers)
- Person geography fields and precedence when sources conflict
- Public aggregate metrics vs private precise location
- Future legislative district compatibility without launch implementation
- Relationship to forms that prefill county

## Out of scope

- Shipping map tiles or geocoders in application code now
- Turf polygons, walk lists, or canvassing routes (deferred CRM; not launch-authorized)
- Publishing petition geographic-distribution legal sufficiency as computed truth without legal verification workflows
- Public street-address maps

## Dependencies

- `CONCEPTUAL_ENTITY_MODEL.md`, `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../05-user-experience/COUNTY_NETWORK_EXPERIENCE.md`
- `../08-forms/` specs collecting county/ZIP/address
- Arkansas official county list sources (to be verified in research phases—not claimed complete here)

## Decisions already made

- Launch organizing geography centers on Arkansas’s counties as the primary coverage unit.
- Each county has an official display name and a stable URL slug for `/counties/[county-slug]`.
- Public county pages show aggregates and non-identifying status—never supporter street addresses or contact rosters.
- ZIP and user-selected county are acceptable launch inputs; automatic ZIP→county suggestion must be confirmable by the user when used.
- Street address, when collected, is private and purpose-labeled (home vs venue).
- State defaults to Arkansas for organizing messaging; storing state explicitly remains wise.
- Legislative districts are future-compatible attributes, not required launch collect-all fields.
- Deferred turf geometry is not launch-authorized.

## Open questions

- Authoritative county ID scheme (FIPS vs custom) for internal keys.
- Handling of dual-county cities and edge ZIP boundaries.
- Whether major cities get secondary pages at launch or only county pages.
- Small-n suppression thresholds for public counts.
- Whether out-of-state ZIP submissions are accepted for allies with county left unset.

## Required outputs

### County reference attributes

| Attribute | Purpose |
|---|---|
| Official name | Display and admin filters |
| Slug | Public routing |
| Region (optional) | Organizing grouping |
| Active flag | Handle rare naming changes carefully |
| Aggregate counters | Derived supporter/pledge/volunteer/leadership/town-hall status |

### Person geography precedence (planning)

```text
1. User-confirmed county (strong)
2. Host venue county when hosting
3. Suggested county from ZIP (weak until confirmed)
4. Address geocode (future; sensitive; not public)
```

Conflicts surface as admin review flags rather than silent overwrites.

### Field distinctions

| Field | Public? | Notes |
|---|---|---|
| County aggregates | Yes | Subject to small-n policy |
| County leadership status (non-identifying) | Yes | |
| City (aggregate interest) | Careful | Prefer not to publish small city lists of people |
| ZIP on Person | Private | |
| Street address | Private | Never public |
| Legislative district | Private until a public educational district tool is designed without PII | Future |

### Form interaction

- County network CTAs may prefill county on join/volunteer/lead/town-hall forms.
- Prefill does not preselect communication consent.
- Leadership and town-hall forms may require county; join/pledge may require ZIP with county optional-but-encouraged—final required flags live in form specs.

## Acceptance criteria

- County-centric model, slug/name requirements, private precise location, aggregate public posture, and deferred turf exclusion are documented.
- No claim that boundary research imports are complete.
- Gate closed.

## Documentation-gate impact

Supports data, UX county experience, privacy boundary, and future-compatibility audits. Gate remains CLOSED.

## Related documents

- `../05-user-experience/COUNTY_NETWORK_EXPERIENCE.md`
- `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `CONCEPTUAL_ENTITY_MODEL.md`
- `FUTURE_COMPATIBILITY.md`
- `../08-forms/VOLUNTEER_FORM_SPEC.md`

### Planning notes — legal accuracy risks

Do not auto-declare petition geographic requirements satisfied via county counters. Signature rules require verified legal research before public procedural claims.

### Planning notes — privacy

Precise geolocation and addresses stay private; public maps are illustrative/aggregate.

### Planning notes — accessibility

County selection must work without map interaction.

### Planning notes — future compatibility

Stable county keys support later district and turf tables without public exposure at launch.

### Planning notes — public trust

Honest empty counties beat fabricated coverage heatmaps.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
