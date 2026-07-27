```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# CTA Library Plan

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This plan catalogs intended calls to action. It is not final button microcopy locked for production and does not authorize implementation of forms or tracking.

## Purpose

Define the canonical CTA set, where each CTA may appear, what promise it makes, and which guardrails apply—so conversion paths cannot invent claims that Arkansas overturns *Citizens United* or that ballot qualification is guaranteed.

## Scope

- Canonical CTA list from the master plan, with planning intent and destination route families.
- Allowed contexts (landing section, drilldown, nav persistent action).
- Pairing rules (primary vs secondary).
- Consent and expectation notes for action CTAs.
- Prohibited CTA phrasings.

## Out of scope

- Final visual button styles.
- Form field schemas (later forms docs).
- Email/SMS automation sequences (deferred/launch-limited).
- Paid media CTA variants.

## Dependencies

- `MASTER_BUILD_PLAN.md` §8.3.
- `LANDING_PAGE_BLUEPRINT.md`, `AUDIENCE_PROFILES.md`, `MESSAGE_GUARDRAILS.md`.
- `PROVISIONAL_SITE_MAP.md` take-action cluster.
- Future forms and privacy docs.

## Decisions already made

### Canonical CTAs (planning names)

| CTA ID | Label (planning) | Destination family | Promise boundary |
|---|---|---|---|
| CTA-01 | Learn What Happened | `/citizens-united` | Education only |
| CTA-02 | See What the Court Decided | `/citizens-united/what-the-court-decided` | Holdings education |
| CTA-03 | Explore Arkansas Options | `/arkansas-options` | Options map; not nullification |
| CTA-04 | Ask Your Legislator to Act | `/take-action/contact-legislators` | Advocacy contact intake |
| CTA-05 | Take the Pledge | `/take-action/pledge` | Pledge intake; not legal guarantee |
| CTA-06 | Join the Citizen Network | `/take-action` or network entry | Organizing intake |
| CTA-07 | Volunteer in Your County | `/take-action/volunteer` | Volunteer intake |
| CTA-08 | Apply to Lead | `/take-action/lead` | Leadership interest |
| CTA-09 | Host a Town Hall | `/take-action/host-a-town-hall` | Host/interest intake |
| CTA-10 | Read the Source | `/research/*` or on-page sources | Verification |
| CTA-11 | See the Full Legal Explanation | topic deep pages / legal-limits | Qualified legal education |
| CTA-12 | Find Your County | `/counties` | Coverage navigation |
| CTA-13 | Help Build the 60,000 | network/pledge pairing | Aspirational organizing |

Persistent nav action planning label: **Join the Network** (maps to CTA-06 family).

### Pairing rules

- Educational pages: primary often CTA-01/02/10/11; secondary action CTA.
- Options pages: primary CTA-03 or pathway-specific; secondary must not imply overturn.
- Legal-limits page: primary CTA-11/10; secondary CTA-03 with accurate framing.
- Action pages: primary matching form; secondary Learn/Options for visitors who skipped education.

### Prohibited CTA phrasings (planning)

- “Overturn Citizens United in Arkansas” via state bill or state amendment alone.
- “Nullify the Supreme Court.”
- “Guarantee your initiative makes the ballot.”
- “Erase the ruling this session.”

### Legal accuracy risks

Action CTAs on pathway pages without adjacent qualifications; legislator CTAs that script unlawful asks.

### Privacy implications

Action CTAs imply data collection—must route through consent-capable forms when built.

### Accessibility implications

CTA labels must be unique and descriptive (“Take the Pledge” not “Submit” alone in planning inventory).

### Future compatibility implications

CTA IDs remain stable when visual design changes.

### Public trust implications

CTAs should not oversell launch tooling (no “open your volunteer shift board” at launch).

## Open questions

- Whether CTA-13 appears on landing only or also county pages.
- Default secondary CTA when page already is a form.
- Exact legislator CTA wording after legal review of suggested ask language.

## Required outputs

- CTA catalog with IDs and boundaries.
- Pairing and prohibition rules.
- Mapping notes to landing sections and nav.

## Acceptance criteria

- Master-plan CTA set represented.
- Prohibitions include hard-boundary violations.
- No implementation authorization; gate CLOSED; research/content not complete stated.

## Documentation-gate impact

CTA planning supports content-outline completeness. Does not open the gate. Gate remains CLOSED.

## Related documents

- `docs/03-content/LANDING_PAGE_BLUEPRINT.md`
- `docs/03-content/MASTER_CONTENT_MATRIX_SPEC.md`
- `docs/04-information-architecture/NAVIGATION_MODEL.md`
- `docs/01-vision/MESSAGE_GUARDRAILS.md`
- `docs/08-forms/README.md`

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
