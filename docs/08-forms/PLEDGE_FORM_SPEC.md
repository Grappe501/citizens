# Pledge Form Specification

**Project:** Citizens / Citizens United Arkansas Initiative
**Form ID:** `FORM-PLEDGE-001`
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 specification for Take the Pledge. Fields and decisions only—no form implementation. Pledge wording requires legal/content review; research not claimed complete. Gate closed.

## Purpose

Define how supporters record pledges supporting future qualified measures, legislative action, and/or referendum-network readiness—with versioned pledge language, explicit consents, and confirmation that does not claim ballot qualification or the power to overturn a U.S. Supreme Court decision by state act alone.

## Scope

- Pledge types/interest flags, fields, consent, mapping, success/error
- Versioning of pledge language
- Relationship to Journey B and county next step

## Out of scope

- Creating petition signature legal validity workflows
- Implementing the form
- Paid petition circulator payroll systems (excluded by charter posture / not launch product)
- Public signer wall with addresses or names by default

## Dependencies

- `FORM_MASTER_SPECIFICATION.md`, `CONSENT_LANGUAGE_PLAN.md`
- `../05-user-experience/USER_JOURNEYS.md`
- `../07-data/CONCEPTUAL_ENTITY_MODEL.md`
- `../01-vision/` message guardrails (planned)
- `../00-governance/PROJECT_CHARTER.md`

## Decisions already made

- Pledge captures pledge type(s)/interests: future constitutional-amendment or petition interest (as lawfully available and accurately described later), legislative-action pledge, referendum-network pledge—presented as distinct interests, not conflated with nullifying SCOTUS by state act alone.
- Pledge language is versioned and stored with the submission.
- Consent never preselected.
- Minimal identity fields align with join (name, email, ZIP/county).
- No public addresses; no public signer list at launch.
- Success states must not claim a measure is qualified, filed, or certain to pass.
- Deferred CRM petition circulation management is not launch-authorized.

## Open questions

- Final pledge stem wording after legal review.
- Whether multiple pledge interests are multi-select on one submit or separate pledge records.
- Whether street address is ever needed for petition prep later—if so, collect in a future authorized form, not silently here without purpose.

## Required outputs

### Fields

| Field | Type | Required | PII | Notes |
|---|---|---|---|---|
| First name | text | Yes | Yes | |
| Last name | text | Yes | Yes | |
| Email | email | Yes | Yes | |
| Phone | tel | No | Yes | |
| ZIP | text | Yes | Yes | |
| County | select | Encouraged/Yes pending IA | Yes | Coverage |
| Pledge interests | multi-select | Yes (≥1) | No | Petition interest; legislative; referendum-network |
| Pledge language version | system | Yes | No | Hidden/system |
| Displayed pledge text | static | Yes | No | User must see text they pledge to |
| Email consent | checkbox | Optional channel | Consent | Unchecked default |
| Text consent | checkbox | Optional channel | Consent | Unchecked default |
| Phone consent | checkbox | Optional channel | Consent | Unchecked default |

### Validation

- At least one pledge interest selected.
- User must have been shown current pledge language version (UI requirement at implementation).
- Email/ZIP validation as master spec.

### Consent language hooks

Channel consents separate from the act of pledging. Pledging alone is not SMS consent.

### Privacy notice

Signers are not published on public pages; addresses not collected here by default; link privacy policy.

### Success behavior

Restate interests selected at a high level; explain next steps (education, organizing follow-up if consented); offer county network aggregate view—not a public profile.

### Error behavior

Standard validation + spam + duplicate soft handling.

### Spam protection

Per spam plan; pledges are high-value spam targets.

### Database mapping

Person upsert; Pledge row with type/interests, language version, status `received`, county; Consent rows.

### Notification behavior

Admin queue visibility; optional user email receipt if consented and infrastructure exists later.

### Analytics events (conceptual)

`pledge_start`, `pledge_submit_success`, `pledge_submit_error`.

### Accessibility requirements

Pledge text readable (not image-only); checkboxes labeled; errors clear; AA target.

## Acceptance criteria

- Versioned pledge, distinct interests, consent-unchecked, no public signer/address publication, SCOTUS overclaim prohibition in pledge framing.
- Petition CRM deferred.
- Gate closed; not implemented.

## Documentation-gate impact

Required form definition for gate. Final pledge copy still pending review elsewhere. Gate remains CLOSED.

## Related documents

- `FORM_MASTER_SPECIFICATION.md`
- `CONSENT_LANGUAGE_PLAN.md`
- `JOIN_NETWORK_FORM_SPEC.md`
- `../07-data/CONCEPTUAL_ENTITY_MODEL.md`
- `../00-governance/PROJECT_CHARTER.md`

### Planning notes — legal accuracy risks

Highest-risk form copy on the site. Must distinguish opposition, state tools, federal reform, legislative advocacy, and initiative/referendum powers.

### Planning notes — privacy

No public addresses or signer walls.

### Planning notes — accessibility

Long pledge text needs good typography and mobile readability.

### Planning notes — future compatibility

Interest flags support later petition tooling without implementing it now.

### Planning notes — public trust

Under-promise outcomes; over-deliver honesty.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
