```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Source Hierarchy

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This hierarchy defines planning rules for source authority. It does not certify that any particular source has been collected or verified.

## Purpose

Establish ranked source tiers and permitted uses so educational claims about *Citizens United*, Arkansas law, and comparative state efforts rely on appropriate authority—and so advocacy materials cannot silently become “what the Court held.”

## Scope

- Tier definitions from primary authority through unverified leads.
- Allowed uses per tier (establish holding, explain, illustrate advocacy, generate leads).
- Conflict-resolution rules when tiers disagree.
- Archival and date-stamp expectations at planning level.
- Application to the hard legal boundary claim family.

## Out of scope

- A populated bibliography.
- Licensing negotiations for databases.
- Automated scraper design.
- Final public “source library” page content.

## Dependencies

- `MASTER_RESEARCH_PLAN.md`, `CITATION_STANDARD.md`, `LEGAL_CLAIMS_REGISTER_SPEC.md`.
- `research/` folder conventions.
- `MESSAGE_GUARDRAILS.md`.

## Decisions already made

### Tiers (planning definitions)

| Tier | Name | Examples (illustrative categories) | May establish |
|---|---|---|---|
| T1 | Primary legal authority | U.S. Reports / official slip opinions; enacted statutes; official constitutions; official election-division publications | Holdings, enacted rules, official procedures as published |
| T2 | Authoritative analysis | Government reports; reputable treatises; major restatements; official legislative research summaries | Context and interpretation with attribution |
| T3 | Secondary explanation | Academic articles; major news explainers with clear sourcing | Background; must not override T1 |
| T4 | Advocacy source | Campaign memos; interest-group explainers; op-eds | Position illustration only |
| T5 | Unverified lead | Social posts; unsourced blogs; rumor | Lead generation only; never public fact |
| T6 | Archived / historical copy | Snapshots of T1–T4 materials | Support with date; prefer live official source when available |

### Use rules

- Court holdings require T1 (opinion text) as the establishing source; T2–T3 may explain.
- Arkansas procedural claims require T1 official state sources current as of a recorded retrieval date; otherwise status = unverified.
- Advocacy (T4) may appear when clearly labeled as advocacy, never as the holding.
- T5 never appears as a cited public fact.
- For the hard boundary—**Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone**—public teaching may use T1 structural constitutional materials and authoritative T2 explanations; T4 slogans that contradict the boundary are rejected, not “balanced” into false equivalence.

### Conflict rules

1. T1 controls over lower tiers.
2. Newer official T1 enactment controls older T1 on the same point when duly enacted and applicable.
3. If T1 sources conflict across jurisdictions, label jurisdiction clearly.
4. If no adequate T1 exists yet for an Arkansas process detail, mark claim unverified and withhold settled-fact publication.

### Legal accuracy risks

Elevating T3/T4 summaries above opinion text; citing outdated election manuals; treating another state’s outcome as Arkansas law.

### Privacy implications

Do not warehouse sensitive personal data inside source packets; prefer official public documents.

### Accessibility implications

When sources are PDFs or scans, plan plain-language summaries and accessible citations so visitors are not forced into inaccessible originals to learn core limits.

### Future compatibility implications

Tier codes (T1–T6) should remain stable in the claims register and citation ledger.

### Public trust implications

Showing the tier of a citation publicly (later UI) can increase trust; mis-tiering destroys it.

## Open questions

- Whether certain legislative bureau publications are treated as T1 or T2 for Arkansas (classify per document type during execution).
- Public display of tier labels on launch pages versus admin-only ledger fields.
- Retention policy for superseded T1 documents.

## Required outputs

- Tier table and use rules usable by researchers and content reviewers.
- Conflict-resolution order.
- Explicit mapping of hard-boundary education to allowed tiers.

## Acceptance criteria

- Six tiers defined with permitted uses.
- Advocacy cannot establish holdings.
- Unverified leads barred from public facts.
- No claim that sources have already been verified; gate CLOSED.

## Documentation-gate impact

Source hierarchy is part of the legal research and citation plan required for gate readiness. Adopting the hierarchy text does not open the gate. Gate remains CLOSED.

## Related documents

- `docs/02-research/MASTER_RESEARCH_PLAN.md`
- `docs/02-research/CITATION_STANDARD.md`
- `docs/02-research/LEGAL_CLAIMS_REGISTER_SPEC.md`
- `research/primary-sources/README.md`
- `research/secondary-sources/README.md`

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
