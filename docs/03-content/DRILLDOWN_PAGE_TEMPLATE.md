```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Drilldown Page Template

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This template plans the structure of educational drill-down pages. It is not final copy for any topic and does not authorize implementation.

## Purpose

Provide a repeatable content structure for topic pages under `/citizens-united/*`, `/arkansas-options/*`, `/arkansas-process/*`, `/states/*`, and related educational routes so visitors move from plain English to sources to action without losing legal qualifications.

## Scope

- Standard section order for drill-down pages.
- Required modules: plain English, why it matters, key facts, go deeper, read the law/opinion, timeline (when applicable), related pages, CTA.
- Guardrail slots including hard-boundary callouts where pathway pages could be misread.
- Mapping to IA drilldown pattern and citation standard.

## Out of scope

- Filled templates for every route.
- Visual design or component APIs.
- Interactive quizzes or progressive disclosure engineering.
- Publishing any page.

## Dependencies

- `docs/04-information-architecture/DRILLDOWN_PATTERN.md`.
- `PLAIN_LANGUAGE_STANDARD.md`, `CTA_LIBRARY_PLAN.md`, `MASTER_CONTENT_MATRIX_SPEC.md`.
- Research specs per topic family.
- `MESSAGE_GUARDRAILS.md`.

## Decisions already made

### Standard section order (planning)

1. Title and one-sentence scope.
2. **What this means in plain English**
3. Why this matters
4. Key facts (each fact slot tied to claim_ids)
5. What this does **not** mean / common misunderstandings (required on pathway and holding pages)
6. Go deeper (subtopics / child links)
7. Read the law / read the court decision / read official process sources
8. Timeline (optional module)
9. Related pages
10. Primary CTA + secondary CTA
11. Sources block (citation_ids)

### Pathway-page extra requirement

For Arkansas options/process pages, section 5 must not merely list myths; it must prevent nullification readings. Where relevant, include or link the teaching that **Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone.**

### Case-study extra requirement

Hawaii/Montana pages must label jurisdiction and include “lessons / non-lessons for Arkansas.”

### Legal accuracy risks

Skipping section 5 on pathway pages; putting advocacy CTAs above sources on holding pages in a way that crowds out qualifications; timeline modules that invent dates.

### Privacy implications

CTAs that open forms must reference privacy expectations in microcopy planning.

### Accessibility implications

Template assumes heading hierarchy H1 then H2 modules; avoid reliance on color alone for “warning” qualifications—use clear prose headings.

### Future compatibility implications

Optional modules (timeline, quote pull) can attach without renumbering core modules 1–11.

### Public trust implications

Sources block is mandatory for claim-bearing pages at publication eligibility—not decorative.

## Open questions

- Whether “Read the law” is in-page excerpts plus links or links-only at launch.
- Maximum page length before splitting into child routes.
- Standard placement of last-reviewed / as-of date lines.

## Required outputs

- Template outline usable by authors.
- Required vs optional modules table.
- Hard-boundary integration rule for pathway pages.

## Acceptance criteria

- Template matches IA drilldown pattern intent.
- Plain-English module mandatory.
- Hard-boundary rule present for pathway pages.
- No final topic copy; gate CLOSED; implementation not authorized.

## Documentation-gate impact

Supports consistent content outline quality across routes. Does not open the documentation gate. Gate remains CLOSED.

## Related documents

- `docs/04-information-architecture/DRILLDOWN_PATTERN.md`
- `docs/03-content/PLAIN_LANGUAGE_STANDARD.md`
- `docs/02-research/CITATION_STANDARD.md`
- `docs/03-content/CONTENT_REVIEW_WORKFLOW.md`

---

## Required vs optional modules

| Module | Required? |
|---|---|
| Plain English | Required |
| Why it matters | Required |
| Key facts | Required on claim-bearing pages |
| What this does not mean | Required on holdings, options, process, case studies |
| Go deeper | Required if child routes exist |
| Read sources | Required on claim-bearing pages |
| Timeline | Optional |
| Related pages | Required |
| CTAs | Required (educational pages may use “Read the Source” as primary) |
| Sources block | Required on claim-bearing pages |

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
