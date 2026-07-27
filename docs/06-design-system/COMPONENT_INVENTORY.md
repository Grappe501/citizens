# Component Inventory

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 planning inventory of UI components required for launch documentation completeness. This is a specification map, not a coded component library. Gate closed; implementation not authorized. Research/content completeness is not claimed.

## Purpose

Enumerate the public and launch-admin components that must be designed and later built so education, trust, intake forms, county aggregates, and intake review work as one system—without sneaking in deferred volunteer CRM components.

## Scope

- Public site components listed in the master build plan plus necessary supporting primitives
- Launch admin summary/review components at inventory level
- Notes on which components carry legal/trust obligations
- Explicit exclusion list for deferred CRM components

## Out of scope

- Writing React/Vue/etc. components
- Storybook implementation
- Deferred features: shift calendars, turf maps, phone bank dialers, P2P text consoles, volunteer social feeds (not launch-authorized)
- Donation checkout components contradicting funding principles

## Dependencies

- `VISUAL_DIRECTION.md`, `DESIGN_TOKEN_PLAN.md`, `COMPONENT_STATE_MATRIX.md`, `TRUST_PATTERN_LIBRARY.md`
- `../05-user-experience/` journey and form experience docs
- `../08-forms/` form specs
- `../09-admin/LAUNCH_ADMIN_SCOPE.md`
- `../00-governance/SCOPE_BOUNDARIES.md`

## Decisions already made

- A complete component map is a documentation-gate requirement before coding.
- Trust-critical components (citation marker, source card, legal clarification box) are first-class, not optional decorations.
- Form components must support consent controls that are never preselected.
- County map/list components display aggregates only—no public addresses.
- Admin components support intake-and-review, not full CRM.
- Cards are limited to interactive or structured trust/content modules that need clear containment; hero marketing content is not card-driven.

## Open questions

- Whether timeline and process diagram are one responsive component family or separate.
- Map vendor vs static SVG illustration for Arkansas counties.
- Admin table component complexity (virtualization needs) pending data-volume assumptions.

## Required outputs

### Public layout and navigation

| Component | Role |
|---|---|
| Site header | Brand, primary nav, Join affordance |
| Mobile menu | Accessible disclosure navigation |
| Persistent action bar | Mobile-friendly Join / Take Action |
| Footer | Legal, privacy, accessibility, contact links |
| Skip link | Accessibility |

### Education and trust

| Component | Role |
|---|---|
| Hero | Landing/promotional first viewport |
| Fact card / key fact block | Scannable facts with citation hooks |
| Legal clarification box | Hard boundaries and qualifications |
| Citation marker | Inline claim → source affordance |
| Source card | Summary, type, last-verified, link |
| Expandable explanation | Progressive disclosure |
| Timeline | Historical sequence |
| Process diagram | Initiative/legislative paths (qualified) |
| Comparison table | State/strategy comparisons with caveats |
| State case-study card | Hawaii/Montana lessons framing |
| FAQ accordion | Accessible Q&A |
| Plain-language callout | “What this means in plain English” |

### County network

| Component | Role |
|---|---|
| Arkansas county map (illustrative) | Optional visual index |
| County list / search | Required accessible index |
| County status card | Aggregate status + CTAs |
| Progress meter | Network goal aggregates |

### Forms and feedback

| Component | Role |
|---|---|
| Text field / textarea / select | Labeled inputs |
| Consent field group | Separate unchecked channels |
| Pledge form module | Journey B |
| Volunteer form module | Journey D |
| Leadership form module | Journey E |
| Town-hall form module | Host/attend interest |
| Join network form module | Minimal intake |
| Legislative action report module | Private report |
| Validation error summary | Accessible errors |
| Confirmation panel | Honest success states |
| Spam/friction challenge UI | Accessible if used |

### Admin (launch intake-and-review)

| Component | Role |
|---|---|
| Admin login shell | Secure entry |
| Dashboard summary cards | Totals only |
| Record table | Search/filter |
| Record detail / review pane | Status, notes, consent review |
| Duplicate warning | Soft warning UX |
| Export control | CSV with confirmation |
| County coverage admin view | Identifiable only in-auth |

### Explicitly not in launch inventory

Shift scheduler; turf mapper; walk list; phone bank; P2P text; training LMS; internal DM; volunteer self-service account home; donor CRM; voter-file matcher.

## Acceptance criteria

- Inventory covers education, trust, forms, county aggregates, and launch admin review.
- Deferred CRM components listed as excluded.
- Consent and no-public-address constraints noted via related components.
- No code authorized; gate closed.

## Documentation-gate impact

A complete component map is explicitly required for gate PASS per governance. This inventory is a primary artifact; state matrix and trust library must accompany it. Gate remains CLOSED until full audit + Steve authorization.

## Related documents

- `COMPONENT_STATE_MATRIX.md`
- `TRUST_PATTERN_LIBRARY.md`
- `DESIGN_TOKEN_PLAN.md`
- `../08-forms/FORM_MASTER_SPECIFICATION.md`
- `../09-admin/LAUNCH_ADMIN_SCOPE.md`
- `../00-governance/DOCUMENTATION_GATE.md`

### Planning notes — legal accuracy risks

Process diagrams and comparison tables must visually encode qualifications, not false equivalence that implies state nullification of SCOTUS.

### Planning notes — privacy

County and progress components are aggregate-only publicly.

### Planning notes — accessibility

Accordion, map alternative, form errors, and focus states are inventory-critical.

### Planning notes — future compatibility

Leave extension points in data, not phantom CRM components in the launch inventory.

### Planning notes — public trust

Citation and legal clarification components are non-negotiable trust infrastructure.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
