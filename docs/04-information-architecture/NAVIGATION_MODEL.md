```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Navigation Model

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This model plans primary, persistent, utility, and footer navigation against the provisional site map. It does not authorize implementation of nav components.

## Purpose

Define how visitors find education, options, action, research, and trust surfaces—including reliable paths to legal-limits teaching—without burying critical qualifications or overloading the first viewport with secondary modules.

## Scope

- Primary navigation labels and destination families.
- Persistent action control (“Join the Network”).
- Footer and utility navigation.
- Mobile navigation planning constraints.
- Rules for exposing `/arkansas-options/legal-limits` and policy pages.

## Out of scope

- Visual nav design, animation, or component code.
- Final label wordsmithing after Steve brand review.
- Admin navigation.
- Search UI implementation (see search plan).

## Dependencies

- `PROVISIONAL_SITE_MAP.md` (PROVISIONAL until Phase 3).
- `MASTER_BUILD_PLAN.md` §10.2.
- `CTA_LIBRARY_PLAN.md`, `LANDING_PAGE_BLUEPRINT.md`.
- `MESSAGE_GUARDRAILS.md`.
- `URL_STANDARD.md`.

## Decisions already made

### Primary navigation (planning labels)

```text
What Happened        → /citizens-united
Why It Matters       → landing anchor and/or options/context entry (finalize in Phase 3; must not skip limits education)
Arkansas Options     → /arkansas-options
Take Action          → /take-action
Research             → /research
About                → /about
```

### Persistent action

```text
Join the Network     → CTA-06 family (/take-action or network entry)
```

### Footer (planning)

- Legal limits (link to `/arkansas-options/legal-limits`)
- Privacy, Terms, Accessibility
- Contact
- Source library
- No-paid-canvassers / funding principles (About children)

### Utility

- Skip-to-content (accessibility requirement in later UX)
- County finder entry (`/counties`) may appear as utility or within Take Action/County coverage modules

### Discovery rule for hard boundary

Primary “Arkansas Options” destinations must make `/legal-limits` reachable within one click from the options hub (hub feature link or child list), not only via footer.

### Legal accuracy risks

Nav labels like “Overturn the Ruling” ; hiding legal-limits; persistent join CTA that uses forbidden phrasing.

### Privacy implications

Footer must keep Privacy discoverable from every page template later.

### Accessibility implications

Nav must be keyboard operable in later implementation; labels unique; mobile menu focus management planned in UX docs.

### Future compatibility implications

Primary six labels should remain stable while child routes grow.

### Public trust implications

About and policy links in footer signal seriousness; legal-limits in footer reinforces candor.

## Open questions

- Final mapping for “Why It Matters” (dedicated route vs. landing section vs. options overview)—Phase 3 decision while map is provisional.
- Whether Research is primary-nav worthy at launch if library content is thin (may remain primary with honest empty-state planning).
- Mega-menu vs. simple dropdown for Arkansas Options children.

## Required outputs

- Primary, persistent, footer, utility model.
- Legal-limits discoverability rule.
- Alignment note to provisional tree.

## Acceptance criteria

- Matches master-plan primary nav intent.
- Legal-limits discoverability stated.
- PROVISIONAL map dependency acknowledged; gate CLOSED; no implementation authorization.

## Documentation-gate impact

Navigation model supports route-map usability for gate readiness. Does not open the gate. Gate remains CLOSED.

## Related documents

- `docs/04-information-architecture/PROVISIONAL_SITE_MAP.md`
- `docs/04-information-architecture/URL_STANDARD.md`
- `docs/03-content/CTA_LIBRARY_PLAN.md`
- `docs/05-user-experience/README.md`

---

### Mobile planning constraints

- Single persistent Join action visible without opening the full menu when feasible.
- Primary items remain the same set; do not invent a second information architecture for small screens.
- Legal-limits must remain reachable without horizontal scroll traps in later design.

### Arkansas Options child exposure (planning)

Options hub should list: overview, legislative path, federal amendment path, state constitutional options, initiative, referendum, Article V, **legal-limits**—with legal-limits visually equal in information priority to other pathway children (not a hidden footnote).

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
