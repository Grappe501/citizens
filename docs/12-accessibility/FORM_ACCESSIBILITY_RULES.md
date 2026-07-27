# Form Accessibility Rules

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 accessibility rules for all launch intake forms and admin filter/search forms that collect or query data. Planning only.

## Purpose

Guarantee that pledge, volunteer, leadership, town-hall interest, legislative-action interest, and admin review controls are operable and understandable with keyboard and assistive technologies, including errors, consent controls, and success confirmations.

## Scope

- Labels, instructions, required field indication
- Error identification, description, and focus management
- Consent checkboxes and related disclosures
- Grouping (fieldsets/legends) for related choices
- Timeouts and session messaging if present
- Admin search/filter accessibility

## Out of scope

- Visual brand styling details beyond contrast/focus requirements
- Deferred multi-step volunteer shift signup wizards
- Implementing form components before gate PASS
- CAPTCHA vendor selection (if needed, must meet AA or provide alternatives via ADR)

## Dependencies

- `ACCESSIBILITY_STANDARD.md`
- `docs/08-forms/` specifications as authored
- `docs/11-security-privacy/CONSENT_AND_COMMUNICATION_RULES.md`
- `docs/10-technical-architecture/ERROR_HANDLING.md`
- `docs/13-testing/ACCESSIBILITY_TESTS.md`, `FORM_AND_DATA_TESTS.md`

## Decisions already made

1. Labeled forms with useful errors are a charter commitment.
2. Optional consent controls default unchecked.
3. Errors must not rely on color alone.
4. Public forms and admin forms are both in AA scope.
5. Duplicate warnings in admin must be announced accessibly to the reviewer.
6. Gate CLOSED; these rules constrain later UI implementation.

## Open questions

1. Whether launch forms are single-page or multi-step; multi-step would require per-step status announcements.
2. How phone/email validation messages will be worded for clarity without exposing enumeration risks.
3. Whether admin bulk actions need confirmation dialogs with accessible names.
4. Assistive-tech matrix for form UAT sign-off.

## Required outputs

### Control rules

1. Every input has a persistent programmatic label.
2. Required fields indicated in text, not color alone.
3. Help text programmatically associated with inputs.
4. Consent checkboxes have clear accessible names including purpose/channel.
5. Radio/checkbox groups use semantic grouping.

### Error and success rules

1. On validation failure, provide an error summary linking to fields and set focus appropriately.
2. Each invalid field has an accessible error description.
3. Success confirmation is announced and visible, without unnecessary PII echo on shared devices.
4. Network/server failures explain the next step in plain language.

### Keyboard and focus

1. All controls reachable and operable via keyboard.
2. Focus order matches visual order.
3. Visible focus indicators meet contrast expectations from the design system when authored.
4. No keyboard traps in widgets (date, select, modal).

## Acceptance criteria

- Label, error, consent, and keyboard rules are testable
- Admin filters included
- Consent unchecked default restated for a11y + privacy alignment
- Checklist and a11y tests reference these rules
- No implementation claimed complete by this document

## Documentation-gate impact

Mandatory accessibility and forms gate input. Form UI implementation remains unauthorized while CLOSED.

## Related documents

- `ACCESSIBILITY_STANDARD.md`
- `ACCESSIBILITY_ACCEPTANCE_CHECKLIST.md`
- `docs/11-security-privacy/CONSENT_AND_COMMUNICATION_RULES.md`
- `docs/13-testing/FORM_AND_DATA_TESTS.md`
- `docs/08-forms/README.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
