# Consent and Communication Rules

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 rules for consent capture and communications at launch. Planning only. Automated communications platforms remain deferred; these rules constrain any launch messaging so consent stays meaningful and auditable.

## Purpose

Ensure email, text, and phone contact happen only with affirmative, non-preselected consent tied to purpose and timestamp; keep confirmation messaging honest about launch capabilities; and prevent “soft launch” from becoming unauthorized blast automation.

## Scope

- Consent UX rules (no prechecked boxes; clear channel/purpose language)
- Records that must be stored with each consent event
- Allowed launch communications vs deferred automation
- Relationship to privacy policy and form specs
- Admin consent review capability expectations

## Out of scope

- Peer-to-peer texting tools, phone-bank dialers, journey builders (deferred)
- Purchased lists or out-of-state money solicitation flows that contradict funding principles
- Legal opinion letters; Steve may still require counsel review of final consent copy
- Implementing ESP/SMS providers before ADR + gate PASS

## Dependencies

- `PROJECT_CHARTER.md`, `SCOPE_BOUNDARIES.md`
- `PRIVACY_MODEL.md`
- `docs/08-forms/` consent language and form catalogs as authored
- `docs/10-technical-architecture/INTEGRATION_BOUNDARIES.md`
- `docs/13-testing/FORM_AND_DATA_TESTS.md`

## Decisions already made

1. Consent for email/text/phone is captured without preselected consent.
2. Consent review is an allowed launch admin capability.
3. Automated communications are deferred from launch scope.
4. Launch product must not imply paid-canvasser or contradictory out-of-state money solicitation flows.
5. Purpose limitation applies: consent for one purpose does not silently authorize unrelated deferred programs.
6. Documentation gate CLOSED; consent copy still subject to legal verification before publish.

## Open questions

1. Exact consent microcopy per channel and form, pending content/legal review.
2. Whether SMS is enabled at all for launch or postponed entirely.
3. How unsubscribe/stop handling works if transactional email is enabled without a full preference center.
4. Whether separate consents are required for “education updates” vs “volunteer coordination.”

## Required outputs

### Consent capture rules

1. Default unchecked for optional email/text/phone marketing or organizing contact.
2. Required operational notices (e.g., “we received your form”) must be distinguished from optional outreach consent where the design uses that distinction.
3. Language must state channel and purpose in plain Arkansas-accessible wording.
4. Store: person reference, channel, purpose, boolean/grant, timestamp, policy/language version identifier, source form.
5. Do not bury consent only in a lengthy policy link without an affirmative control when optional outreach is offered.

### Communication classes

| Class | Launch posture |
|---|---|
| On-page confirmation | Allowed |
| Transactional “we received your submission” email | Allowed only with ADR + accurate copy |
| Manual one-to-one outreach by organizers using consented contacts | Allowed operationally outside deferred automation software |
| Automated drip/blast platforms | Deferred — not authorized for launch implementation |
| P2P texting / dialer integrations | Deferred — not authorized for launch implementation |

### Honesty rule

UI and emails must not claim that a full volunteer platform, shift scheduling, or automated texting program exists at launch.

## Acceptance criteria

- No preselected optional consent
- Consent record fields are specified
- Automated platforms are explicitly deferred and not authorized for launch implementation
- Admin consent review is acknowledged
- Tests can verify unchecked defaults and record presence

## Documentation-gate impact

Consent rules are mandatory for forms, privacy, and legal readiness audits. Gate remains CLOSED; wiring ESPs is unauthorized until PASS and provider ADR acceptance.

## Related documents

- `PRIVACY_MODEL.md`
- `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `docs/08-forms/README.md`
- `docs/10-technical-architecture/INTEGRATION_BOUNDARIES.md`
- `docs/15-launch/LEGAL_VERIFICATION_GATE.md`
- `docs/16-future-expansion/FIELD_ORGANIZING_ROADMAP.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
