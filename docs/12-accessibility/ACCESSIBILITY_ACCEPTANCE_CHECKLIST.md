# Accessibility Acceptance Checklist

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 acceptance checklist for WCAG 2.2 AA launch readiness. Use during documentation-gate audits (planning completeness) and again during pre-launch validation (implementation evidence). Checklist completion during Phase 0 means the checklist exists and is usable—not that the live site already conforms.

## Purpose

Provide a single, executable checklist that Burt and reviewers use to decide whether accessibility acceptance criteria for launch journeys are met, with clear fail conditions that block launch claims.

## Scope

- Public education journeys, forms, source library, policy pages
- Admin intake-and-review critical paths
- Keyboard, screen reader spot checks, automated scan triage, content/map alternatives
- Sign-off recording expectations under `H:\citizens\reports\` when tests run

## Out of scope

- Declaring AA conformance during documentation-only Phase 0
- AAA criteria as launch blockers
- Deferred platform UIs
- Using incomplete automated scans as sole evidence

## Dependencies

- All documents in `docs/12-accessibility/`
- `docs/13-testing/ACCESSIBILITY_TESTS.md`
- `docs/15-launch/LAUNCH_CHECKLIST.md`
- `DEFINITION_OF_DONE.md`

## Decisions already made

1. WCAG 2.2 AA is the launch target.
2. Automated + manual evidence are both required when implementation exists.
3. Primary journey blockers fail launch acceptance.
4. Map/chart alternatives and form errors are explicitly checked.
5. Gate is CLOSED now; checklist still must be complete as a planning artifact.
6. Results belong in project reports under `H:\citizens`, not scattered on `C:\`.

## Open questions

1. Final AT browser matrix for sign-off.
2. Whether Steve personally signs accessibility acceptance or delegates with written note.
3. Soft-launch tolerance for non-blocker findings (count/severity caps).
4. Retest triggers after content freeze exceptions.

## Required outputs

### Checklist — planning completeness (Phase 0 / gate docs)

- [ ] `ACCESSIBILITY_STANDARD.md` present and cites WCAG 2.2 AA
- [ ] Content, form, and map/data rules present
- [ ] Accessibility tests planned under `docs/13-testing/`
- [ ] Launch checklist references this checklist
- [ ] No silent exceptions recorded without Steve approval

### Checklist — implementation acceptance (only after gate PASS)

**Global**

- [ ] Skip link or equivalent bypass for repetitive nav
- [ ] Visible focus on all interactive controls
- [ ] Document language set; title unique per route
- [ ] Contrast meets AA for text and required UI components
- [ ] Zoom/reflow usable to 200% / 320px-width expectations as applicable
- [ ] Reduced motion respected where motion exists
- [ ] No keyboard traps

**Content**

- [ ] Heading hierarchy sound on sampled education pages
- [ ] Informative images have alt; complex images have long alternatives
- [ ] Links make sense out of context
- [ ] Citations reachable and readable with AT

**Forms**

- [ ] All launch forms labeled
- [ ] Errors identified and described; focus managed
- [ ] Consent defaults unchecked; names clear
- [ ] Success states announced

**Maps/charts (if present)**

- [ ] Text summary + table/list equivalent
- [ ] Public aggregates suppressed appropriately
- [ ] Interactive controls keyboard-accessible

**Admin**

- [ ] Login and review flows keyboard-operable
- [ ] Tables/lists have accessible names/headers as designed
- [ ] Destructive/export actions clearly named

**Evidence**

- [ ] Automated scan report path recorded under `H:\citizens\reports\`
- [ ] Manual AT notes recorded
- [ ] Failed items listed with severity and owner

## Acceptance criteria

- Checklist items are concrete and binary
- Planning vs implementation sections are separated so Phase 0 cannot falsely claim site conformance
- Failures on implementation blockers prevent launch acceptance claims
- Evidence paths respect H-drive protocol
- Related tests map to checklist sections

## Documentation-gate impact

For documentation gate audits, the planning-completeness section must pass. Implementation checkboxes remain unused until after PASS and build. This file does not open the gate.

## Related documents

- `ACCESSIBILITY_STANDARD.md`
- `CONTENT_ACCESSIBILITY_RULES.md`
- `FORM_ACCESSIBILITY_RULES.md`
- `MAP_AND_DATA_ALTERNATIVES.md`
- `docs/13-testing/ACCESSIBILITY_TESTS.md`
- `docs/15-launch/LAUNCH_CHECKLIST.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
