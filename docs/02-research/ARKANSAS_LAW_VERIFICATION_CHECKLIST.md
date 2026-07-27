```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Arkansas Law Verification Checklist

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This checklist is a verification **plan**. Checking a box in future execution is required before settled-fact publication; this document itself does not verify Arkansas law and does not authorize implementation.

## Purpose

List the Arkansas legal and procedural topics that must be researched against current official sources before the site can publish settled process claims—while keeping pathway education distinct from any claim that Arkansas can overturn *Citizens United* by state legislation or state constitutional amendment alone.

## Scope

- Checklist domains: constitution, statutes, initiative, referendum, signatures, timelines, county distribution, petition review, ballot certification, recent law changes, legislative options framing, and meta-limits.
- Per-item fields: question, required source types, verification status vocabulary, dependent provisional routes.
- Rules for partial verification and qualified publication.
- Explicit hard-boundary checklist item.

## Out of scope

- Completed answers to checklist questions.
- Drafting final `/arkansas-process` copy in this file.
- Election-administration advice to petition sponsors beyond education planning.
- Application wizards that “qualify” petitions.

## Dependencies

- `MASTER_RESEARCH_PLAN.md`, `SOURCE_HIERARCHY.md`, `CITATION_STANDARD.md`, `RESEARCH_COMPLETION_STANDARD.md`.
- `docs/01-vision/MESSAGE_GUARDRAILS.md`.
- Provisional routes under `/arkansas-options/*` and `/arkansas-process/*`.
- `research/arkansas/`.

## Decisions already made

- Unverified Arkansas procedural statements must not be published as settled fact.
- Each checklist item uses statuses: `not_started`, `in_progress`, `sourced_pending_review`, `verified_current`, `failed_or_unclear`, `not_applicable`.
- Items in `failed_or_unclear` or `not_started` cannot support `approved_for_publication` claims that assert settled procedure.
- **Hard boundary item is mandatory:** confirm educational basis that Arkansas cannot directly overturn a U.S. Supreme Court decision via state legislation or a state constitutional amendment alone; ensure no process page implies otherwise.
- Recent-law-changes item requires session-aware re-check planning after legislative activity.

### Legal accuracy risks

Publishing signature thresholds, geographic distribution rules, or timelines from memory or from outdated secondary guides; implying a state amendment reverses federal holdings; confusing statutory initiative with constitutional amendment tracks.

### Privacy implications

Checklist execution may reference public election filings; avoid collecting voter personal data into research notes.

### Accessibility implications

Process education must remain plain-language capable once verified; do not plan tables that only experts can parse without summaries.

### Future compatibility implications

Checklist IDs should map to content matrix rows and claim IDs for re-audit after law changes.

### Public trust implications

Showing “as of [retrieval date]” on process pages (future content) is preferred over false permanence.

## Open questions

- Official primary portals Steve prefers for Arkansas constitution, code, and election division publications.
- Whether county-distribution rules need county-by-county examples at launch or statewide rule statements only.
- Threshold for “recent” in recent-law-changes monitoring.

## Required outputs

- Enumerated checklist with IDs, dependent routes, and status vocabulary.
- Publication rule tying statuses to claims register.
- Hard-boundary item and anti-nullification note.

## Acceptance criteria

- Checklist covers master-plan Arkansas process cluster topics plus options legal-limits.
- Statuses and fail-closed publication rule present.
- No item marked verified in this planning file.
- Gate CLOSED; no implementation authorization.

## Documentation-gate impact

Arkansas verification planning is required for safe process content. Completing this checklist document is not the same as completing verification. Gate remains CLOSED.

## Related documents

- `docs/02-research/MASTER_RESEARCH_PLAN.md`
- `docs/02-research/LEGAL_CLAIMS_REGISTER_SPEC.md`
- `docs/04-information-architecture/PROVISIONAL_SITE_MAP.md`
- `docs/03-content/MASTER_CONTENT_MATRIX_SPEC.md`
- `research/arkansas/README.md`

---

## Status vocabulary

| Status | Meaning |
|---|---|
| `not_started` | No adequate T1 retrieval recorded |
| `in_progress` | Sources being located |
| `sourced_pending_review` | Materials retrieved; review incomplete |
| `verified_current` | Reviewer accepted against retrieval date |
| `failed_or_unclear` | Conflict or insufficient authority |
| `not_applicable` | Topic excluded from launch claims |

## Checklist items

| ID | Topic / question to verify | Dependent provisional routes | Status (Phase 0) |
|---|---|---|---|
| AR-00 | Meta-limit: state statute or state constitutional amendment alone does not overturn a U.S. Supreme Court decision; educational authorities and framing for `/legal-limits` | `/arkansas-options/legal-limits`, FAQ, landing §5 | `not_started` |
| AR-01 | Arkansas constitutional provisions relevant to legislation and direct democracy (identify operative articles/sections) | `/arkansas-options/state-constitutional-options`, `/arkansas-process/constitutional-amendment` | `not_started` |
| AR-02 | Statutory initiative authority and limits | `/arkansas-process/statutory-initiative`, `/arkansas-options/initiative` | `not_started` |
| AR-03 | Constitutional amendment initiative path (state constitution changes—not federal holding erasure) | `/arkansas-process/constitutional-amendment` | `not_started` |
| AR-04 | Referendum against state legislation—scope and limits | `/arkansas-process/referendum`, `/arkansas-options/referendum` | `not_started` |
| AR-05 | Signature quantity rules | `/arkansas-process/signature-rules` | `not_started` |
| AR-06 | Geographic / county distribution rules | `/arkansas-process/county-distribution` | `not_started` |
| AR-07 | Timeline and election-cycle constraints | `/arkansas-process/timeline` | `not_started` |
| AR-08 | Petition form, circulation, and review rules | `/arkansas-process/petition-review` | `not_started` |
| AR-09 | Ballot certification steps and actors | `/arkansas-process/ballot-certification` | `not_started` |
| AR-10 | Recent legislative or administrative changes affecting the above | `/arkansas-process/recent-law-changes` | `not_started` |
| AR-11 | Legislative-path options that are lawful advocacy targets without nullification claims | `/arkansas-options/legislative-path` | `not_started` |
| AR-12 | How Arkansas actors participate in federal amendment or Article V discussions (descriptive, qualified) | `/arkansas-options/federal-amendment-path`, `/arkansas-options/article-v` | `not_started` |
| AR-13 | Overview page accuracy dependencies (rollup of AR-00–AR-12 as needed) | `/arkansas-options/overview`, `/arkansas-process/initiative-overview` | `not_started` |

## Publication rule

A content matrix row that asserts settled Arkansas procedure may move to publication eligibility only when every checklist ID it depends on is `verified_current` (or the row is rewritten to qualified/non-settled language and approved as such). AR-00 must never be contradicted by any published row.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
