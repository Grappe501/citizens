# Responsive Design Requirements

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 responsive design planning paired with mobile-first UX requirements. No layout code authorized. Research not claimed complete. Gate closed.

## Purpose

Specify how layout, navigation, typography, tables, maps, and forms adapt across viewports so educational content and intake remain usable on phones first, then tablets and desktops—without horizontal scrolling or trust-pattern collapse.

## Scope

- Breakpoint strategy and layout behaviors by band
- Navigation and persistent action transformations
- Educational components (tables, timelines, citations) responsiveness
- Form and admin table responsiveness
- Print and reduced-motion considerations at planning level

## Out of scope

- Implementing CSS grid systems in the application
- Native apps
- Deferred CRM field tools’ offline map packs (not launch-authorized)
- Pixel-perfect comps for every route (content pages still being planned)

## Dependencies

- `DESIGN_TOKEN_PLAN.md`, `VISUAL_DIRECTION.md`, `COMPONENT_INVENTORY.md`
- `../05-user-experience/MOBILE_FIRST_REQUIREMENTS.md`
- `../12-accessibility/` (planned)

## Decisions already made

- Mobile-first CSS planning: base styles for narrow screens, then enhance.
- No horizontal scrolling for primary content at standard phone widths.
- Comparison tables must provide a stacked or scroll-with-shadow strategy that keeps first column context available; complex tables need a mobile alternative summary when unreadable.
- County map is optional; county list is mandatory at all breakpoints.
- Hero remains one composition; desktop must not “dashboard-ify” the first viewport with extra hero cards.
- Admin can use denser tables at large breakpoints while public pages keep calmer measure.
- Consent controls remain fully visible and not collapsed into unlabeled icons at any breakpoint.
- Public address fields never gain a “show on map” responsive behavior.

## Open questions

- Numeric breakpoint values after device testing plan.
- Whether sticky desktop section nav appears on long legal explainers.
- Max content width for long-form reading comfort.

## Required outputs

### Breakpoint bands (planning)

| Band | Intent |
|---|---|
| Base (phone) | Single column; thumb CTAs; stacked citations |
| Medium | Optional two-column for some educational splits; nav may expand |
| Large | Full primary nav; wider process diagrams; admin tables comfortable |
| Extra large | Limit measure; prevent ultra-wide line lengths on articles |

### Layout rules

```text
Phone: brand + headline + support + CTA + visual stack
Desktop: same composition budget in the first viewport; do not add hero widgets just because space exists
```

### Component behaviors

| Component | Narrow | Wide |
|---|---|---|
| Header | Hamburger / disclosure | Inline primary nav |
| Persistent action | Bar or sticky CTA | May integrate into header without disappearing |
| Source cards | Stack | May sit in sidebar only if reading order remains sane |
| Timeline | Vertical | Vertical preferred for clarity |
| Process diagram | Simplified steps / expandable | Fuller diagram with text equivalent |
| Forms | Multi-step short | May show more fields per step carefully—not one giant wall |
| County map+list | List first | List + map side-by-side optional |
| Admin tables | Card rows or horizontal scroll inside table region with cue | Full table |

### Images and media

- Responsive images planned; heroes crop carefully so brand/CTA remain unobscured.
- No text locked only inside images for legal-limits statements.

### Reduced motion / zoom

- Layouts tolerate 200% zoom without loss of essential controls (AA-related planning).
- Motion tokens collapse under reduced-motion preference.

## Acceptance criteria

- Breakpoint strategy, hero budget preservation, table/map/form behaviors, and consent visibility across widths are specified.
- Deferred CRM excluded.
- Gate closed; implementation not authorized.

## Documentation-gate impact

Supports design-system, UX, and accessibility audits. Token numeric values and content still incomplete elsewhere. Gate remains CLOSED.

## Related documents

- `../05-user-experience/MOBILE_FIRST_REQUIREMENTS.md`
- `DESIGN_TOKEN_PLAN.md`
- `COMPONENT_INVENTORY.md`
- `VISUAL_DIRECTION.md`
- `../09-admin/LAUNCH_ADMIN_SCOPE.md`

### Planning notes — legal accuracy risks

Wide-screen space must not bury legal-limits under decorative sidebars of slogans.

### Planning notes — privacy

Responsive maps stay aggregate-only.

### Planning notes — accessibility

Reflow, zoom, and focus order across breakpoints are required planning concerns.

### Planning notes — future compatibility

Avoid responsive patterns that assume turf layers will appear later on public pages.

### Planning notes — public trust

Consistent citation visibility at all widths signals seriousness.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
