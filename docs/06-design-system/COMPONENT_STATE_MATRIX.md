# Component State Matrix

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 planning matrix of component states for launch UI. Spec only—no coded states. Does not claim research complete. Implementation not authorized.

## Purpose

Define required interactive and presentational states so accessibility, trust, and form honesty are designed before implementation—preventing hover-only UX, missing error states, or consent controls that look selected by default.

## Scope

- State definitions for core public components and launch admin review controls
- Focus, hover, active, disabled, loading, error, success, empty, and expanded/collapsed where applicable
- Consent-specific state rules
- Map/list empty and suppressed-count states for privacy

## Out of scope

- Implementing state machines in application code
- Deferred CRM component states (shift check-in, turf lock)—not launch-authorized
- Animation timeline authoring beyond motion token references

## Dependencies

- `COMPONENT_INVENTORY.md`, `DESIGN_TOKEN_PLAN.md`, `TRUST_PATTERN_LIBRARY.md`
- `../05-user-experience/ERROR_AND_CONFIRMATION_EXPERIENCE.md`, `FORM_EXPERIENCE.md`
- `../12-accessibility/` (planned)

## Decisions already made

- Every interactive component plans visible `:focus-visible` styling.
- Hover is optional enhancement; keyboard/touch equivalents required.
- Consent checkboxes/default toggles ship visually and programmatically unchecked.
- Disabled primary submit explains why (e.g., required fields) rather than failing silently when practical.
- Legal clarification and source cards have a “verification unknown / pending review” presentational state for pre-publication drafts in staging—not for unverified claims on production public pages.
- Public county components include empty and low-count suppressed states; never a “show addresses” state.
- Admin duplicate warning has acknowledged/unacknowledged states without deleting underlying data automatically.

## Open questions

- Exact loading indicator pattern (inline button spinner vs region busy).
- Whether expandable sections remember open state per session on mobile.
- Admin optimistic UI vs wait-for-server for status changes.

## Required outputs

### Global interactive states

| State | Applies to | Requirement |
|---|---|---|
| Default | All | Clear affordance |
| Hover | Pointer devices | Not the only cue |
| Focus-visible | All interactive | High-contrast ring token |
| Active/pressed | Buttons | Immediate feedback |
| Disabled | Buttons/inputs | Perceivable; not color-only |
| Loading | Submit/actions | Prevent double submit; announce busy |
| Error | Fields/forms | Text + association |
| Success | Confirmations | Honest copy |

### Consent field group

| State | Required appearance |
|---|---|
| Unchecked (default) | Empty box/toggle; no ambiguous mixed default |
| Checked | Explicit user action only |
| Focus | Visible on control and label hit area |
| Error | Only if a required acknowledgment is missing—not for optional marketing consent left unchecked |
| Disabled | Rare; must not be used to force consent |

### Form modules (join, pledge, volunteer, leadership, town hall, legislative report)

| State | Notes |
|---|---|
| Editing | Normal entry |
| Validating | Non-blocking where possible |
| Submittable | Required fields satisfied; optional consents may remain unchecked |
| Submitting | Loading on primary button |
| Server error | Retry path |
| Duplicate soft-warn | Continue available without exposing others’ PII |
| Confirmed | Confirmation panel |

### Expandable explanation / FAQ accordion

| State | Notes |
|---|---|
| Collapsed | Header button labeled |
| Expanded | Content visible; `aria` pattern planned at implementation |
| Nested focus | Focus order logical |

### Citation marker / source card

| State | Notes |
|---|---|
| Linked | Primary document available |
| Summary-only | Temporary only if publication rules allow; prefer not on launch-critical claims |
| Broken link detected (future) | Non-accusatory repair state in ops—not a public blame badge on users |

### County list / status / progress

| State | Notes |
|---|---|
| Populated aggregate | Counts/status |
| Empty early | Honest empty copy |
| Suppressed small-n | Per privacy policy when finalized |
| Selected county | List selection cue |
| Map unavailable | Fall back to list without error panic |

### Admin record review

| State | Notes |
|---|---|
| New / unread | Queue signal |
| In review | Assignee/notes optional at launch |
| Status updated | Confirmation |
| Exporting | Progress + success/fail |
| Deletion pending / deleted | Per deletion workflow; irreversible clarity |

## Acceptance criteria

- Matrix covers consent default-unchecked, focus-visible, form submit lifecycle, county privacy states, and admin review basics.
- Deferred CRM states excluded.
- Gate closed; no implementation.

## Documentation-gate impact

Supports component-map completeness and accessibility audits. Works with inventory and trust library. Gate remains CLOSED.

## Related documents

- `COMPONENT_INVENTORY.md`
- `TRUST_PATTERN_LIBRARY.md`
- `../05-user-experience/ERROR_AND_CONFIRMATION_EXPERIENCE.md`
- `../08-forms/CONSENT_LANGUAGE_PLAN.md`
- `../07-data/PUBLIC_PRIVATE_DATA_BOUNDARY.md`

### Planning notes — legal accuracy risks

“Verified” visual states on claims require an actual verification process; do not ship decorative verified badges.

### Planning notes — privacy

No component state reveals public street addresses.

### Planning notes — accessibility

Expanded/collapsed, error, and loading states need accessible names and announcements in implementation planning.

### Planning notes — future compatibility

Status enums for admin should align with data model status fields for later CRM without renaming carelessly.

### Planning notes — public trust

Loading and error honesty prevent false confirmations that destroy trust.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
