```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Citation Standard

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This standard defines how citations will be recorded and later displayed. It does not constitute a completed bibliography or legal verification.

## Purpose

Provide a uniform citation and ledger practice so every public educational claim can be traced to a tiered source, retrieved again, and re-checked—supporting legal integrity and public trust.

## Scope

- Bibliographic elements required per source type.
- Ledger entry fields and ID conventions.
- In-text / on-page citation planning rules for future content.
- Quotation, pin-cite, and paraphrase rules at planning level.
- Special handling for the hard legal boundary and for unverified items.

## Out of scope

- Rendering components for footnotes or tooltips.
- Bluebook perfectionism as a blocker when official URLs and pinpoint cites are present (Bluebook-like consistency is a goal, not a reason to invent holdings).
- Mass download of reporters in this phase via this document.

## Dependencies

- `SOURCE_HIERARCHY.md`, `LEGAL_CLAIMS_REGISTER_SPEC.md`, `MASTER_RESEARCH_PLAN.md`.
- `research/citation-ledger/README.md`.
- Content review workflow.

## Decisions already made

### Ledger entry fields

| Field | Intent |
|---|---|
| `citation_id` | Stable ID |
| `tier` | T1–T6 |
| `title` | Document title |
| `author_or_court` | Author, court, or issuing body |
| `citation_string` | Formal cite when applicable (e.g., case reporter) |
| `publisher_or_reporter` | Publisher / reporter / agency |
| `date` | Decision, enactment, or publication date |
| `retrieved_date` | When project retrieved it |
| `url_or_locator` | Stable URL or file path under `research/` |
| `pincites` | Pages/sections relied upon |
| `jurisdiction` | As applicable |
| `linked_claim_ids` | Claims supported |
| `notes` | Qualifications, superseded-by, access limits |
| `verification_status` | unverified / retrieved / checked / rejected |

### Case citations (planning)

Include case name, court, reporter cite when known, year, and pinpoint to passages used for holdings. Majority and dissent must be labeled distinctly in notes and claim links.

### Statutory / constitutional citations (planning)

Include jurisdiction, instrument name, article/section, effective or retrieval date, and official source locator.

### Web / agency publications

Include issuing body, title, date, URL, retrieval date, and hash or archive note when available later.

### On-page rules (for future copy)

- Claim-bearing sentences need one or more `citation_id`s before publication eligibility.
- Paraphrase must not intensify the source’s certainty.
- Quotations require pinpoint and quotation fidelity.
- “What this means in plain English” sections still inherit citation obligations for any factual proposition they carry.
- Pages teaching that **Arkansas cannot directly overturn a U.S. Supreme Court decision via state legislation or a state constitutional amendment alone** must carry supporting citations appropriate to hierarchy—not merely rhetorical assertion.

### Prohibited citation practices

- Citing T4 advocacy as proof of a Supreme Court holding.
- Circular citation to the initiative’s own pages as primary authority for law.
- Undated screenshots without ledger metadata as sole support.

### Legal accuracy risks

Wrong pinpoints; conflating syllabus with opinion; citing commentary as statute.

### Privacy implications

Ledger URLs should not embed private tokens or personal data query strings.

### Accessibility implications

Visible citation text should make sense when read aloud; avoid “click here” as the only cite label in future UI.

### Future compatibility implications

`citation_id` and `claim_id` joins must survive site redesigns.

### Public trust implications

Retrieval dates and tier honesty matter as much as the cite string.

## Open questions

- Public footnote style versus end-of-section “Sources” lists for launch.
- Whether to expose retrieval dates on public pages by default.
- Preferred archive service if official URLs rot (policy later).

## Required outputs

- Ledger field list and on-page citation rules.
- Distinct labeling rules for majority vs dissent vs advocacy.
- Hard-boundary citation obligation stated.

## Acceptance criteria

- Standard is implementable as a ledger without application code.
- Does not claim existing citations are complete or verified.
- Gate CLOSED; no implementation authorization.

## Documentation-gate impact

Citation standard is part of the required research/citation plan family. Publishing this standard does not open the documentation gate. Gate remains CLOSED.

## Related documents

- `docs/02-research/SOURCE_HIERARCHY.md`
- `docs/02-research/LEGAL_CLAIMS_REGISTER_SPEC.md`
- `docs/02-research/RESEARCH_COMPLETION_STANDARD.md`
- `research/citation-ledger/README.md`
- `docs/03-content/CONTENT_REVIEW_WORKFLOW.md`

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
