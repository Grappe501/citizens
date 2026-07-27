# Map and Data Alternatives

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 rules for maps, charts, and data visualizations that may appear in education or county-coverage contexts. Ensures WCAG 2.2 AA-aligned alternatives and privacy-safe aggregates.

## Purpose

Prevent maps and charts from becoming inaccessible or privacy-leaky centerpieces: every non-text data presentation needs a text equivalent, keyboard-operable controls if interactive, and suppression rules when aggregates could identify people.

## Scope

- County coverage visualizations (public conditional aggregates and admin views)
- Educational charts about campaign-finance or historical context (when sourced)
- Interactive vs static presentation requirements
- Downloadable or adjacent data tables as equivalents
- Color, contrast, and pattern encoding

## Out of scope

- Building GIS platforms or canvass turf maps (deferred field organizing)
- Selecting a charting library as final stack choice
- Publishing identifiable pin-maps of supporters
- Claiming statistical conclusions beyond sourced content rules

## Dependencies

- `ACCESSIBILITY_STANDARD.md`, `CONTENT_ACCESSIBILITY_RULES.md`
- `docs/11-security-privacy/PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `docs/07-data/` county rules as authored
- `docs/13-testing/ACCESSIBILITY_TESTS.md`
- Legal/content citation discipline

## Decisions already made

1. Text alternatives for maps/charts are required.
2. Public visuals must obey public/private boundary and suppression.
3. Color alone must not be the only encoding of meaning.
4. Admin may see richer identifiable coverage; public may not.
5. Deferred turf/canvass maps are not launch artifacts.
6. Gate CLOSED; visualizations are not authorized for implementation yet.

## Open questions

1. Whether any public county map ships in the first release or only admin coverage views.
2. Minimum-n suppression threshold for public county counts.
3. Whether tables ship adjacent on-page, as expandable regions, or as downloadable CSV for public aggregates only.
4. How animated transitions on charts will respect reduced-motion preferences.

## Required outputs

### Alternative requirement

For every map/chart:

1. Provide a textual summary of the insight the graphic is meant to communicate.
2. Provide a structured data table (or equivalent list) containing the same public-safe values.
3. If interactive, ensure keyboard operation and accessible names for controls.
4. If the graphic fails to load, alternatives remain available.

### Privacy overlay

| View | Allowed | Forbidden |
|---|---|---|
| Public aggregate map/chart | Suppressed counts, statewide totals | Named supporters, exact addresses, tiny-n re-identification |
| Admin coverage | Record-linked county views under auth | Exposure on public routes |
| Educational historical chart | Sourced aggregates with citations | Unsourced causal claims presented as fact |

### Encoding rules

1. Use patterns/labels in addition to color.
2. Meet contrast for graphical objects against backgrounds where required by AA for non-text contrast as applicable.
3. Honor reduced motion.
4. Title and describe each graphic.

## Acceptance criteria

- Alternatives are mandatory for each graphic type contemplated
- Privacy suppression is mandatory for public aggregates
- Deferred turf maps explicitly excluded
- Tests include map/chart alternative checks
- No charting vendor locked here

## Documentation-gate impact

Required accessibility and data-visualization planning input for gate audits. Does not authorize implementing map widgets.

## Related documents

- `ACCESSIBILITY_STANDARD.md`
- `docs/11-security-privacy/PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `ACCESSIBILITY_ACCEPTANCE_CHECKLIST.md`
- `docs/13-testing/ACCESSIBILITY_TESTS.md`
- `docs/16-future-expansion/FIELD_ORGANIZING_ROADMAP.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
