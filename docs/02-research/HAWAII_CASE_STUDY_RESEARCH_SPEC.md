```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Hawaii Case Study Research Specification

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This specification plans how Hawaii-related materials will be researched. It does not present completed findings and does not authorize implementation.

## Purpose

Define research questions, source expectations, claim boundaries, and Arkansas-lesson constraints for a Hawaii case-study education track—so comparative storytelling cannot mutate into a claim that a state overturned *Citizens United* or that Arkansas can do so by statute or state constitutional amendment alone.

## Scope

- Research questions for Hawaii legislative, constitutional, ballot, or advocacy efforts commonly discussed in campaign-finance reform conversations (to be identified and verified during execution—not asserted here as findings).
- Required distinctions between Hawaii law outcomes and U.S. Supreme Court holdings.
- Deliverables for `/states/hawaii` and inputs to `/states/lessons-for-arkansas`.
- Citation and claims-register integration.

## Out of scope

- Final narrative copy for the Hawaii page.
- Treating Hawaii outcomes as Arkansas precedent.
- Exhaustive Hawaii election-law treatise beyond claims needed for the case study.
- Application embeds of Hawaii legislative video or scrapers.

## Dependencies

- `MASTER_RESEARCH_PLAN.md`, `SOURCE_HIERARCHY.md`, `CITATION_STANDARD.md`, `LEGAL_CLAIMS_REGISTER_SPEC.md`, `RESEARCH_COMPLETION_STANDARD.md`.
- `MESSAGE_GUARDRAILS.md`.
- `research/hawaii/`.
- Provisional routes `/states/hawaii`, `/states/lessons-for-arkansas`.

## Decisions already made

- Hawaii content is a **case study**, not a template that Arkansas can copy to nullify federal holdings.
- Every Hawaii claim needs jurisdiction labels and date context.
- Lessons for Arkansas must pass through the hard boundary: **Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone.**
- Advocacy characterizations of Hawaii events require T1/T2 corroboration before public settled phrasing.
- If research finds conflicting accounts, public copy must qualify or omit.

### Legal accuracy risks

Importing another state’s constitutional language as if it altered *Citizens United*; outdated bill statuses presented as enacted law; collapsing “state response” into “overturned the Court.”

### Privacy implications

Prefer institutional actors and public records; minimize private individual dossiers in research notes.

### Accessibility implications

Case-study pages should support plain-English summary plus deep timeline/source sections.

### Future compatibility implications

Claim IDs for Hawaii events should allow updates when litigation or legislation continues.

### Public trust implications

Comparative pages are high-scrutiny surfaces; overclaiming another state’s success will be checked by skeptical readers.

## Open questions

- Which specific Hawaii measures, opinions, or campaigns are in-scope for launch versus later expansion (selection during research execution with Steve approval).
- Depth of timeline versus thematic summary for launch.
- Whether side-by-side Arkansas comparison appears only on lessons page or also on Hawaii page.

## Required outputs

- Research question list (below).
- Claim-boundary rules and hard-boundary filter.
- Deliverable checklist mapping to provisional routes.
- Notes template fields for `research/hawaii/`.

## Acceptance criteria

- Spec forbids using Hawaii to teach state overturn of *Citizens United*.
- Questions and deliverables are substantive without fabricating findings.
- Status remains research-not-complete; gate CLOSED.

## Documentation-gate impact

Case-study research specs support content readiness for `/states/*` routes but do not open the documentation gate. Gate remains CLOSED.

## Related documents

- `docs/02-research/MONTANA_CASE_STUDY_RESEARCH_SPEC.md`
- `docs/02-research/CITIZENS_UNITED_RESEARCH_SPEC.md`
- `docs/03-content/DRILLDOWN_PAGE_TEMPLATE.md`
- `docs/04-information-architecture/PROVISIONAL_SITE_MAP.md`
- `research/hawaii/README.md`

---

## Research questions (execution list)

1. What Hawaii governmental or ballot actions are commonly cited in relation to campaign-finance regulation after *Citizens United*, and which of those citations survive T1/T2 checks?
2. What did those actions legally accomplish within Hawaii authority, and what did they not accomplish relative to federal constitutional holdings?
3. Were there court challenges, and what did courts hold (majority holdings vs. commentary)?
4. What timelines, actors, and official documents are required to tell an accurate story?
5. Which lessons are transferable to Arkansas education without implying Arkansas can overturn the Supreme Court by state statute or state amendment alone?
6. Which popular secondary claims about Hawaii should be rejected or heavily qualified?

## Claim boundaries

| Allowed (when sourced) | Forbidden |
|---|---|
| Describe Hawaii enactments, proposals, or cases accurately | Claim Hawaii overturned *Citizens United* |
| Describe limits encountered under federal law | Imply Arkansas inherits Hawaii outcomes automatically |
| Extract process or messaging lessons with qualifications | Use Hawaii as proof of state nullification power |

## Deliverables for later research execution

- Source packet index under `research/hawaii/`.
- Claims register rows in family “Hawaii case-study.”
- Draft outline compatible with drilldown template (not final copy).
- Inputs to lessons-for-Arkansas synthesis with mandatory hard-boundary paragraph planning.

## Notes template fields (planning)

`event_or_measure_name`, `dates`, `official_citations`, `court_actions`, `what_changed_in_state_law`, `what_did_not_change_federally`, `disputed_points`, `arkansas_lesson_candidates`, `rejected_popular_claims`.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
