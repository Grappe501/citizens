# Consent Language Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 plan for consent language structure, channels, versioning, and UX rules. Draft example stems are planning aids pending legal/SMS-compliance review—**not** final counsel-approved copy, and research/compliance review is not claimed complete. No forms implemented. Gate closed.

## Purpose

Ensure email, text, phone, and related organizing follow-up consents are separate, clearly worded, versioned, recorded, revocable, and **never preselected**, so the project can communicate lawfully and earn trust.

## Scope

- Channel taxonomy and purpose separation
- Versioning and storage requirements
- UX rules (defaults, decline paths, relationship to pledges)
- Planning drafts for language components (subject to review)
- Revocation posture
- Explicit non-consents (what submitting a form does and does not agree to)

## Out of scope

- Final TCPA/carrier/counsel sign-off (must occur before SMS sends)
- Implementing SMS providers or unsubscribe infrastructure code now
- Blanket “consent to all future products” language
- Preselected consent patterns of any kind
- Deferred CRM automation claiming broader consent than captured (not launch-authorized)

## Dependencies

- `FORM_MASTER_SPECIFICATION.md` and per-form specs
- `../07-data/CONCEPTUAL_ENTITY_MODEL.md`, `DATA_RETENTION_AND_DELETION.md`
- `../05-user-experience/FORM_EXPERIENCE.md`, `CONVERSION_WITHOUT_MANIPULATION.md`
- `../11-security-privacy/` privacy model (planned)
- `../00-governance/PROJECT_CHARTER.md`

## Decisions already made

- Separate consent must be designed for: email updates; text messages; phone calls; volunteer coordination follow-up as needed; leadership follow-up; public listing **only if ever applicable**—and public listing is not a launch default.
- **No consent control is preselected.**
- Pledging, joining, volunteering, or applying does not itself equal SMS consent.
- Consent records store language version, timestamp, source page, and channel decision; revocation gets its own timestamp.
- Declining optional consents must not block core submissions.
- Selling or sharing contact lists for unrelated third-party marketing is outside stated purposes.
- Deferred automated communications products must not ship on launch consent without purpose fit and authorization.

## Open questions

- Exact SMS frequency disclosures and STOP instructions pending provider and counsel review.
- Whether volunteer coordination is a distinct consent line or described inside channel consents with purpose text.
- Dual-language (English/Spanish) consent plan timing.
- Privacy acknowledgment checkbox vs notice-only—decision pending.

## Required outputs

### Channel matrix

| Channel | Purpose examples | Default UI | Required to submit? |
|---|---|---|---|
| Email updates | Educational and organizing updates | Unchecked | No |
| Text messages | Time-sensitive organizing updates | Unchecked | No |
| Phone calls | Volunteer/leadership coordination calls | Unchecked | No |
| Public listing | Directory of supporters | Unchecked; launch default off/absent | N/A at launch (feature absent) |

### Versioning scheme (planning)

```text
consent_email_v001
consent_text_v001
consent_phone_v001
```

Any material wording change increments version; new submissions reference new version; historical records keep old version IDs.

### Language components each channel text should include (planning checklist)

- Who is contacting (Citizens / initiative name as published)
- What the channel is (email vs SMS vs phone)
- Why (education/organizing purposes)
- How to withdraw (unsubscribe / STOP / contact path—exact mechanisms pending implementation)
- Statement that consent is optional for joining/pledging unless a specific required acknowledgment is separately justified

### Planning draft stems (not final legal copy)

These illustrate structure for reviewers; they are not authorized public copy:

- Email: “Send me email updates about educational materials and organizing opportunities from [Initiative Name]. I can unsubscribe anytime.”
- Text: “Send me text messages about organizing updates from [Initiative Name]. Message/data rates may apply. I can reply STOP to withdraw. Consent is optional and not required to submit this form.”
- Phone: “You may call me about volunteer or leadership coordination related to [Initiative Name]. Consent is optional.”

Counsel and compliance review must replace drafts before SMS/email production use.

### UX rules

1. Separate controls per channel.
2. Labels adjacent; no consent only inside a paragraph without a control.
3. Unchecked by default—including browser autofill vigilance at implementation time.
4. Do not use confirmshaming.
5. Show privacy summary near consents.

### Revocation

Withdrawal stops future sends on that channel; record revocation; do not treat withdrawal as full data deletion unless requested.

## Acceptance criteria

- Never-preselected rule absolute; channels separated; versioning required; decline-without-block stated; drafts clearly marked non-final; public listing not launch default; deferred automation constrained.
- Gate closed.

## Documentation-gate impact

Consent rules are mandatory gate inputs for form-and-consent audit. Final approved wording still required before launch messaging. Gate remains CLOSED.

## Related documents

- `FORM_MASTER_SPECIFICATION.md`
- `FORM_SECURITY_AND_SPAM_PLAN.md`
- `../07-data/DATA_RETENTION_AND_DELETION.md`
- `../05-user-experience/CONVERSION_WITHOUT_MANIPULATION.md`
- `../11-security-privacy/README.md`

### Planning notes — legal accuracy risks

Consent copy must not promise legal outcomes. SMS law is high risk—do not send until reviewed.

### Planning notes — privacy

Purpose limitation is the point of separate consents.

### Planning notes — accessibility

Consent controls need large targets, clear names, and not color-only state.

### Planning notes — future compatibility

Purpose-separated consents prevent unlawful overreach when CRM automation is later authorized.

### Planning notes — public trust

Optional, clear consent is a trust feature, not a growth tax.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
