```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Success Metrics

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

Metrics here are planning targets and measurement categories. They are not live analytics results and do not authorize implementation of tracking code.

## Purpose

Define how the initiative will later judge whether education, trust, and organizing intake succeeded for Arkansas residents and the organizing team—without treating vanity traffic as proof of legal accuracy or treating signup volume as permission to overclaim.

## Scope

- Resident-success criteria derived from the master plan.
- Organizing-team success criteria for launch-scope admin capabilities.
- Content and research readiness metrics (documentation-phase).
- Future quantitative measurement categories (to be implemented only after gate authorization and privacy review).
- Anti-metrics: numbers that must not justify relaxing guardrails.

## Out of scope

- Installing analytics, pixels, or A/B platforms now.
- Setting paid-media KPIs or fundraising goals.
- Declaring launch success before research and content gates for public claims are met.
- Full volunteer-platform performance metrics (deferred scope).

## Dependencies

- `MASTER_BUILD_PLAN.md` §3.
- `WHY_HOW_WHAT.md`, `AUDIENCE_PROFILES.md`, `PUBLIC_TRUST_COMMITMENTS.md`.
- `docs/00-governance/DEFINITION_OF_DONE.md`.
- Future privacy and analytics planning under `docs/11-security-privacy/`.

## Decisions already made

- Qualitative resident success (understanding holdings, limits, options, and completing informed actions) outranks raw pageviews.
- Organizing success at launch is intake classification, county coverage visibility, consent tracking, and export—not shift scheduling or CRM sophistication.
- Research and citation completeness are success prerequisites for publishing claim-bearing pages.
- Metrics must never incentivize false “overturn” messaging for conversion lift.
- Documentation-phase success is measured by planning completeness and audit readiness, not by shipping UI.

### Legal accuracy risks

Optimizing for conversion on inaccurate slogans is a forbidden metric strategy. Any future funnel metric for options pages must include a quality check that legal-limits content was reachable and not obscured.

### Privacy implications

Quantitative behavioral metrics require privacy review, minimization, and consent where applicable. Planning forbids hidden tracking as a Phase 0 deliverable.

### Accessibility implications

Success includes task completion with keyboard and screen-reader paths; metrics categories should eventually include accessibility audit pass rates for launch routes.

### Future compatibility implications

Metric categories should survive addition of deferred volunteer tools without redefining launch success retroactively.

### Public trust implications

Publishing inflated impact statistics without sources harms trust. Metric reporting on the public site, if any, must meet citation standards.

## Open questions

- Which analytics vendor (if any) Steve will approve after privacy docs exist.
- Whether county coverage percentage is a public dashboard metric or admin-only at launch.
- Target thresholds for pledge and volunteer volumes (organizational decision; not set here as commitments).
- How to measure “understanding” beyond self-report (quiz, FAQ engagement, or qualitative review—undecided).

## Required outputs

- Tiered metric catalog: documentation-phase, launch educational quality, launch organizing intake, deferred.
- Explicit non-goals / anti-metrics.
- Mapping from resident success list (15 items) to measurable or reviewable signals.

## Acceptance criteria

- Resident and organizing success from the master plan are reflected.
- Anti-metrics forbid optimizing for unlawful claims.
- No assertion that tracking is implemented or that research is complete.
- Gate CLOSED; implementation not authorized.

## Documentation-gate impact

Clear success definitions support launch-acceptance planning later. This file does not open the documentation gate. Gate remains CLOSED.

## Related documents

- `MASTER_BUILD_PLAN.md` §3
- `docs/01-vision/WHY_HOW_WHAT.md`
- `docs/01-vision/PUBLIC_TRUST_COMMITMENTS.md`
- `docs/15-launch/README.md`
- `docs/00-governance/DEFINITION_OF_DONE.md`

---

## Documentation-phase metrics (current phase)

| Signal | Evidence type |
|---|---|
| Vision set exists and cross-linked | File presence + section completeness |
| Research plans and specs exist | `docs/02-research/` planning set |
| Content matrix spec and blueprints exist | `docs/03-content/` |
| Provisional route tree documented | `PROVISIONAL_SITE_MAP.md` |
| Guardrails include hard legal boundary | `MESSAGE_GUARDRAILS.md` |
| No application code introduced by Phase 0 docs work | Repository inspection |

## Resident success → reviewable signals (planning)

| # | Resident success (master plan) | Planning signal |
|---|---|---|
| 1–4 | Understand case, causes, holdings, consequences | Content coverage + citation readiness per topic |
| 5 | Drill-down education | IA drilldown pattern + matrix rows |
| 6–8 | Lawful options and process education | Options/process routes + verification checklist progress |
| 9–13 | Pledge, volunteer, lead, legislator contact, town hall | CTA library + forms planning (later phases) |
| 14 | Confirmation and next step | Forms/UX confirmation planning |
| 15 | Trust in data handling | Privacy docs + consent copy planning |

## Organizing-team success → launch-scope signals (planning)

- Review signups; distinguish supporter / pledge / volunteer / leader.
- View county coverage; identify leadership gaps.
- Export securely; track email/text consent.
- Preserve data model compatibility for deferred volunteer platform.
- Add educational pages later without rebuild (architecture planning).

## Anti-metrics (do not optimize for these)

- Click-through rate on headlines that imply state overturn of *Citizens United*.
- Signup volume obtained by omitting legal limits.
- Social shares of unsourced consequence claims.
- Speed of publishing over citation and review completion.

## Quantitative categories reserved for post-authorization design

Page engagement, form completion rates, county coverage counts, consent rates, accessibility defect density, citation coverage percentage per published page—each requires privacy, analytics, and implementation authorization before collection.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
