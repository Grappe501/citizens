# Analytics Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 analytics posture plan. Privacy-first. Does not select a final analytics vendor and does not authorize embedding trackers while the documentation gate is CLOSED.

## Purpose

Define what the project may measure at launch, what it must not measure, how analytics relates to consent and privacy commitments, and how environment separation prevents preview pollution—so later ADRs can choose an implementation approach (including first-party-only or no behavioral tracker) without contradicting the charter.

## Scope

- Launch measurement goals (content usefulness, funnel health, reliability)
- Allowed vs disallowed data for analytics
- Consent interaction rules for non-essential tracking
- Environment tagging and admin-exclusion principles
- Relationship to server/edge logs versus marketing analytics

## Out of scope

- Selecting Google Analytics, Plausible, or any other vendor as final
- Implementing tags, pixels, or session replay
- Using analytics as a substitute for private intake CRM features
- Cross-site advertising audiences or resale of visitor data

## Dependencies

- `PROJECT_CHARTER.md` privacy commitments
- `docs/11-security-privacy/PRIVACY_MODEL.md`
- `docs/11-security-privacy/CONSENT_AND_COMMUNICATION_RULES.md`
- `ENVIRONMENT_MODEL.md`, `ERROR_HANDLING.md`
- Content and UX plans as authored under `docs/03`–`docs/05`

## Decisions already made

1. Privacy minimization applies to analytics as well as forms.
2. Private supporter intake fields are not analytics dimensions by default.
3. Consent for email/text/phone is separate from any analytics consent model.
4. Preview/local traffic must not be treated as production audience metrics when analytics exist.
5. Accessibility and legal accuracy outrank vanity metrics; analytics must not drive unverified claim publishing.
6. No paid-canvasser or out-of-state money solicitation flows that contradict published principles—analytics must not optimize for those excluded flows.

## Open questions

1. Does Steve want launch-week analytics limited to privacy-preserving aggregate page counts, or also funnel events for intake starts/completions?
2. Will a cookie/consent banner be required under the chosen analytics approach, or will the project prefer cookieless first-party metrics?
3. Should admin routes be globally excluded from product analytics?
4. What retention window applies to raw analytics events versus aggregate reports?

## Required outputs

### Measurement goals (launch)

| Goal | Example signals (planning) | Notes |
|---|---|---|
| Content reach | Views on education routes, source library usage | Prefer aggregates |
| Intake health | Start vs complete rates per form type | No free-text payloads |
| Reliability | Error rates, deploy success | May come from ops logs |
| Accessibility ops | Manual/automated a11y defect counts in reports | Not a public tracker |

### Disallowed analytics practices at launch

- Storing full form submissions in analytics tools
- Capturing precise location beyond coarse, consented needs
- Session replay of admin screens showing PII
- Fingerprinting to bypass consent
- Building advertising remarketing audiences from Citizens traffic

### Decision options (framework only; not selected)

1. **No behavioral third-party analytics** — rely on hosting logs + manual reports.
2. **Privacy-oriented first-party analytics** — aggregate events, minimal identity.
3. **Conventional analytics with strict config** — only if ADR proves consent, retention, and PII controls.

Selection requires an ADR scored against privacy model and stack framework.

## Acceptance criteria

- Allowed/disallowed lists are explicit
- Consent separation from communications consent is clear
- Environment separation is required when analytics exist
- No vendor is named as final
- Plan supports gate privacy and security audits

## Documentation-gate impact

Analytics posture is a technical and privacy gate input. Embedding trackers before PASS and Steve authorization is prohibited.

## Related documents

- `docs/11-security-privacy/PRIVACY_MODEL.md`
- `docs/11-security-privacy/CONSENT_AND_COMMUNICATION_RULES.md`
- `STACK_DECISION_FRAMEWORK.md`
- `docs/15-launch/POST_LAUNCH_OBSERVATION_PLAN.md`
- `docs/13-testing/SECURITY_TESTS.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
