# Conversion Without Manipulation

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 UX ethics and conversion-pattern planning. Does not authorize experiments, analytics implementations, or UI code. Does not claim research complete. Gate remains closed.

## Purpose

Define how the site may invite action—join, pledge, volunteer, lead, host, contact legislators—without dark patterns, fake urgency, preselected consent, or pressure that undermines public trust and legal accuracy.

## Scope

- Allowed conversion patterns aligned with education-first journeys
- Prohibited manipulative patterns
- CTA hierarchy and coexistence with citation/verification exits
- Metrics that may be planned later without authorizing surveillance-heavy tactics
- Alignment with charter privacy, accuracy, and citizen-powered commitments

## Out of scope

- Implementing A/B testing tooling or growth hacks
- Deferred CRM nurture automation and peer-to-peer pressure features (not launch-authorized)
- Fundraising conversion funnels that contradict no-out-of-state-money published principles
- Any pattern that hides the SCOTUS hard boundary or required public distinctions

## Dependencies

- `USER_JOURNEYS.md`, `FORM_EXPERIENCE.md`, `ERROR_AND_CONFIRMATION_EXPERIENCE.md`
- `../01-vision/` message guardrails (planned)
- `../03-content/CTA_LIBRARY.md` (planned)
- `../00-governance/PROJECT_CHARTER.md`
- `../06-design-system/TRUST_PATTERN_LIBRARY.md`

## Decisions already made

- Education and source verification must remain reachable without forced pledge walls.
- Consent controls are never preselected; “by submitting you agree to texts” buried only in fine print without a control is prohibited.
- CTAs may be persistent and clear; they may not interrupt reading with unavoidable full-screen traps before the first content paint as a default pattern.
- Urgency must be factual (e.g., real organizing milestones when verified) and must not invent legal deadlines or petition qualification the project cannot document.
- Public social proof uses aggregates (county counts, statewide goals like the 60,000-network aspiration) without exposing private identities or addresses.
- Declining optional communications must not shame the user or block core submissions where consent is optional.
- Launch software does not include manipulative CRM sequences; deferred volunteer platform automation is not launch-authorized.

## Open questions

- Whether a soft, dismissible “Continue learning or take action” chooser appears after major educational chapters.
- How often county aggregate counters update publicly without implying live surveillance of individuals.
- Exact CTA label set from the content CTA library after plain-language review.

## Required outputs

### Allowed patterns

| Pattern | Why it is allowed |
|---|---|
| Clear primary CTA after a complete idea | Respects learning before asking |
| Secondary “Read the source” always visible near claims | Builds trust; supports Journey F |
| Progressive forms with honest time expectation | Reduces abandonment without tricks |
| Aggregate progress toward network goals | Motivates without doxxing |
| Explicit next steps after submit | Sets real expectations |
| Plain distinction of strategies | Prevents false hope / false claims |

### Prohibited patterns

| Pattern | Why prohibited |
|---|---|
| Prechecked consent or dual-purpose hidden opt-ins | Violates charter; erodes trust; legal/SMS risk |
| Countdown timers to false deadlines | Manipulative; accuracy risk |
| “Only 3 spots left in your county” without a real constrained program | Fake scarcity |
| Blocking source links behind signup | Anti-skeptic; anti-trust |
| Confirmshaming (“No, I don’t care about democracy”) | Manipulative |
| Public leaderboards of named neighbors with contact info | Privacy violation; no public addresses/identities |
| Forced share to Facebook before submit | Coercive; privacy risk |
| Guaranteed legal outcome language in CTAs | Legal accuracy risk |
| Instant “You are the county leader” automation | False status; leadership is reviewed |

### CTA coexistence rules

```text
Claim + citation affordance
      ↓
Plain-language meaning
      ↓
Optional deeper education
      ↓
Action CTA (Join / Pledge / Volunteer / Lead)
```

Action CTAs may appear in headers and closing sections; they must not replace or visually crush legal-limits clarifications on pages whose job is accurate limits education.

### Measurement without manipulation (planning)

Future analytics may track starts/completions and abandonment by stage. They must not authorize invasive session replay of form fields with PII, nor dark-pattern optimization that violates this document. Exact tooling awaits technical ADRs.

## Acceptance criteria

- Allowed and prohibited pattern lists are specific enough to audit landing and form designs later.
- Consent-never-preselected and no-public-address rules are restated as conversion constraints.
- Deferred automation features are excluded from launch conversion design.
- Gate closed; implementation not authorized.

## Documentation-gate impact

Feeds content, UX, privacy, and ethics-related audit questions. Does not by itself complete the documentation gate. Gate remains CLOSED.

## Related documents

- `USER_JOURNEYS.md`
- `FORM_EXPERIENCE.md`
- `../06-design-system/TRUST_PATTERN_LIBRARY.md`
- `../08-forms/CONSENT_LANGUAGE_PLAN.md`
- `../00-governance/PROJECT_CHARTER.md`
- `../03-content/README.md`

### Planning notes — legal accuracy risks

Conversion copy is a common place overclaims appear (“End Citizens United in Arkansas with one click”). Button and headline language must pass the same distinctions as body copy.

### Planning notes — privacy

Social proof and referral ideas must not publish addresses or unconsented names.

### Planning notes — accessibility

Urgent visual treatments must not rely on color alone or seizure-risk flashing.

### Planning notes — future compatibility

Honest intake now beats bait-and-switch into a future CRM the user never agreed to; consent purposes must stay separable when automation arrives later (still deferred).

### Planning notes — public trust

Citizens succeeds if skeptical reporters and lawyers can use Journey F without feeling funneled. Trust is the conversion strategy.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
