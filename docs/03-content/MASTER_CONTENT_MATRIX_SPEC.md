```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Master Content Matrix Specification

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This file specifies the content matrix structure and required fields. It is not a fully populated matrix of final copy and does not authorize implementation.

## Purpose

Define how every eventual public page and major landing section will be inventoried—audience, user question, messages, citations, CTAs, review statuses—so content work cannot proceed as ad-hoc pages disconnected from research and guardrails.

## Scope

- Matrix field definitions (aligned to master plan §8.1).
- Row granularity rules (page vs. landing section).
- Status fields for draft, legal review, accessibility review, publication.
- Join keys to claim_ids, citation_ids, and provisional routes.
- Seed inventory of required rows from the provisional route tree and 25 landing sections (IDs only—not final copy).

## Out of scope

- Writing final headlines or body paragraphs in the matrix.
- CMS schema implementation.
- Declaring rows publication-ready.
- Admin-only interface copy beyond noting future admin surfaces remain out of public matrix until planned.

## Dependencies

- `MASTER_BUILD_PLAN.md` §8.
- Vision set (`MESSAGE_GUARDRAILS.md`, audiences, narrative).
- Research specs and completion standard.
- `LANDING_PAGE_BLUEPRINT.md`, `CTA_LIBRARY_PLAN.md`, `DRILLDOWN_PAGE_TEMPLATE.md`.
- `PROVISIONAL_SITE_MAP.md`.

## Decisions already made

### Required fields per row

| Field | Intent |
|---|---|
| `page_id` | Stable ID |
| `route_or_section` | Provisional path or `landing:#N-name` |
| `audience` | Primary audience profile code |
| `user_question` | Job-to-be-done question |
| `primary_message` | One-sentence planning message |
| `supporting_fact_slots` | Fact slots awaiting sourced claims |
| `required_claim_ids` | Joins to claims register |
| `required_citation_ids` | Joins to ledger |
| `main_cta` / `secondary_cta` | From CTA library plan |
| `related_pages` | Provisional routes |
| `content_owner` | Role owner |
| `draft_status` | not_started / outlined / drafted / revised |
| `legal_review_status` | not_started / in_review / passed / failed |
| `accessibility_review_status` | not_started / in_review / passed / failed |
| `publication_status` | blocked / eligible / published (published unused while gate closed) |
| `guardrail_notes` | Especially HARD_BOUNDARY |

### Granularity

- One matrix row per provisional public route in the site map.
- Additional rows for each of the 25 landing sections.
- FAQ entries may be sub-rows or linked FAQ plan IDs.

### Hard-boundary rows

Rows for `landing:#5-what-did-not-change`, `/arkansas-options/legal-limits`, and core FAQ items must include the teaching that Arkansas cannot directly overturn a U.S. Supreme Court decision via state legislation or a state constitutional amendment alone, with required claim/citation slots.

### Legal accuracy risks

Populating `primary_message` with nullification slogans; marking `legal_review_status` passed without L5 claims; orphan routes without rows.

### Privacy implications

Form-oriented rows must note consent and privacy link requirements in supporting slots.

### Accessibility implications

Each row eventually needs accessibility review before publication eligibility.

### Future compatibility implications

`page_id` stability allows additive educational pages without breaking joins.

### Public trust implications

Publication_status must remain blocked while research incomplete for claim-bearing rows.

## Open questions

- Matrix storage format for execution (Markdown tables vs. CSV under `docs/03-content/`).
- Whether county template rows are one generic `[county-slug]` row plus generation rules.
- Owner assignment conventions (Steve vs. content lead role naming).

## Required outputs

- Field specification (this document).
- Seed route/section ID list covering provisional tree + 25 landing sections.
- Rules tying publication_status to research completion standard.

## Acceptance criteria

- Fields match master plan intent.
- Seed inventory references full provisional route tree and 25 sections without final copy filler.
- Hard-boundary rows identified.
- No claim of content complete; gate CLOSED; implementation not authorized.

## Documentation-gate impact

A complete content outline/matrix is a gate artifact. This **spec** advances the outline system; a fully populated, review-passed matrix remains future work. Gate remains CLOSED.

## Related documents

- `docs/03-content/LANDING_PAGE_BLUEPRINT.md`
- `docs/03-content/CTA_LIBRARY_PLAN.md`
- `docs/03-content/CONTENT_REVIEW_WORKFLOW.md`
- `docs/04-information-architecture/PROVISIONAL_SITE_MAP.md`
- `docs/02-research/LEGAL_CLAIMS_REGISTER_SPEC.md`

---

## Seed inventory — landing sections

`landing:#01-hero` … `landing:#25-footer-legal-and-privacy-links` corresponding to the 25-section blueprint sequence (see `LANDING_PAGE_BLUEPRINT.md`).

## Seed inventory — provisional public routes

All routes listed in `PROVISIONAL_SITE_MAP.md`, including:

- `/` and `/citizens-united` plus eight child routes
- `/arkansas-options` plus eight child routes (including `/legal-limits`)
- `/states` plus three child routes
- `/arkansas-process` plus ten child routes
- `/take-action` plus six child routes
- `/counties` and `/counties/[county-slug]`
- `/research` plus five child routes
- `/about` plus five child routes
- `/privacy`, `/terms`, `/accessibility`

## Publication coupling rule

`publication_status` may become `eligible` only when required claims meet research L5 (or the row is non-claim / purely navigational and still passes guardrail and accessibility checks). While the documentation gate is CLOSED, no row may be treated as publicly published product content.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
