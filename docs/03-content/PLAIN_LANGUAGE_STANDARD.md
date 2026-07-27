```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Plain Language Standard

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This standard guides future educational writing. It does not finalize public copy, complete research, or authorize implementation.

## Purpose

Ensure educational content is understandable to Arkansas residents at roughly a middle-school to early high-school reading level while preserving legal accuracy—especially when explaining *Citizens United* and the limits of state action relative to U.S. Supreme Court decisions.

## Scope

- Reading-level target and layering pattern (plain English → go deeper → sources).
- Word-choice and sentence rules for legal topics.
- Mandatory clarity pattern for the hard legal boundary.
- Glossary interaction rules.
- Review checks authors and reviewers will apply.

## Out of scope

- Automated readability scoring tooling setup.
- Final glossary definitions (see FAQ/glossary plan).
- Translation policy beyond noting English-first launch planning.
- UI component libraries for progressive disclosure.

## Dependencies

- `MASTER_BUILD_PLAN.md` §8.4.
- `DRILLDOWN_PAGE_TEMPLATE.md`, `FAQ_AND_GLOSSARY_PLAN.md`.
- `MESSAGE_GUARDRAILS.md`.
- Audience profiles.
- Research citation standard (plain language cannot orphan citations).

## Decisions already made

- Every complex page begins with **What this means in plain English**, then offers go-deeper and source paths.
- Short sentences preferred; one idea per sentence when explaining holdings or limits.
- Technical terms allowed when immediately explained or linked to glossary.
- Plain language must not “simplify” into falsehood. Prefer a precise short statement plus a limit sentence over a catchy inaccurate slogan.
- Required plain-language teaching for limits: **Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone.** Authors may add a second sentence explaining that federal pathways and state responses are different tools—without softening the first sentence into ambiguity.

### Legal accuracy risks

Replacing “independent expenditures” with vague “spend whatever they want” without distinctions; translating “state constitutional amendment” into “change the Supreme Court rule.”

### Privacy implications

Plain-language consent lines must still be specific about purpose and channel.

### Accessibility implications

Plain language supports cognitive accessibility; pair with structural headings and link clarity.

### Future compatibility implications

Layering pattern should survive addition of new deep pages.

### Public trust implications

People forgive complexity; they do not forgive being misled by oversimplification.

## Open questions

- Whether to publish numeric reading-level targets as internal QA gates.
- How to handle unavoidable Latinisms in case names (keep case name; explain in English).
- Glossary tooltip vs. separate glossary page behavior (UX later).

## Required outputs

- Author rules and anti-patterns.
- Layering pattern aligned to drilldown template.
- Hard-boundary plain-language requirement.

## Acceptance criteria

- Reading-level target stated.
- Accuracy-over-catchiness rule stated.
- Hard boundary has mandated plain teaching.
- Gate CLOSED; no implementation; research/content not complete.

## Documentation-gate impact

Plain-language planning supports content and accessibility readiness. Does not open the gate. Gate remains CLOSED.

## Related documents

- `docs/03-content/DRILLDOWN_PAGE_TEMPLATE.md`
- `docs/03-content/FAQ_AND_GLOSSARY_PLAN.md`
- `docs/01-vision/AUDIENCE_PROFILES.md`
- `docs/12-accessibility/README.md`

---

## Author rules (planning)

1. Lead with the reader’s question.
2. State the holding or rule; then state a limit or qualification.
3. Prefer concrete verbs; avoid stacked nominalizations.
4. Do not use metaphors that imply state erasure of federal holdings.
5. When using a term of art, define it on first use on that page.
6. Keep citations attached to factual sentences even in plain-English sections.
7. Put examples after rules, and label examples as examples.

## Anti-patterns

- Slogan compression that deletes the hard boundary.
- Fake friendliness that hides uncertainty (“everyone knows…”).
- Walls of undifferentiated legalese with no plain-English module.
- Footnote-only limits.

## Reviewer checks

- Can a Profile A reader answer “what changed / what did not change?”
- Does any sentence claim Arkansas overturns the Court by statute or state amendment alone?
- Are pathway types still distinct after simplification?

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
