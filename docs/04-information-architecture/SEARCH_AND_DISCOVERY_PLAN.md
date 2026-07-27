```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Search and Discovery Plan

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This plan describes how visitors will discover content through navigation, indexes, and possible later search. It does not authorize implementing search products or application code.

## Purpose

Ensure educational and action surfaces remain discoverable—especially legal-limits, FAQ, research library, and county pages—through structured IA first, with optional site search treated as an enhancement that cannot become the only path to critical qualifications.

## Scope

- Discovery layers: primary nav, hubs, landing sections, related links, glossaries/FAQ, research indexes, county index.
- Planning rules for future on-site search (if authorized after gate opening).
- SEO/share metadata planning hooks (content fields).
- Empty-state and thin-content honesty for research library at early publish readiness.
- Hard-boundary discoverability requirements.

## Out of scope

- Procuring a search vendor now.
- Building Algolia/Elastic/client search indexes.
- Advertising keyword campaigns.
- Declaring SEO rankings or research completeness.

## Dependencies

- `PROVISIONAL_SITE_MAP.md` (PROVISIONAL until Phase 3).
- `NAVIGATION_MODEL.md`, `RELATED_CONTENT_MODEL.md`, `URL_STANDARD.md`.
- Content FAQ/glossary plan and research library routes.
- Future technical architecture and privacy docs (search privacy).

## Decisions already made

- **IA-first discovery:** Critical teaching must be reachable by browsing alone. Site search is optional and later.
- Legal-limits must be discoverable via options hub, FAQ, footer, related links, and landing “What did not change”—not solely via search keywords.
- Research cluster provides index-style discovery for sources when ledgers support public pages.
- Counties discovered via `/counties` index and landing county coverage section.
- Search, if later built, must not autocomplete or promote forbidden nullification queries as featured answers that contradict guardrails; suggested results should prefer legal-limits and accurate pathway pages.
- Metadata planning: each matrix row will eventually carry title/description fields consistent with plain-language and guardrails (no false overturn titles).

### Legal accuracy risks

Search snippets that assert Arkansas overturns *Citizens United*; autosuggest amplifying myths; SEO titles optimizing for unlawful phrases.

### Privacy implications

Search query logs (if any later) need privacy review; prefer minimizing stored queries.

### Accessibility implications

Discovery must work without search; search UI (later) needs accessible name, focus, and result structure.

### Future compatibility implications

Index pages (`/research/*`, `/counties`) should remain useful even if full-text search arrives.

### Public trust implications

Honest empty states in research library beat fake “complete archive” claims while research is incomplete.

## Open questions

- Whether launch includes any client search or only indexes/nav.
- Faceting needs for research library (by jurisdiction, type, date).
- How county discovery interacts with leadership gap messaging without exposing private volunteer data publicly.

## Required outputs

- Discovery-layer inventory.
- Hard-boundary multi-path discoverability rule.
- Future search constraints tied to guardrails.
- SEO/metadata honesty rules.

## Acceptance criteria

- Browse-only path exists for legal-limits and major clusters.
- Search described as optional/later, not required for Phase 0.
- Forbidden SEO/search answer patterns stated.
- Gate CLOSED; provisional IA; no implementation authorization; research/content not complete.

## Documentation-gate impact

Discovery planning supports usable route architecture for audits. Does not open the documentation gate. Gate remains CLOSED; application implementation is NOT AUTHORIZED.

## Related documents

- `docs/04-information-architecture/PROVISIONAL_SITE_MAP.md`
- `docs/04-information-architecture/NAVIGATION_MODEL.md`
- `docs/04-information-architecture/RELATED_CONTENT_MODEL.md`
- `docs/03-content/FAQ_AND_GLOSSARY_PLAN.md`
- `docs/01-vision/MESSAGE_GUARDRAILS.md`
- `docs/11-security-privacy/README.md`

---

## Discovery layers (planning)

| Layer | Surfaces | Role |
|---|---|---|
| L1 Primary nav | Six primary items + Join | Top tasks |
| L2 Hubs | Cluster overview pages | Child lists including legal-limits |
| L3 Landing sequence | 25 sections | Narrative discovery |
| L4 Related content | End/mid page links | Qualifies/deepens/acts |
| L5 FAQ/Glossary | FAQ route + landing subset | Misconception handling |
| L6 Indexes | `/research/*`, `/counties` | Catalog discovery |
| L7 Footer/utility | Policy + legal-limits | Always-on trust paths |
| L8 Optional search | Future only | Enhancement, not sole path |

## Hard-boundary discoverability checklist (planning)

Visitors must be able to reach teaching that **Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone** through at least: options hub child list, legal-limits URL, FAQ-04, landing section 5, and footer—without using search.

## Future search constraints (if authorized later)

1. Do not feature answers that claim state statute or state amendment alone overturns the Court.
2. Prefer linking to `/arkansas-options/legal-limits` for overturn/nullify-type queries.
3. Separate holdings results from advocacy materials in result labeling when feasible.
4. Privacy-review query handling before enabling logging analytics.

## Metadata honesty rules

- Titles/descriptions must match page scope and guardrails.
- Do not use clickbait that implies nullification power.
- Mark provisional or incomplete research indexes honestly in page summaries when content is thin.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
