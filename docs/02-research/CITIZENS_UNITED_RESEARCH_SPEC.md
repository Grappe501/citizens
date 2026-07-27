```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Citizens United Research Specification

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This specification plans research on *Citizens United v. Federal Election Commission*. It does not state completed holdings as verified project findings and does not authorize implementation.

## Purpose

Define the research package required to educate visitors on why the case arose, what the Court decided, what the ruling allows, what it did not do, what happened afterward (qualified), and how majority and dissent differ—feeding the `/citizens-united/*` provisional cluster and landing explanatory sections.

## Scope

- Topic modules aligned to provisional child routes under `/citizens-united`.
- Source requirements emphasizing the opinion as T1 for holdings.
- Claim-family seeding for the claims register.
- Explicit linkage from “what the ruling did not do” and FAQ planning to the Arkansas hard boundary (state legislation or state constitutional amendment alone cannot overturn the decision).
- Separation of doctrinal holdings from later empirical/consequence claims.

## Out of scope

- Final public copy for each child page.
- A full political-science meta-analysis presented as Court holding.
- Implementation of opinion annotation software.
- Declaring aftermath statistics verified before each data claim meets completion standards.

## Dependencies

- `MASTER_RESEARCH_PLAN.md`, `SOURCE_HIERARCHY.md`, `CITATION_STANDARD.md`, `LEGAL_CLAIMS_REGISTER_SPEC.md`, `RESEARCH_COMPLETION_STANDARD.md`.
- `MESSAGE_GUARDRAILS.md`.
- `research/federal/`.
- Provisional `/citizens-united/*` routes and landing sections 3–5.

## Decisions already made

- Holdings must be pinned to opinion text (and syllabus only with caution; opinion controls).
- Dissent material must be labeled as dissent.
- “What happened afterward” is a separate claim family from holdings and requires independent sourcing and qualification.
- Educational content must support clear answers to common misconceptions, including confusion between opposing the ruling and a state overturning it.
- Research must support teaching that **Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone**—as a civic/constitutional limits point connected to, but not confused with, the case holding modules.

### Legal accuracy risks

Compressing multiple holdings into one inaccurate slogan; attributing dissent fears as majority holdings; treating correlation in post-2010 spending data as Court-ordered outcomes without qualification.

### Privacy implications

Research focuses on public case materials and public data sources; minimize unrelated personal data.

### Accessibility implications

Plan plain-English module plus “read the opinion” path for each major topic.

### Future compatibility implications

Module IDs should map 1:1 to provisional routes to allow additive FAQs without renumbering claims.

### Public trust implications

Precision about holdings is the credibility core of the entire site.

## Open questions

- Which companion cases or subsequent decisions are required for launch “afterward” education versus linked later.
- How extensively to cover FEC regulatory follow-ons at launch.
- Whether majority/dissent pages quote long passages or summarize with pin cites (content design later).

## Required outputs

- Module research briefs plan tied to routes.
- Claim families and misconception list for register seeding.
- Aftermath research rules (qualify; separate from holdings).
- Hard-boundary cross-link requirements to Arkansas legal-limits education.

## Acceptance criteria

- Modules cover the provisional `/citizens-united` child tree.
- Holdings vs. aftermath separation enforced.
- Hard boundary cross-link stated; no completed-verification claim.
- Gate CLOSED; implementation not authorized.

## Documentation-gate impact

This spec is necessary for educational content integrity on the core topic. Completing the spec is not completing the research. Gate remains CLOSED.

## Related documents

- `docs/02-research/MASTER_RESEARCH_PLAN.md`
- `docs/03-content/DRILLDOWN_PAGE_TEMPLATE.md`
- `docs/03-content/FAQ_AND_GLOSSARY_PLAN.md`
- `docs/04-information-architecture/PROVISIONAL_SITE_MAP.md`
- `research/federal/README.md`

---

## Modules mapped to provisional routes

| Module ID | Topic | Provisional route |
|---|---|---|
| CU-01 | Why the case happened | `/citizens-united/why-the-case-happened` |
| CU-02 | What the Court decided | `/citizens-united/what-the-court-decided` |
| CU-03 | What the ruling allows | `/citizens-united/what-the-ruling-allows` |
| CU-04 | What the ruling did not do | `/citizens-united/what-the-ruling-did-not-do` |
| CU-05 | What happened afterward (qualified) | `/citizens-united/what-happened-afterward` |
| CU-06 | Majority opinion deep dive | `/citizens-united/majority-opinion` |
| CU-07 | Dissent deep dive | `/citizens-united/dissent` |
| CU-08 | FAQ inputs | `/citizens-united/frequently-asked-questions` |
| CU-00 | Hub overview | `/citizens-united` |

## Misconception themes to inventory (not findings)

- “Corporations may give unlimited amounts directly to candidates” (test carefully against holding and related law—do not publish until sourced).
- “The decision abolished all disclosure” (test carefully).
- “A state amendment can erase the decision” (**reject** as Arkansas public messaging; teach the opposite limit).
- Conflating independent expenditures, contributions, and corporate treasury rules without distinctions.

## Aftermath research rules

1. Each empirical claim is its own register row.
2. Required tier depends on claim type (official data vs. secondary analysis).
3. Use “documented / reported / estimated / disputed” language matching evidence.
4. Never smuggle aftermath rhetoric back into “what the Court decided.”

## Cross-link obligation

CU-04, CU-08, and landing “What did not change” planning must align with AR-00 legal-limits education: state legislation or state constitutional amendment alone does not overturn the U.S. Supreme Court decision.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
