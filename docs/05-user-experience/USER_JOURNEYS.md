# User Journeys A–F

**Project:** Citizens / Citizens United Arkansas Initiative
**Codename:** Citizens
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 planning blueprint. This document defines intended public journeys for later design, content, accessibility, and testing work. It does not authorize UI, prototypes wired to backends, or application code. Legal and procedural claims referenced in journey destinations remain subject to unfinished research and legal review; nothing here asserts that research is complete.

## Purpose

Specify six primary user journeys (A–F) so education, verification, and consentful action remain coherent from a visitor’s first contact through confirmation—especially on mobile—while preserving the project’s accuracy, privacy, and trust commitments.

## Scope

- Journey A (Learn), B (Pledge), C (Contact a legislator), D (Volunteer), E (Lead), F (Research)
- Entry points, decision points, required clarifications, success states, and handoffs between journeys
- Mapping of journeys to planned public routes under the information-architecture tree
- Distinctions among opposition, lawful state responses, federal reform, Arkansas legislative advocacy, and Arkansas initiative/referendum powers as they appear in journey copy and CTAs
- Accessibility and privacy expectations that apply to each journey at the planning level

## Out of scope

- Application implementation, interactive prototypes, or production components
- Deferred volunteer CRM features (shift scheduling, turf, phone/text banking, automated sequences, volunteer accounts)—not launch-authorized
- Final public legal wording, citation text, or Arkansas procedure details pending research and legal review
- Paid-canvasser workflows and out-of-state money solicitation flows that contradict published funding principles
- Public display of private supporter information or street addresses

## Dependencies

- `docs/00-governance/PROJECT_CHARTER.md`, `SCOPE_BOUNDARIES.md`, `DOCUMENTATION_GATE.md`
- `MASTER_BUILD_PLAN.md` Sections 8–11 (routes, content, journeys)
- Planned content and IA docs under `docs/03-content/` and `docs/04-information-architecture/`
- Form specs under `docs/08-forms/` (fields and consent; forms not created here)
- Accessibility target WCAG 2.2 AA (`docs/12-accessibility/` when authored)
- Privacy and public/private boundary docs (`docs/07-data/`, `docs/11-security-privacy/`)

## Decisions already made

- Six named journeys A–F are the launch UX spine; other flows are variants or secondary paths.
- Journeys must keep required public distinctions visible; the site must never claim Arkansas can directly overturn or nullify a U.S. Supreme Court decision by state act alone.
- Consent for email, text, and phone is never preselected; declining optional consent must not block non-consent-dependent submissions where the form purpose allows.
- Private addresses and identity details are never shown on public county or network pages.
- Launch organizing software is intake-and-review only; deferred CRM features are not launch-authorized.
- Primary design target is mobile; journeys must work as short, thumb-reachable steps.

## Open questions

- Exact sequence and prominence of “Join the Network” versus pledge-first entry on the landing page after content prioritization.
- Whether Journey C stores only a commitment to contact, a post-contact report, or both as default primary actions (form specs propose both; content ownership of prompts remains open).
- Depth of progressive disclosure for Journey F on phones before a full source-library visit.
- Whether county next-step after pledge is a dedicated county page, an in-page panel, or an email follow-up only—pending IA and privacy review.
- Confirmation channel mix (on-page only versus on-page plus email) for each journey when messaging providers are selected via ADR.

## Required outputs

### Journey A — Learn

```text
Landing page
→ Citizens United overview
→ Detailed explanation
→ Arkansas options
→ Join network (optional exit to action)
```

| Element | Planning requirement |
|---|---|
| Goal | Visitor understands what *Citizens United* held, what it did and did not do, and that state tools ≠ overturning a U.S. Supreme Court decision |
| Success | Visitor can explain the distinction in their own words and locate “legal limits” / FAQ reinforcement |
| Trust | Citations and “Read the source” exits available before any pledge or join CTA pressure |
| Exit | Soft CTA to Join the Network, Explore Arkansas Options, or Research—never a dark pattern trap |

### Journey B — Pledge

```text
Landing page / Take Action
→ Pledge prompt
→ Short form
→ Explicit consent choices (not preselected)
→ Confirmation
→ County or next-step guidance (non-public PII)
```

| Element | Planning requirement |
|---|---|
| Goal | Record a pledge with clear language version and optional communication consent |
| Success | On-page confirmation stating what was pledged and what happens next; no implied petition filing |
| Privacy | No public listing of pledge signers or addresses |
| Integrity | Pledge copy must not claim Arkansas can overturn SCOTUS by state act alone |

### Journey C — Contact a legislator

```text
Arkansas options
→ Legislative path
→ Contact action guidance
→ Optional report that contact was made
→ Confirmation / thank-you
```

| Element | Planning requirement |
|---|---|
| Goal | Help a resident understand the legislative path and optionally report contact without public disclosure |
| Success | Guidance is actionable; report captures minimal fields; legislator contact itself may occur off-site |
| Legal risk | Guidance must not invent contact rules, district maps, or outcomes; district lookup method remains an open architecture decision |
| Privacy | Reports are private admin-review data, not public testimonials by default |

### Journey D — Volunteer

```text
Join / Volunteer prompt
→ Interests and availability
→ County (and city if needed)
→ Consent choices
→ Confirmation
```

| Element | Planning requirement |
|---|---|
| Goal | Capture volunteer interest for later human follow-up—not schedule shifts |
| Success | Confirmation that interest was received; no fake “you are scheduled” language |
| Deferred boundary | No shift calendar, turf, or automated banking at launch |

### Journey E — Lead

```text
Leadership explanation
→ Role expectations
→ Application form
→ Review notice
→ Later status follow-up (human process)
```

| Element | Planning requirement |
|---|---|
| Goal | Collect leadership applicants for county/city organizing with clear review expectations |
| Success | Applicant understands application is reviewed, not instantly approved |
| Trust | Role expectations disclose citizen-powered posture (no paid-canvasser program in launch product) |

### Journey F — Research

```text
Claim on page
→ Citation / source card
→ Source summary
→ Primary document link
→ Related legal explanation
→ Optional return to action
```

| Element | Planning requirement |
|---|---|
| Goal | Let a skeptic verify a claim without leaving the educational frame permanently |
| Success | Primary or authoritative source reachable; last-verified date visible when available |
| Honesty | Unverified claims must not be published as settled fact; journey assumes citation system exists after research phases |

### Cross-journey rules

- A visitor may enter any journey without completing prior ones.
- Education journeys (A, F) must remain usable without creating an account (public users do not receive accounts at launch unless later approved).
- Action journeys (B–E) share one Person model conceptually: one person, many roles.
- Error and confirmation behavior is specified in `ERROR_AND_CONFIRMATION_EXPERIENCE.md`.
- Conversion tactics must follow `CONVERSION_WITHOUT_MANIPULATION.md`.

## Acceptance criteria

- Journeys A–F are each described with goal, path, success, and privacy/trust notes.
- Required public distinctions and the SCOTUS hard boundary appear as journey constraints, not optional footnotes.
- Consent never preselected is stated for action journeys.
- Deferred volunteer CRM features are explicitly excluded from journey success definitions.
- No journey requires public display of addresses or supporter identities.
- Document carries closed-gate banners and does not authorize implementation.

## Documentation-gate impact

This file is a required UX planning input for gate audits covering journeys, forms/consent alignment, accessibility of primary paths, and scope control. Gate remains CLOSED until the full documentation set is complete, audited PASS, and Steve authorizes implementation after Ernie’s recommendation. Completing this file alone does not open the gate and does not mean research or content is finished.

## Related documents

- `MOBILE_FIRST_REQUIREMENTS.md`
- `FORM_EXPERIENCE.md`
- `CONVERSION_WITHOUT_MANIPULATION.md`
- `ERROR_AND_CONFIRMATION_EXPERIENCE.md`
- `COUNTY_NETWORK_EXPERIENCE.md`
- `../08-forms/FORM_MASTER_SPECIFICATION.md`
- `../00-governance/SCOPE_BOUNDARIES.md`
- `../00-governance/PROJECT_CHARTER.md`
- `H:\citizens\MASTER_BUILD_PLAN.md` §11

### Planning notes — legal accuracy risks

Journey destinations that discuss Arkansas initiative, referendum, signature rules, or out-of-state case studies must not ship with unverified procedure as settled fact. Educational success for Journey A includes reaching legal-limits content that correctly separates opposition and lawful tools from any “overturn SCOTUS by state act alone” claim.

### Planning notes — privacy

Action journeys collect PII for organizing intake only. Public county network views show aggregates, not people. Street addresses are not public.

### Planning notes — accessibility

Each journey must be completable by keyboard, with labeled controls, visible focus, and useful errors, targeting WCAG 2.2 AA. Map-heavy county steps require text alternatives.

### Planning notes — future compatibility

Volunteer and leadership journeys collect fields that can later attach to a volunteer platform without requiring those deferred features at launch.

### Planning notes — public trust

Skeptics must be able to verify before pledging. Urgency language must not invent deadlines, petition qualification, or legal outcomes the project cannot substantiate.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
