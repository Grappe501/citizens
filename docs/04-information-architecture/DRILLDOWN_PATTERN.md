```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Drilldown Pattern

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This pattern plans educational depth progression. It does not authorize implementation of page templates or routers.

## Purpose

Describe the repeatable visitor path from broad explanation to primary sources to action so IA and content templates stay aligned—and so deeper pages intensify accuracy rather than intensify unlawful overclaims.

## Scope

- Canonical drilldown flow from the master plan.
- Entry points from landing teasers and hubs.
- Exit points to sources and CTAs.
- Pattern variants for holdings vs. pathways vs. case studies.
- Hard-boundary insertion points.

## Out of scope

- Component-level accordion behavior.
- Final card/teaser UI (cards avoided in hero per design rules when design phase arrives; this file is IA flow only).
- Infinite-scroll topic feeds.

## Dependencies

- `MASTER_BUILD_PLAN.md` §10.3.
- `PROVISIONAL_SITE_MAP.md`.
- `docs/03-content/DRILLDOWN_PAGE_TEMPLATE.md`.
- `RELATED_CONTENT_MODEL.md`.
- Research citation standard.

## Decisions already made

### Canonical flow

```text
Broad explanation
      ↓
Why this matters
      ↓
Key facts
      ↓
Read more
      ↓
Detailed page
      ↓
Primary sources
      ↓
Action step
```

### Variant — holdings (*Citizens United* cluster)

Broad hub → changed/not-changed pairing → child deep pages → opinion/dissent sources → optional action (Join/Learn next).

### Variant — pathways (Arkansas options/process)

Broad options hub → pathway child → **legal-limits cross-check** → process details (verification-dependent) → action (legislator/pledge) with qualifications intact.

### Variant — case studies

State teaser → state page → lessons-for-Arkansas → legal-limits reminder → Arkansas options.

### Hard-boundary insertion

Whenever drilldown increases perceived “what we can do,” the pattern requires a limits beat before action: **Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone.**

### Legal accuracy risks

Skipping sources; action step before limits on pathway flows; case-study drilldowns that climax on nullification language.

### Privacy implications

Action step may collect data; pattern should not bypass privacy/consent entry planning.

### Accessibility implications

Flow must work as ordinary linked pages with clear headings, not only as motion-driven storytelling.

### Future compatibility implications

New educational topics should adopt the same flow rather than invent one-off architectures.

### Public trust implications

Ending on sources before or beside action increases credibility.

## Open questions

- Whether “Read more” is in-page continuation or always a route change for launch.
- How many levels deep before forcing a hub return CTA.
- Breadcrumb strategy (see URL/related models).

## Required outputs

- Canonical flow and variants.
- Hard-boundary insertion rule.
- Mapping to content template modules.

## Acceptance criteria

- Master-plan flow represented.
- Pathway variant includes legal-limits cross-check.
- Gate CLOSED; provisional IA context; no implementation authorization.

## Documentation-gate impact

Drilldown pattern supports coherent route and content architecture for gate readiness. Does not open the gate. Gate remains CLOSED.

## Related documents

- `docs/03-content/DRILLDOWN_PAGE_TEMPLATE.md`
- `docs/04-information-architecture/PROVISIONAL_SITE_MAP.md`
- `docs/04-information-architecture/RELATED_CONTENT_MODEL.md`
- `docs/01-vision/MOVEMENT_NARRATIVE.md`

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
