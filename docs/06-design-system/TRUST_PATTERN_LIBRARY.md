# Trust Pattern Library

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 design/content-adjacent pattern library for trust UI. Patterns are planning specs, not coded widgets. Does not claim legal research complete; patterns assume a future citation and legal-review system before public claim publication.

## Purpose

Standardize how the site shows verifiability, qualifications, corrections posture, funding and canvasser commitments, privacy respect, and the hard legal boundary—so public trust is a designed system, not an afterthought.

## Scope

- Reusable trust patterns and when to use them
- Required appearances near legal claims and CTAs
- Funding, canvasser, privacy, and corrections patterns
- Explicit anti-patterns that fake trust

## Out of scope

- Final citation stylesheet implementation
- Completing the research ledger or approving claims
- Deferred CRM “trust scores” for volunteers (not launch-authorized)
- Impersonating government seals or court certification marks

## Dependencies

- `COMPONENT_INVENTORY.md`, `VISUAL_DIRECTION.md`
- `../05-user-experience/CONVERSION_WITHOUT_MANIPULATION.md`, `USER_JOURNEYS.md`
- `../02-research/` citation and claims plans (planned)
- `../00-governance/PROJECT_CHARTER.md`
- `../07-data/PUBLIC_PRIVATE_DATA_BOUNDARY.md`

## Decisions already made

- Material public claims require primary or authoritative sources and legal-review discipline before publication; UI patterns must support that workflow, not replace it.
- Every major claim cluster should expose: source affordance, last-verified date when available, and path to deeper explanation.
- Legal-limits clarification that Arkansas cannot overturn a U.S. Supreme Court decision by state legislation or state constitutional amendment alone must appear as an explicit pattern on relevant journeys—not only in footer fine print.
- No-paid-canvasser and funding-principles statements are first-class trust patterns on About and relevant action contexts.
- Privacy summary pattern appears near forms; full policy linked.
- Public pages never use “trusted neighbors near you” patterns that reveal addresses.
- Consent pattern: separate channels, never preselected.
- Fake trust badges (“FEC certified,” “Court approved messaging”) are prohibited.

## Open questions

- Exact last-verified date format and timezone display.
- Corrections policy URL slug and ownership workflow.
- How aggressively inline citations appear on mobile before collapsing into source cards.

## Required outputs

### Pattern catalog

| Pattern ID | Name | Use when |
|---|---|---|
| TP-01 | Last verified date | Claim or source card has completed review |
| TP-02 | Source type chip | Distinguishing primary vs analysis vs advocacy |
| TP-03 | Direct source link | “Read the source” |
| TP-04 | Legal disclaimer / limits box | State vs federal power boundaries |
| TP-05 | Qualification callout | “This does not mean…” |
| TP-06 | Corrections policy link | About/footer and high-stakes pages |
| TP-07 | Funding principles statement | About + fundraising-adjacent contexts |
| TP-08 | No-paid-canvasser statement | Volunteer/leadership contexts |
| TP-09 | Privacy summary near forms | All intake forms |
| TP-10 | Contact path | Accountability |
| TP-11 | Required distinctions panel | Opposition vs state tools vs federal reform vs AR legislative vs initiative/referendum |
| TP-12 | Aggregate-only social proof | County/network progress without identities |

### Hard boundary pattern (TP-04 content rule)

The pattern must teach, in plain language, that state legislation or a state constitutional amendment alone cannot overturn a U.S. Supreme Court decision. Advocacy and education may still oppose effects and pursue lawful tools—those remain distinct.

### Form-adjacent trust

- Privacy summary + link to `/privacy`
- Consent controls with clear purpose text
- No public listing promise unless a separate, explicit, opt-in public directory is ever approved later (not in launch scope)

### Anti-patterns

| Anti-pattern | Problem |
|---|---|
| Unsourced “studies show” callout | Undermines Journey F |
| Verified checkmark without process | Fake authority |
| Prechecked “I agree to everything” | Consent violation |
| Public address teaser map pins | Privacy violation |
| Countdown to “law changes forever” | Manipulation + accuracy risk |

## Acceptance criteria

- Catalog IDs TP-01–TP-12 documented with use conditions.
- Hard boundary and no-public-address rules included.
- Consent never preselected included.
- Research completeness not claimed; patterns await real citations.
- Gate closed.

## Documentation-gate impact

Critical for content, UX, legal-claims readiness, and design audits. Patterns without a populated claims register still leave the gate closed. Implementation not authorized.

## Related documents

- `COMPONENT_INVENTORY.md`
- `../05-user-experience/USER_JOURNEYS.md`
- `../02-research/README.md`
- `../00-governance/PROJECT_CHARTER.md`
- `../08-forms/CONSENT_LANGUAGE_PLAN.md`

### Planning notes — legal accuracy risks

Trust UI can launder bad claims if badges outrun sources. Process first, chrome second.

### Planning notes — privacy

TP-12 aggregates only; never addresses.

### Planning notes — accessibility

Source links need clear names; chips not color-only; limits boxes readable by screen readers as regions.

### Planning notes — future compatibility

Source-type taxonomy should match research hierarchy tiers for later tooling.

### Planning notes — public trust

This library is the visual expression of the charter’s accuracy and privacy commitments.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
