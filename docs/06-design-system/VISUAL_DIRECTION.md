# Visual Direction

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 design-system planning. Establishes visual intent only—no component library code, no production CSS, no asset pipeline. Does not claim research or brand-legal clearance complete beyond charter commitments already recorded.

## Purpose

Direct the eventual public visual system toward citizen power, Arkansas identity, serious constitutional education, grassroots independence, transparency, and urgency without panic—while avoiding generic AI-default aesthetics and partisan campaign chrome that would undermine cross-audience trust.

## Scope

- Brand atmosphere and first-viewport composition principles for public pages
- Typography and color direction at the intent level (tokens detailed separately)
- Imagery guidance: real Arkansas civic context versus abstract decoration
- Motion intent (presence and hierarchy, not noise)
- Explicit anti-patterns (including common AI-design clichés)
- Relationship between public educational calm and action urgency

## Out of scope

- Implementing fonts, CSS variables, or design-tool production libraries as application code
- Admin dense-data visual polish beyond noting that admin ≠ public marketing layout
- Deferred volunteer platform mobile canvassing UI skins (not launch-authorized)
- Partisan party-brand appropriation

## Dependencies

- `DESIGN_TOKEN_PLAN.md`, `TRUST_PATTERN_LIBRARY.md`, `COMPONENT_INVENTORY.md`
- `../05-user-experience/MOBILE_FIRST_REQUIREMENTS.md`, `CONVERSION_WITHOUT_MANIPULATION.md`
- `../00-governance/PROJECT_CHARTER.md`
- `../03-content/` landing blueprint and plain-language standard (planned)

## Decisions already made

- Public first viewport should read as one composition: brand/product name as a hero-level signal, one headline, one short supporting sentence, one CTA group, and one dominant visual plane—without stuffing stats, schedules, and promo chips into the hero.
- Full-bleed or edge-to-edge hero visual treatment is the default for promotional/landing surfaces; avoid floating multi-card hero collages unless a later ADR says otherwise.
- Cards are not the default container for static marketing content; cards are reserved for interaction containers when needed.
- Visual direction must support trust patterns: citations, legal clarifications, funding and canvasser commitments visible without sticker-spam overlays on hero media.
- Avoid defaulting to purple-on-white / purple-to-indigo gradients, warm-cream + terracotta “AI brochure” looks, or dense broadsheet hairline newspaper pastiche as the primary identity.
- Do not rely on flat single-color backgrounds alone; use restrained atmosphere (texture, soft gradient, photography) without glow-heavy dark-mode gimmicks as the brand default.
- Patriotism without partisan branding: civic color cues welcome; party logos and candidate packaging are out.
- Deferred CRM UIs must not drive public brand decisions at launch.

## Open questions

- Final type family pairing after license and performance review (expressive but readable; avoid Inter/Roboto/Arial-as-brand-default stacks).
- Photography commission vs carefully licensed Arkansas civic imagery.
- Exact primary brand color after contrast checks against WCAG 2.2 AA.
- Wordmark versus lettermark treatment for “Citizens” / full initiative name.

## Required outputs

### Atmosphere keywords

Citizen agency; constitutional seriousness; Arkansas place; daylight clarity; grassroots independence; calm urgency; verifiable claims.

### First-viewport rules (landing)

| Element | Rule |
|---|---|
| Brand | Hero-level, not a tiny nav-only mark |
| Headline | One; must not overpower brand or contradict legal limits |
| Support | One short sentence |
| CTA | One primary group (primary + optional secondary) |
| Visual | One dominant edge-to-edge plane |
| Excluded from hero | Stat strips, event lists, address blocks, floating badges on media, multi-card grids |

### Educational pages

- Quieter than landing; prioritize reading rhythm, citation affordances, and legal clarification boxes.
- Drill-down pattern remains visually clear: broad → deeper → sources → action.

### Imagery

- Prefer real places, people-in-context (with model/privacy care), capitol/civic architecture, rural and urban Arkansas—not abstract purple mesh gradients as the “main idea.”
- Maps are tools, not decorative wallpaper; always plan text alternatives.

### Motion

- Plan 2–3 intentional motions sitewide (e.g., restrained hero reveal, expandable section open, confirmation settle)—not continuous parallax noise.
- Honor reduced-motion preferences.

### Anti-patterns

- Dark-pattern urgency red flashes; emoji-heavy civic copy; glow stacks; rounded-full pill clusters as navigation; fake handwritten sticky notes claiming “lawyer verified” without process.

## Acceptance criteria

- Atmosphere, hero rules, anti-patterns, and trust alignment are documented.
- Implementation not authorized; no claim that visual research/branding is finished.
- Accessibility contrast remains a gating concern via token plan.
- Gate banners present.

## Documentation-gate impact

Feeds design-system completeness and later component-map audits. Tokens and component inventory must also exist. Gate remains CLOSED.

## Related documents

- `DESIGN_TOKEN_PLAN.md`
- `COMPONENT_INVENTORY.md`
- `TRUST_PATTERN_LIBRARY.md`
- `RESPONSIVE_DESIGN_REQUIREMENTS.md`
- `../05-user-experience/CONVERSION_WITHOUT_MANIPULATION.md`
- `../00-governance/PROJECT_CHARTER.md`

### Planning notes — legal accuracy risks

Visual drama must not imply the site can overturn SCOTUS by state act; “victory stamp” imagery over legal-limits pages is inappropriate.

### Planning notes — privacy

Do not use identifiable supporter photos publicly without rights and consent processes defined later.

### Planning notes — accessibility

Contrast, focus visibility, and motion safety are part of visual direction, not afterthoughts.

### Planning notes — future compatibility

Public brand should remain usable inside a future volunteer tool without forcing neon “campaign OS” chrome onto educational pages.

### Planning notes — public trust

Restrained, source-forward visuals signal seriousness to skeptics and reporters.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
