# Mobile-First Requirements

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 UX planning. Defines mobile-first requirements for later design and implementation. Does not authorize CSS frameworks, component libraries, or application code. Does not claim research or content completeness.

## Purpose

Establish the phone as the primary design target so Arkansas residents can learn, verify sources, and complete consentful intake forms on small screens without horizontal scrolling, trapped zoom, or manipulative conversion patterns.

## Scope

- Viewport priorities, touch targets, thumb reach, and persistent action patterns
- Progressive disclosure for long educational content and legal citations
- Form step length, progress indication, and practical draft/resume expectations
- Performance and low-bandwidth resilience expectations at the planning level
- Alignment with WCAG 2.2 AA for mobile interaction

## Out of scope

- Implementation of layouts, CSS, or native apps
- Deferred volunteer CRM mobile canvassing or turf tools (not launch-authorized)
- Final performance budgets pending stack ADR
- SMS product features beyond consent capture planning

## Dependencies

- `USER_JOURNEYS.md`, `FORM_EXPERIENCE.md`, `ERROR_AND_CONFIRMATION_EXPERIENCE.md`
- `../06-design-system/RESPONSIVE_DESIGN_REQUIREMENTS.md`, `DESIGN_TOKEN_PLAN.md`
- `../12-accessibility/` accessibility standard (planned)
- `../00-governance/PROJECT_CHARTER.md` accessibility commitment

## Decisions already made

- Primary design target is a phone; desktop is a progressive enhancement, not the default composition.
- Thumb-friendly controls and a persistent Join / Take Action affordance are required planning commitments for public pages.
- Forms use short steps rather than one overwhelming screen of fields.
- No horizontal scrolling for primary content at standard phone widths.
- Legal citations must remain readable on narrow viewports (wrap, expand, or stacked source cards—not tiny multi-column footnotes only).
- Consent controls are never preselected and must be large enough to operate accurately with a thumb.
- Private addresses never appear in public mobile county views.

## Open questions

- Exact breakpoint token values (to be locked in design-token plan / ADR).
- Whether form draft state uses client-only storage, authenticated draft (not planned for launch public users), or no persistence beyond the session.
- Persistent action bar contents on educational deep pages versus Take Action pages.
- Map interaction model on phones (static image + list versus interactive map) pending accessibility and performance review.

## Required outputs

### Interaction baselines

| Requirement | Planning rule |
|---|---|
| Touch targets | Plan for minimum ~44×44 CSS px interactive hit areas for primary controls |
| Thumb reach | Primary CTAs and form continues sit in reachable lower/mid screen regions; avoid only-top critical actions on long pages |
| Zoom | Do not disable user zoom; layouts must tolerate text enlargement without clipping essential controls |
| Focus | Visible focus rings remain clear on touch and keyboard; never rely on hover alone |
| Gestures | Essential actions must not require swipe-only or drag-only discovery |

### Content and citation behavior

- Long pages use expandable “Go deeper” / “Read the law” patterns so the first screen stays scannable.
- Source cards stack vertically; “Read the source” links open clearly labeled destinations.
- Legal-limits clarifications remain visible in Journey A paths without requiring desktop-width tables.

### Forms on mobile

- One conceptual step per screen where field count would otherwise overwhelm; related consent checkboxes may share a step if each remains independently labeled and unchecked by default.
- Progress indicators state step context (“Step 2 of 4”) without inventing urgency (“Only 2 minutes left—sign now”).
- County and ZIP entry must work with mobile keyboards (appropriate `inputmode` planned at implementation time).
- Error messages appear adjacent to fields and summarize at the top when multiple errors exist.

### Performance and resilience (planning)

- Prefer progressive enhancement so core educational content and form instructions remain readable if non-critical scripts fail.
- Limit decorative animation; respect reduced-motion preference (see design motion tokens).
- Plan for compressed images and avoid auto-playing video as a required learning path.
- Low-bandwidth: critical CTAs and forms must not depend on large map tiles alone; provide list/text alternatives.

### County network on mobile

- Public county experience prioritizes searchable/selectable county lists and aggregate status over dense interactive maps.
- No public person names, phones, emails, or addresses in mobile county UI.

## Acceptance criteria

- Phone-primary rules cover controls, forms, citations, performance posture, and county alternatives.
- Consent never preselected and touch-operable is explicit.
- Deferred CRM mobile features are excluded.
- Accessibility target WCAG 2.2 AA is referenced as binding planning intent.
- Gate banners present; implementation not authorized.

## Documentation-gate impact

Supports UX, accessibility, and launch-readiness audits. Incomplete without related design-system responsive and form documents. Gate remains CLOSED; this file does not authorize coding.

## Related documents

- `USER_JOURNEYS.md`
- `FORM_EXPERIENCE.md`
- `../06-design-system/RESPONSIVE_DESIGN_REQUIREMENTS.md`
- `../06-design-system/VISUAL_DIRECTION.md`
- `../08-forms/FORM_MASTER_SPECIFICATION.md`
- `../12-accessibility/README.md`

### Planning notes — legal accuracy risks

Mobile progressive disclosure must not hide legal-limits content behind hard-to-find accordions only; Journey A success requires that limits remain discoverable.

### Planning notes — privacy

Mobile map or “near me” ideas must not leak precise home locations publicly. ZIP and county are preferred public geography signals; street address stays private if collected.

### Planning notes — accessibility

Mobile-first does not replace keyboard and screen-reader requirements; both apply.

### Planning notes — future compatibility

Avoid baking launch UI into assumptions that volunteer turf maps are required; reserve space in data model only.

### Planning notes — public trust

Fast, calm mobile flows beat countdown timers and intercept modals that block reading sources.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
