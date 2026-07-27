```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Montana Case Study Research Specification

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This specification plans how Montana-related materials will be researched. It does not present completed findings and does not authorize implementation.

## Purpose

Define research questions, source expectations, claim boundaries, and Arkansas-lesson constraints for a Montana case-study education track—ensuring comparative content remains accurate and never teaches that a state can overturn *Citizens United* through state legislation or a state constitutional amendment alone.

## Scope

- Research questions for Montana campaign-finance constitutional provisions, statutes, ballot measures, and related litigation commonly discussed after *Citizens United* (identification and verification during execution—not asserted as findings here).
- Distinguishing Montana state-law effects from U.S. Supreme Court authority.
- Deliverables for `/states/montana` and inputs to `/states/lessons-for-arkansas`.
- Integration with citation ledger and claims register.

## Out of scope

- Final Montana page copy.
- Treating Montana doctrine as controlling Arkansas law.
- Full Montana code digest beyond case-study needs.
- Implementation of interactive state-comparison tools.

## Dependencies

- `MASTER_RESEARCH_PLAN.md`, `SOURCE_HIERARCHY.md`, `CITATION_STANDARD.md`, `LEGAL_CLAIMS_REGISTER_SPEC.md`, `RESEARCH_COMPLETION_STANDARD.md`.
- `HAWAII_CASE_STUDY_RESEARCH_SPEC.md` (parallel method).
- `MESSAGE_GUARDRAILS.md`.
- `research/montana/`.
- Provisional routes `/states/montana`, `/states/lessons-for-arkansas`.

## Decisions already made

- Montana content is a **case study** with strict jurisdiction labeling.
- Federal court decisions affecting Montana rules must be cited as federal authority, not as Montana “overturning” *Citizens United*.
- Lessons for Arkansas must restate the hard boundary: **Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone.**
- Popular slogans about Montana require T1/T2 corroboration or rejection.
- Parallel structure with Hawaii research aids lessons-page synthesis without false equivalence.

### Legal accuracy risks

Confusing state constitutional speech/campaign provisions with power to revise U.S. Supreme Court holdings; omitting later federal decisions that limited state rules; date-stripping narratives.

### Privacy implications

Use public official and institutional sources; avoid private-person dossiers.

### Accessibility implications

Plan summary-plus-deep-structure consistent with drilldown template.

### Future compatibility implications

Montana claim IDs must support post-launch updates if law or litigation changes.

### Public trust implications

Montana is frequently oversimplified in national discourse; the research method must prefer primary materials over viral summaries.

## Open questions

- Launch-scope selection of Montana episodes (Steve approval during execution).
- How much pre-*Citizens United* Montana history is required for coherent education.
- Whether lessons page treats Hawaii and Montana in one synthesis or sequenced sections only (IA provisional allows either content structure).

## Required outputs

- Research question list.
- Claim-boundary table including hard-boundary filter.
- Deliverable checklist and notes template.
- Explicit anti-nullification constraint for Arkansas lessons.

## Acceptance criteria

- Spec prohibits teaching state overturn of *Citizens United* via Montana story.
- No fabricated findings presented as complete research.
- Gate CLOSED; implementation not authorized.

## Documentation-gate impact

Advances case-study readiness for provisional `/states/*` routes. Does not open the documentation gate. Gate remains CLOSED.

## Related documents

- `docs/02-research/HAWAII_CASE_STUDY_RESEARCH_SPEC.md`
- `docs/02-research/CITIZENS_UNITED_RESEARCH_SPEC.md`
- `docs/03-content/LANDING_PAGE_BLUEPRINT.md` (sections 8–9)
- `docs/04-information-architecture/PROVISIONAL_SITE_MAP.md`
- `research/montana/README.md`

---

## Research questions (execution list)

1. Which Montana constitutional provisions, statutes, or ballot measures are essential to an accurate post-*Citizens United* case study, per T1 sources?
2. What litigation touched those rules, and what did courts hold?
3. What changed in Montana law as a matter of state authority, and what remained constrained by federal holdings?
4. Which secondary narratives are overstated relative to primary sources?
5. What process, disclosure, or organizing lessons transfer to Arkansas education without implying Arkansas can overturn the Supreme Court by state statute or state amendment alone?
6. What must the lessons page warn readers not to infer?

## Claim boundaries

| Allowed (when sourced) | Forbidden |
|---|---|
| Accurate description of Montana provisions and cases | “Montana overturned *Citizens United*” |
| Description of federal constraints on state rules | Arkansas-automatic transplant of Montana text as federal fix |
| Qualified lessons for Arkansas options education | Using Montana to justify nullification messaging |

## Deliverables for later research execution

- Source packet index under `research/montana/`.
- Claims register rows in family “Montana case-study.”
- Drilldown-compatible outline (planning, not final copy).
- Lessons-for-Arkansas inputs with mandatory hard-boundary alignment.

## Notes template fields (planning)

`provision_or_measure`, `dates`, `official_citations`, `litigation_history`, `state_law_effect`, `federal_constraint`, `disputed_points`, `arkansas_lesson_candidates`, `rejected_popular_claims`.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
