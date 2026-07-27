# Form Experience

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 UX planning for how intake forms should feel and behave. Field dictionaries live under `docs/08-forms/`. This file does not create forms, handlers, or UI code. Research and final consent copy remain unfinished until later authorized phases.

## Purpose

Define progressive, trustworthy form UX so residents can join, pledge, volunteer, apply to lead, express town-hall interest, or report legislative contact without overwhelm, preselected consent, or misleading success states.

## Scope

- Progressive disclosure patterns (minimal entry → role-specific depth)
- Validation UX, inline errors, and disabled-submit rules at the planning level
- Consent interaction patterns (separate channels; never preselected)
- Address and geography field justification and protection
- Confirmation and next-step UX expectations shared across launch forms
- Mapping of UX principles to Forms 1–6 without implementing them

## Out of scope

- Building form UI, APIs, or third-party embeds
- Deferred CRM forms (shift signup, turf checkout, P2P texting opt-in product flows)—not launch-authorized
- Final legal wording of pledge and consent text pending review
- Payment or donation checkout flows

## Dependencies

- `USER_JOURNEYS.md`, `ERROR_AND_CONFIRMATION_EXPERIENCE.md`, `CONVERSION_WITHOUT_MANIPULATION.md`
- `../08-forms/FORM_MASTER_SPECIFICATION.md` and per-form specs
- `../08-forms/CONSENT_LANGUAGE_PLAN.md`, `FORM_SECURITY_AND_SPAM_PLAN.md`
- `../07-data/DATA_STRATEGY.md`, `PERSON_IDENTITY_AND_DEDUPLICATION.md`
- `../00-governance/SCOPE_BOUNDARIES.md`

## Decisions already made

- Forms are progressive: a supporter may begin with name, email, and ZIP; deeper roles collect more.
- Address collection must be justified by organizing need and protected as private; street addresses are never public.
- The system conceptually distinguishes mailing address, residential address, county, city, ZIP, and later-derived legislative district—without requiring all of these on every form.
- Consent for email, text, and phone are separate choices and are never preselected.
- Users may decline text (and other optional channels) and still submit when the form’s core purpose does not depend on that channel.
- One Person record may accumulate many roles; forms must not imply separate unrelated identities for the same email.
- Success copy must not claim the user is scheduled, hired, petition-qualified, or legally guaranteed an outcome.
- Launch forms are intake only; volunteer CRM features remain deferred and not launch-authorized.

## Open questions

- Which forms collect street address at launch versus ZIP + county only (leadership and town-hall host are stronger candidates; join/pledge lean minimal).
- Whether ZIP→county assist is automatic suggestion with user confirmation, or manual county select only.
- Exact multi-step breakpoints per form after field lists are locked.
- Duplicate-email UX: soft warning with continue versus hard stop—see data deduplication plan; UX preference is soft warning that does not expose other people’s data.

## Required outputs

### Progressive model

```text
Minimal identity (name, email, ZIP)
      ↓
Role-specific fields (only if that form’s purpose needs them)
      ↓
Consent choices (unchecked by default)
      ↓
Review / submit
      ↓
Confirmation + next step
```

### Validation UX principles

| Principle | Rule |
|---|---|
| Timing | Validate on blur and on submit; do not punish keystrokes mid-word with aggressive red states |
| Language | Plain language; say what to fix; avoid legalistic blame |
| Association | Errors programmatically associated with fields (implementation later); visible adjacency required in design |
| Required markers | Required fields indicated textually, not by color alone |
| Consent | Missing required acknowledgments (e.g., privacy notice acknowledgment if used) are called out distinctly from optional marketing consent |

### Geography and address UX

- Prefer ZIP and county for network coverage; ask street address only when hosting, mailing, or leadership follow-up genuinely needs it.
- Label address purpose (“Venue address” vs “Home address”) so users know why it is asked.
- Never preview a public profile that includes address.
- City and county fields must allow Arkansas-focused organizing without blocking non-Arkansas emails if Steve later allows out-of-state allies—default planning assumption remains Arkansas-first messaging with county list for Arkansas counties.

### Consent UX

- Separate labeled controls for email updates, text messages, and phone calls (and any volunteer-coordination notice required by the consent plan).
- Helper text states frequency posture at a high level without promising a provider-specific cadence before ADRs.
- Unchecking or leaving unchecked is the default; no “slipstream” opt-ins buried in paragraphs alone without a control.
- Consent language version is recorded in data design; UX must not silently change meaning without a new version label in planning.

### Shared confirmation UX

- Thank the person for the specific action taken.
- Restate what happens next (human review, educational follow-up only if consented, no instant leadership approval).
- Offer a non-manipulative next link (learn more, find county aggregates, read sources).
- Provide privacy and contact links in the confirmation region.

### Form-to-journey map

| Form | Journey | UX note |
|---|---|---|
| Join the Network | A exit / D entry | Minimal; role interest chips optional |
| Pledge | B | Short; pledge language version visible |
| Volunteer | D | Interests/availability; no schedule picker |
| Leadership | E | Expectations before fields; review notice |
| Town hall | Host/attend interest | Venue fields only when hosting |
| Legislative action report | C | Private report; optional |

## Acceptance criteria

- Progressive disclosure, consent-never-preselected, private address rules, and no false success states are explicit.
- Launch vs deferred CRM boundary is clear in form UX success language.
- Dependencies to form field specs are named without implementing forms.
- Gate closed banners present.

## Documentation-gate impact

Required for forms/consent and UX audits. Field-level completeness still depends on `docs/08-forms/`. Gate remains CLOSED; no implementation authorized.

## Related documents

- `../08-forms/FORM_MASTER_SPECIFICATION.md`
- `../08-forms/JOIN_NETWORK_FORM_SPEC.md`
- `../08-forms/PLEDGE_FORM_SPEC.md`
- `../08-forms/VOLUNTEER_FORM_SPEC.md`
- `../08-forms/LEADERSHIP_FORM_SPEC.md`
- `../08-forms/TOWN_HALL_FORM_SPEC.md`
- `../08-forms/LEGISLATIVE_ACTION_REPORT_FORM_SPEC.md`
- `ERROR_AND_CONFIRMATION_EXPERIENCE.md`
- `CONVERSION_WITHOUT_MANIPULATION.md`

### Planning notes — legal accuracy risks

Pledge and leadership expectation copy must stay aligned with message guardrails; forms must not smuggle overclaiming through button labels (“Overturn Citizens United in Arkansas” as a submit label is prohibited).

### Planning notes — privacy

Minimize fields; show purpose text; never publicize submissions.

### Planning notes — accessibility

Labels, instructions, error summary, and consent controls must meet WCAG 2.2 AA planning requirements; custom controls need accessible names.

### Planning notes — future compatibility

Interest and skills fields should use stable vocabularies that a future volunteer platform can import without relaunching public forms carelessly.

### Planning notes — public trust

A calm review notice beats fake scarcity. Spam friction should not look like the user did something wrong when they are legitimate.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
