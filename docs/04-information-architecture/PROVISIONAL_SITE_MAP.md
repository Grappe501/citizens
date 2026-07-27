```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Provisional Site Map

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

**This site map is PROVISIONAL until Phase 3.** Route names, nesting, and inclusion remain subject to documentation revision before any application router work. This file does not authorize implementation.

## Purpose

Record the full proposed public route tree from the master build plan as a provisional information-architecture baseline so content, research, and navigation planning share one map—without treating the tree as final or as permission to code routes.

## Scope

- Full provisional public route tree (launch-oriented education and intake surfaces).
- Notes on required legal-limits route.
- Explicit PROVISIONAL status until Phase 3.
- Relationship to deferred volunteer-platform surfaces (not added as public routes).
- Cross-links to navigation, URL, and related-content models.

## Out of scope

- Implementing routers, sitemaps.xml generators, or pages.
- Final SEO title strings.
- Admin application routes (planned in later admin docs; not authorized now).
- Declaring Phase 3 complete.

## Dependencies

- `MASTER_BUILD_PLAN.md` §8.2.
- `NAVIGATION_MODEL.md`, `URL_STANDARD.md`, `DRILLDOWN_PATTERN.md`, `RELATED_CONTENT_MODEL.md`.
- Content matrix spec and research checklist route dependencies.
- `docs/00-governance/DOCUMENTATION_GATE.md`.

## Decisions already made

- The tree below mirrors the master plan’s full proposed public route tree.
- **PROVISIONAL until Phase 3** — do not treat as frozen IA; do not implement yet.
- `/arkansas-options/legal-limits` must exist in the tree to teach that state legislation or a state constitutional amendment alone cannot overturn a U.S. Supreme Court decision.
- Deferred volunteer-management platform surfaces remain undocumented as public routes until authorized.
- County pages use a slug template `/counties/[county-slug]`.
- Privacy, terms, and accessibility are first-class public routes.

### Legal accuracy risks

Removing or renaming away `legal-limits` without replacement teaching; adding “overturn” campaign routes that violate guardrails.

### Privacy implications

Take-action routes imply forms; privacy route must remain linked from those flows in later UX.

### Accessibility implications

Accessibility route is required; route depth should not bury it.

### Future compatibility implications

Provisional paths should use stable human-readable slugs per URL standard so Phase 3 finalization prefers refinement over wholesale renaming.

### Public trust implications

Publishing a provisional map as “final live site structure” would mislead; this document keeps PROVISIONAL labeling mandatory until Phase 3.

## Open questions

- Whether FAQ content also appears outside `/citizens-united/frequently-asked-questions`.
- Final county slug source list (official county names normalization).
- Whether `/research/data` launches with datasets or as a curated index only.

## Required outputs

- Full provisional tree (below).
- PROVISIONAL-until-Phase-3 statement.
- Legal-limits requirement note.
- Related IA document links.

## Acceptance criteria

- Tree matches master plan public route inventory.
- Document states PROVISIONAL until Phase 3.
- Legal-limits route present with hard-boundary teaching note.
- Gate CLOSED; no implementation authorization; research/content not complete.

## Documentation-gate impact

A complete route map is a required gate artifact. This provisional map advances Phase 0 IA documentation but remains explicitly non-final until Phase 3 and does **not** open the documentation gate. Gate remains CLOSED; application implementation is NOT AUTHORIZED.

## Related documents

- `MASTER_BUILD_PLAN.md` §8.2
- `docs/04-information-architecture/NAVIGATION_MODEL.md`
- `docs/04-information-architecture/URL_STANDARD.md`
- `docs/04-information-architecture/DRILLDOWN_PATTERN.md`
- `docs/03-content/MASTER_CONTENT_MATRIX_SPEC.md`
- `docs/16-future-expansion/README.md`

---

## Provisional status banner (repeat)

```text
SITE MAP STATUS: PROVISIONAL UNTIL PHASE 3
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

## Full provisional public route tree

```text
/
├── /citizens-united
│   ├── /why-the-case-happened
│   ├── /what-the-court-decided
│   ├── /what-the-ruling-allows
│   ├── /what-the-ruling-did-not-do
│   ├── /what-happened-afterward
│   ├── /majority-opinion
│   ├── /dissent
│   └── /frequently-asked-questions
│
├── /arkansas-options
│   ├── /overview
│   ├── /legislative-path
│   ├── /federal-amendment-path
│   ├── /state-constitutional-options
│   ├── /initiative
│   ├── /referendum
│   ├── /article-v
│   └── /legal-limits
│
├── /states
│   ├── /hawaii
│   ├── /montana
│   └── /lessons-for-arkansas
│
├── /arkansas-process
│   ├── /initiative-overview
│   ├── /constitutional-amendment
│   ├── /statutory-initiative
│   ├── /referendum
│   ├── /signature-rules
│   ├── /timeline
│   ├── /county-distribution
│   ├── /petition-review
│   ├── /ballot-certification
│   └── /recent-law-changes
│
├── /take-action
│   ├── /pledge
│   ├── /contact-legislators
│   ├── /volunteer
│   ├── /lead
│   ├── /host-a-town-hall
│   └── /county-network
│
├── /counties
│   └── /[county-slug]
│
├── /research
│   ├── /source-library
│   ├── /legal-documents
│   ├── /legislation
│   ├── /court-decisions
│   └── /data
│
├── /about
│   ├── /our-commitment
│   ├── /arkansas-citizens-initiative
│   ├── /no-paid-canvassers
│   ├── /funding-principles
│   └── /contact
│
├── /privacy
├── /terms
└── /accessibility
```

### Legal-limits requirement

The provisional route `/arkansas-options/legal-limits` must explicitly teach that **Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone.** Navigation and related-content models must keep this route discoverable from options and FAQ paths.

### Deferred surfaces (not in public tree)

Volunteer shift scheduling, turf tools, phone/P2P banking, full CRM, and similar deferred capabilities are **not** listed as public routes here. Silence is not permission to add them during Phase 0.

### Phase 3 finalization note

Phase 3 may confirm, prune, or adjust this provisional tree after content and research planning mature. Until Phase 3 explicitly replaces this document’s provisional status, treat all paths as planning baselines only.

---

```text
SITE MAP STATUS: PROVISIONAL UNTIL PHASE 3
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
