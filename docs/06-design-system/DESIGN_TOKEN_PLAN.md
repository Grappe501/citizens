# Design Token Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 plan for design tokens. This is a planning dictionary of token roles and constraints—not a committed CSS file, Tailwind config, or package. Final hex values and font files remain subject to contrast testing and licensing. Research/brand finalization is not claimed complete.

## Purpose

Define the token architecture (color roles, type, space, motion, elevation, focus, breakpoints) so later implementation stays coherent, accessible (WCAG 2.2 AA), and aligned with visual direction—without authorizing code now.

## Scope

- Token layers: primitive vs semantic vs component-specific
- Required semantic roles for public UI and admin density notes
- Contrast, focus, and reduced-motion token requirements
- Breakpoint and container width planning
- Naming conventions for future implementation

## Out of scope

- Shipping `tokens.json` into an application build
- Creating a Storybook token explorer in app code
- Deferred CRM-specific tokens for turf maps (not launch-authorized)
- Dark-mode-first token set as brand default (optional later theme is not launch-required)

## Dependencies

- `VISUAL_DIRECTION.md`, `COMPONENT_INVENTORY.md`, `RESPONSIVE_DESIGN_REQUIREMENTS.md`
- `../12-accessibility/` standard (planned)
- `../05-user-experience/MOBILE_FIRST_REQUIREMENTS.md`

## Decisions already made

- Tokens will be documented as roles before hardcoded values are treated as final.
- Semantic tokens (e.g., `color.text.primary`, `color.action.primary`) are preferred over scattering raw primitives in components.
- Focus-visible tokens are mandatory planning artifacts, not optional polish.
- Error, success, and warning colors must not be the only means of conveying status (pair with text/icon).
- Legal clarification and citation surfaces get distinct but quiet semantic surfaces (not alarming error red by default).
- Consent controls use the same focus and target sizing tokens as primary forms.
- Public and admin may share primitives; admin may add density spacing tokens without changing public hero atmosphere.
- No public “address highlight” token that encourages displaying street addresses.

## Open questions

- Exact primitive palette after brand exploration and AA contrast checks on large/small text.
- Type ramp scale values and font license choice.
- Whether a limited high-contrast theme is launch-required or post-launch.
- Shadow elevation: prefer borders/surfaces over multi-layer shadows per visual direction.

## Required outputs

### Token layers

```text
Primitive (raw palette, raw font sizes)
      ↓
Semantic (text, surface, action, border, focus, status, citation)
      ↓
Component (button sizes, input heights) — keep minimal
```

### Color semantic roles (required set)

| Role | Purpose |
|---|---|
| `color.surface.canvas` | Page background atmosphere base |
| `color.surface.raised` | Interactive containers when needed |
| `color.text.primary` / `secondary` / `muted` | Reading hierarchy |
| `color.action.primary` / `primary-hover` / `on-primary` | Primary CTA |
| `color.action.secondary` | Secondary CTA |
| `color.border.subtle` / `strong` | Separation without card addiction |
| `color.focus.ring` | Visible keyboard focus |
| `color.status.error` / `success` / `warning` | Forms and system status |
| `color.citation.surface` / `accent` | Source cards and markers |
| `color.legal.surface` / `accent` | Legal clarification boxes |
| `color.map.aggregate` | Non-identifying county status hues |

### Typography roles

| Role | Intent |
|---|---|
| `font.family.display` | Expressive brand/headlines (not Inter/Roboto/Arial as identity) |
| `font.family.text` | Long-form reading |
| `font.family.mono` | Citations, IDs in admin |
| `font.size.*` ramp | From small UI to hero; mobile-first |
| `font.line-height.readable` | Educational body comfort |
| `font.weight.*` | Limited set for clarity |

### Space, size, radius

- Space scale for mobile-first stacking.
- Control heights aligning to ~44px touch guidance for primary actions.
- Radius: restrained; avoid pill-everything.
- Container widths for readable measure on educational pages.

### Motion tokens

| Token | Planning rule |
|---|---|
| `motion.duration.short/medium` | Small set only |
| `motion.easing.standard` | Predictable |
| `motion.preference.reduced` | Collapse to fade/none |

### Breakpoint tokens (planning names)

`bp.sm`, `bp.md`, `bp.lg`, `bp.xl` — numeric values locked with responsive requirements doc after testing devices common to Arkansas audiences.

### Naming convention (future code)

- Prefer `citizens-` prefix or CSS variables `--color-text-primary` mapped from semantic names.
- Never commit secrets into token files; tokens are not credentials.

## Acceptance criteria

- Layering model and required semantic roles are listed.
- AA contrast and focus tokens are mandatory planning items.
- No implementation artifacts authorized; values remain provisional where noted.
- Gate closed banners present.

## Documentation-gate impact

Supports design-system and accessibility planning audits. A complete component map still required. Gate remains CLOSED.

## Related documents

- `VISUAL_DIRECTION.md`
- `COMPONENT_INVENTORY.md`
- `COMPONENT_STATE_MATRIX.md`
- `RESPONSIVE_DESIGN_REQUIREMENTS.md`
- `TRUST_PATTERN_LIBRARY.md`

### Planning notes — legal accuracy risks

Do not encode “official government seal” colors in a way that impersonates the State of Arkansas or federal agencies.

### Planning notes — privacy

Tokens must not include patterns intended for public PII highlighting.

### Planning notes — accessibility

Contrast ratios for text/action/focus are acceptance-critical at implementation time; plan assumes AA.

### Planning notes — future compatibility

Keep semantic names stable so a future volunteer platform can theme without renaming public roles.

### Planning notes — public trust

Quiet citation/legal surfaces matter more than loud marketing gradients.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
