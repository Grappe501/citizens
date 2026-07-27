# Accessibility Standard

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 accessibility standard. Launch target is **WCAG 2.2 Level AA**. Planning only; does not authorize implementing components while the documentation gate is CLOSED.

## Purpose

Establish the normative accessibility bar for the public educational site, intake forms, and admin console so design, content, engineering (when authorized), and testing share one acceptance standard.

## Scope

- Conformance target: WCAG 2.2 AA for launch user journeys
- Applicable surfaces: public pages, forms, source library, policy pages, admin review UI
- Relationship to mobile-first UX, keyboard access, visible focus, and alternatives for non-text content
- Governance of exceptions (none assumed; any exception requires Steve approval and documentation)

## Out of scope

- Claiming conformance before tests pass
- WCAG AAA as a launch requirement (may be aspirational later)
- Deferred training-platform or complex GIS apps beyond launch maps/charts rules
- Replacing legal accuracy requirements with accessibility work

## Dependencies

- `PROJECT_CHARTER.md` accessibility commitment
- Sibling rules in `docs/12-accessibility/`
- UX and design-system plans under `docs/05-user-experience/`, `docs/06-design-system/`
- `docs/13-testing/ACCESSIBILITY_TESTS.md`
- `ACCESSIBILITY_ACCEPTANCE_CHECKLIST.md`

## Decisions already made

1. Launch product targets WCAG 2.2 AA.
2. Mobile-first journeys, keyboard access, labeled forms with useful errors, and text alternatives for maps/charts are required—not optional polish.
3. Accessibility defects that block primary journeys are launch blockers.
4. Admin console is in scope for accessibility at a functional AA posture for authorized users.
5. Automated checks alone never prove conformance; manual checks remain required.
6. Gate CLOSED; standard informs planning and later implementation.

## Open questions

1. Which assistive-technology matrix (browser + SR combinations) Steve considers mandatory for UAT sign-off.
2. Whether any third-party embeds will be allowed; if so, how fallback content meets AA.
3. Target timeline for remediating non-blocker AA findings discovered in soft launch.
4. Who performs final accessibility acceptance sign-off besides Burt’s test evidence.

## Required outputs

### Normative target

- **Standard:** W3C Web Content Accessibility Guidelines (WCAG) 2.2
- **Level:** AA
- **Scope of claim:** Citizens launch surfaces listed above, after implementation and testing

### Principle mapping (planning)

| Principle | Launch expectations |
|---|---|
| Perceivable | Text alternatives; adaptable layouts; sufficient contrast; alternatives for maps/charts |
| Operable | Keyboard access; no keyboard traps; enough time; clear focus; skip links where needed |
| Understandable | Readable plain language where feasible; consistent navigation; labeled inputs; helpful errors |
| Robust | Valid, semantic structure compatible with assistive technologies |

### Enforcement

- Design tokens and components (when authorized) must encode contrast and focus defaults.
- Content authors follow `CONTENT_ACCESSIBILITY_RULES.md`.
- Forms follow `FORM_ACCESSIBILITY_RULES.md`.
- Release cannot claim done without `ACCESSIBILITY_ACCEPTANCE_CHECKLIST.md` completion.

## Acceptance criteria

- WCAG 2.2 AA is explicitly the launch target
- Public, forms, and admin are included
- Exception process requires Steve approval (no silent waivers)
- Test and checklist docs trace to this standard
- No conformance claim is made by this planning document alone

## Documentation-gate impact

Accessibility standard is a mandatory accessibility-domain gate input. Gate PASS requires the standard and related rules/checklists to exist; implementation remains unauthorized until Steve opens the gate.

## Related documents

- `CONTENT_ACCESSIBILITY_RULES.md`
- `FORM_ACCESSIBILITY_RULES.md`
- `MAP_AND_DATA_ALTERNATIVES.md`
- `ACCESSIBILITY_ACCEPTANCE_CHECKLIST.md`
- `docs/13-testing/ACCESSIBILITY_TESTS.md`
- `docs/00-governance/DEFINITION_OF_DONE.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
