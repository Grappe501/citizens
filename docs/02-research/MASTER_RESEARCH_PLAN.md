```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Master Research Plan

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This is a research **plan**. It does not record completed legal findings, does not verify Arkansas law, and does not authorize application implementation.

## Purpose

Define how the project will investigate *Citizens United*, federal and state response pathways, Arkansas initiative/referendum and related process rules, and Hawaii/Montana case studies—so that future sourced ledgers under `research/` and public educational claims stay disciplined, citable, and reviewable.

## Scope

- Research workstreams, sequencing, and owners (Ernie direction / Burt file ops / Steve decisions).
- Relationship between `docs/02-research/` specs and `research/` source staging.
- Claim lifecycle from hypothesis → register entry → sourced draft → review → publish eligibility.
- Cross-cutting rules for qualifications, negative findings, and update cadence.
- Explicit hard-boundary research requirement for legal-limits education.

## Out of scope

- Downloading or scraping case law in this planning document.
- Final legal memoranda or attorney work product.
- Populating the citation ledger with finished verified rows (that is later research execution).
- Building citation UI or search features.

## Dependencies

- `SOURCE_HIERARCHY.md`, `CITATION_STANDARD.md`, `LEGAL_CLAIMS_REGISTER_SPEC.md`, `RESEARCH_COMPLETION_STANDARD.md`.
- Jurisdiction checklists/specs: Arkansas, Hawaii, Montana, Citizens United.
- `docs/01-vision/MESSAGE_GUARDRAILS.md`.
- `research/README.md` and ledger folder conventions.
- `docs/00-governance/DOCUMENTATION_GATE.md`.

## Decisions already made

- Research planning lives in `docs/02-research/`; source files and ledgers stage under `H:\citizens\research/`.
- Public claims require primary or authoritative sources per hierarchy; advocacy sources cannot establish Court holdings.
- **Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone.** Research must affirmatively support educational content that teaches this limit; it must not search for rhetorical workarounds that restate nullification as fact.
- Unverified Arkansas procedural statements must not be published as settled fact.
- Hawaii and Montana are case studies with their own research specs, not proof of state power to overturn the Court.
- Research completion is gated by `RESEARCH_COMPLETION_STANDARD.md`, not by calendar pressure.

### Legal accuracy risks

Mixing advocacy summaries with holdings; outdated Arkansas process pages; over-reading state court or legislative actions as federal constitutional reversal. Mitigate with hierarchy, claims register, and dual review for claim-bearing pages.

### Privacy implications

Researcher notes must not store unnecessary personal data about private individuals; legislator contact research should use public official information practices.

### Accessibility implications

Research outputs feeding the site must support plain-language summaries plus primary-source links so accessibility of understanding is not sacrificed for density.

### Future compatibility implications

Ledgers and claim IDs should remain stable as new cases, statutes, or ballot measures appear.

### Public trust implications

Publishing before completion standards are met destroys trust. The plan privileges honesty about incomplete verification.

## Open questions

- Which licensed databases or free official reporters Steve authorizes for primary retrieval.
- Attorney-of-record or external legal reviewer identity for pre-publish review (Steve decision).
- Cadence for re-verification of Arkansas process pages after legislative sessions.
- Whether Montana/Hawaii secondary literature requires bilingual or multi-source corroboration beyond the minimum tiers.

## Required outputs

- Workstream list with deliverable specs (this folder’s files).
- Sequencing diagram from plan → gather → register → cite → review → publish eligibility.
- Hard-boundary research note feeding `/arkansas-options/legal-limits` content planning.
- Coordination rules with content matrix citation fields.

## Acceptance criteria

- Plan distinguishes planning from completed research.
- Hard legal boundary is an explicit research and education requirement.
- Workstreams cover federal case, Arkansas law, Hawaii, Montana, claims, citations, completion.
- Gate CLOSED; no implementation authorization; no “research complete” claim.

## Documentation-gate impact

A legal research and citation plan is a required documentation-gate artifact family. This master plan and its sibling specs advance that family but do **not** by themselves produce gate PASS. Gate remains CLOSED until audits pass and Steve authorizes implementation.

## Related documents

- All files under `docs/02-research/`
- `research/README.md`
- `docs/01-vision/MESSAGE_GUARDRAILS.md`
- `docs/03-content/MASTER_CONTENT_MATRIX_SPEC.md`
- `MASTER_BUILD_PLAN.md` §§2.6, 6–8

---

## Workstreams

| ID | Workstream | Governing spec |
|---|---|---|
| R1 | Source tiers and allowed uses | `SOURCE_HIERARCHY.md` |
| R2 | Citation format and ledger fields | `CITATION_STANDARD.md` |
| R3 | Claims inventory and statuses | `LEGAL_CLAIMS_REGISTER_SPEC.md` |
| R4 | *Citizens United* holding/history | `CITIZENS_UNITED_RESEARCH_SPEC.md` |
| R5 | Arkansas law and process verification | `ARKANSAS_LAW_VERIFICATION_CHECKLIST.md` |
| R6 | Hawaii case study | `HAWAII_CASE_STUDY_RESEARCH_SPEC.md` |
| R7 | Montana case study | `MONTANA_CASE_STUDY_RESEARCH_SPEC.md` |
| R8 | Done definition for publish eligibility | `RESEARCH_COMPLETION_STANDARD.md` |

## Sequencing (planning)

1. Lock hierarchy, citation standard, claims register schema.
2. Seed claims register with known claim families (including hard-boundary affirmation and common false claims to reject).
3. Execute Citizens United primary-source research for holdings and dissents.
4. Execute Arkansas checklist items with verification statuses.
5. Execute Hawaii and Montana specs with Arkansas-lessons synthesis constraints.
6. Attach citations to content matrix rows before draft public copy.
7. Run completion standard per page/claim set; fail closed on gaps.

## Hard-boundary research requirement

Researchers must collect and cite authorities sufficient to support public education that a state legislature or state constitutional amendment alone does not overturn a U.S. Supreme Court decision, and must flag any draft copy that asserts otherwise as a guardrail violation—not as a creative messaging option.

## Negative findings and uncertainty

When sources conflict or Arkansas procedure is unsettled, the ledger must record uncertainty. Content must use qualified language or omit the claim. Silence is preferred to false precision.

## Coordination with `research/` folders

| Folder | Role |
|---|---|
| `research/federal/` | Federal case and related materials staging |
| `research/arkansas/` | State law and process staging |
| `research/hawaii/`, `research/montana/` | Case-study staging |
| `research/primary-sources/`, `secondary-sources/` | Tiered storage conventions |
| `research/citation-ledger/` | Ledger artifacts |

Phase 0 docs define how those folders will be used; they do not declare them fully populated.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
