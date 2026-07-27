# County Network Experience

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 UX planning for public county network views and their relationship to private admin coverage tools. Does not authorize maps implementation or databases. Does not claim research complete. Gate closed.

## Purpose

Describe how residents explore Arkansas county coverage, find local next steps, and understand network progress using aggregates—never public personal addresses or identity lists—while organizers use private admin views for real intake review.

## Scope

- Public county index and county detail experience goals
- Aggregate metrics safe for publication
- Relationship to Join / Volunteer / Lead / Town Hall CTAs
- Accessibility alternatives to map-first design
- Clear separation from admin county coverage tools
- Alignment with geography data model planning

## Out of scope

- Implementing GIS, map tiles, or county pages in code
- Public canvassing turf maps, walk lists, or neighbor directories (deferred CRM; not launch-authorized)
- Publishing petition signature validity by county as operational truth without legal process docs
- Displaying supporter home addresses or contact details publicly under any county UI

## Dependencies

- `USER_JOURNEYS.md`, `MOBILE_FIRST_REQUIREMENTS.md`
- `../07-data/COUNTY_AND_GEOGRAPHY_MODEL.md`, `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../09-admin/LAUNCH_ADMIN_SCOPE.md`
- `../04-information-architecture/` routes for `/counties` and `/take-action/county-network` (planned)
- `../00-governance/SCOPE_BOUNDARIES.md`

## Decisions already made

- Public county views show aggregated counts and qualitative coverage status, not people.
- No public addresses, emails, phones, or full names of supporters on county pages.
- County geography uses official Arkansas county names and stable slugs in data planning.
- Leadership presence is expressed as status (e.g., seeking leader / application under review / leader engaged) without exposing private applicant packets publicly.
- Admin county coverage may show identifiable intake records only to authorized roles.
- Deferred volunteer turf and walk-list experiences are not launch-authorized and must not appear as public “network” features.
- Mobile experience prefers list + search with optional map illustration, not map-only navigation.

## Open questions

- Precise public status vocabulary after content review (labels must avoid implying legal authority).
- Whether unincorporated areas and major cities appear as overlays on county pages at launch or later.
- Thresholds for displaying low counts (privacy: suppress or bucket very small numbers)—policy to finalize with privacy docs.
- How the statewide “60,000” goal appears beside county aggregates without implying each county share is a legal quota.

## Required outputs

### Public experience structure

```text
County network overview (statewide aggregates + how to join)
      ↓
County index (searchable list; optional map illustration)
      ↓
County detail (aggregates, status, local CTAs)
      ↓
Action forms (join / volunteer / lead / town hall) with county prefilled when possible
```

### Public metrics (allowed candidates)

| Metric | Public? | Notes |
|---|---|---|
| Supporter / pledge / volunteer counts (aggregated) | Yes, subject to small-number policy | No identity drill-down |
| Leadership status (non-identifying) | Yes | No public bio from application by default |
| Town-hall interest status (e.g., seeking host) | Yes as status | No host home address |
| Named volunteer roster | No | Private |
| Street addresses / precise locations | No | Never public |
| Individual legislator contact reports | No | Private admin |

### CTA behavior on county pages

- Primary: Join the Network / Volunteer in this county / Apply to Lead / Town hall interest.
- Secondary: Learn Arkansas options; read legal limits; research library.
- Prefill county on forms when navigating from a county page; user may change county.
- Do not auto-check communication consents because county was prefilled.

### Admin contrast (not public UX)

Organizers review identifiable records, notes, duplicate warnings, and exports in the launch admin console. That experience is specified under `docs/09-admin/` and must not leak into public county templates.

### Accessibility

- Provide a full HTML list of counties equivalent to any map.
- Status meanings available in text, not color alone.
- Map images need text alternatives describing that they are navigational aids for county selection, not demographic surveillance displays.

## Acceptance criteria

- Public vs admin county experiences are separated.
- No public addresses or identity rosters; aggregates only with privacy caution for small numbers noted as open policy detail.
- Deferred turf/CRM explicitly excluded.
- CTAs integrate without preselected consent.
- Gate closed; implementation not authorized.

## Documentation-gate impact

Required for UX, privacy/public-boundary, and data-model alignment audits. Small-number publication policy and IA routes still need completion elsewhere. Gate remains CLOSED.

## Related documents

- `../07-data/COUNTY_AND_GEOGRAPHY_MODEL.md`
- `../07-data/PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../09-admin/LAUNCH_ADMIN_SCOPE.md`
- `USER_JOURNEYS.md`
- `../06-design-system/TRUST_PATTERN_LIBRARY.md`

### Planning notes — legal accuracy risks

County pages must not present coverage metrics as evidence of petition legal sufficiency or election outcomes.

### Planning notes — privacy

Aggregates, status flags, and CTAs only. Street addresses never public. Consider bucketing small counts.

### Planning notes — accessibility

Map is optional enhancement; list is required equivalent.

### Planning notes — future compatibility

County IDs/slugs should remain stable for later volunteer platform assignment objects without exposing those objects publicly at launch.

### Planning notes — public trust

Show organizing honesty: early counties look early. Do not fake density.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
