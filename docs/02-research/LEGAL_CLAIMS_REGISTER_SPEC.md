```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Legal Claims Register Specification

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This file specifies the register’s structure and workflow. It does not populate verified findings and does not authorize implementation of application features.

## Purpose

Define the schema and lifecycle for a living register of legal and factual claims the site might make—so each claim has an owner, status, required source tier, guardrail flags, and publish eligibility—especially claims about *Citizens United* and about what Arkansas can and cannot do.

## Scope

- Claim record fields and allowed statuses.
- Claim families seeded as planning categories (not verified conclusions).
- Linkage to citation ledger IDs and content matrix rows.
- Rejection handling for hard-boundary violations.
- Review roles before a claim may be used in public copy.

## Out of scope

- A finished spreadsheet of verified law.
- Automated claim extraction from the website (no site yet authorized).
- Attorney work product beyond the register’s review checklist fields.

## Dependencies

- `SOURCE_HIERARCHY.md`, `CITATION_STANDARD.md`, `RESEARCH_COMPLETION_STANDARD.md`.
- `docs/01-vision/MESSAGE_GUARDRAILS.md`.
- `docs/03-content/MASTER_CONTENT_MATRIX_SPEC.md`.
- `research/citation-ledger/`.

## Decisions already made

### Record fields (required)

| Field | Intent |
|---|---|
| `claim_id` | Stable identifier |
| `claim_text` | Precise proposition |
| `claim_family` | Topic grouping |
| `jurisdiction` | US / AR / HI / MT / other |
| `claim_type` | holding / procedure / consequence / pathway / meta-limit / other |
| `required_tier` | Minimum tier to establish |
| `status` | See status list |
| `citation_ids` | Links to ledger entries |
| `qualification_notes` | Required hedging |
| `guardrail_flags` | e.g., `HARD_BOUNDARY`, `NO_LEGAL_ADVICE` |
| `content_matrix_refs` | Page/section IDs when assigned |
| `reviewer` / `review_date` | When reviewed |
| `publish_eligible` | yes/no based on completion standard |

### Allowed statuses

`proposed` → `researching` → `sourced` → `in_review` → `approved_for_drafting` → `approved_for_publication` → `rejected` → `superseded`

No claim is “approved_for_publication” while research remains incomplete against `RESEARCH_COMPLETION_STANDARD.md`.

### Seed claim families (planning categories)

1. *Citizens United* procedural history and questions presented.
2. Majority holding propositions (to be sourced to opinion text).
3. What the ruling did not do.
4. Dissent characterizations (attributed to dissent, not as majority).
5. Documented consequence claims (each separately sourced and qualified).
6. Federal amendment pathway descriptions.
7. Article V pathway descriptions.
8. Arkansas legislative pathway descriptions.
9. Arkansas initiative/referendum/process claims (checklist-driven).
10. Hawaii case-study claims.
11. Montana case-study claims.
12. **Meta-limit / hard boundary:** Arkansas cannot directly overturn a U.S. Supreme Court decision via state legislation or state constitutional amendment alone (must be teachable; opposite claims `rejected`).
13. Trust/commitment factual claims (canvassing model, funding principles) as operational statements subject to Steve policy confirmation.

### Rejection rule

Any claim asserting that Arkansas state legislation or a state constitutional amendment alone overturns, nullifies, or erases *Citizens United* receives `guardrail_flags: HARD_BOUNDARY` and status `rejected` (or must be rewritten into a lawful, accurate proposition).

### Legal accuracy risks

Duplicate near-claims with different statuses; approving pathway claims without jurisdiction labels; treating “approved_for_drafting” as publication rights.

### Privacy implications

Register should avoid storing private personal data; use public official roles where needed.

### Accessibility implications

Claim text should be writable into plain-language and deep forms without changing meaning.

### Future compatibility implications

`claim_id` stability is mandatory for matrix and ledger joins across phases.

### Public trust implications

A visible willingness to reject false overturn claims is itself a trust signal for reviewers and future auditors.

## Open questions

- Storage format for the live register (Markdown tables vs. CSV under `research/`—execution choice).
- Whether Steve requires external counsel sign-off on all `approved_for_publication` rows or only on designated families.
- Public excerpt of rejected claims (educational “myths”) versus internal-only rejection log.

## Required outputs

- Schema and status machine defined in this spec.
- Seed families including hard-boundary affirmation and rejection rule.
- Join rules to citations and content matrix.

## Acceptance criteria

- Schema fields listed; statuses ordered; hard-boundary rejection rule explicit.
- Spec does not assert any claim is already verified or publishable.
- Gate CLOSED; implementation not authorized.

## Documentation-gate impact

The claims register capability is central to legal-integrity readiness. Specifying it advances gate preparation; populating and approving claims is later work. Gate remains CLOSED.

## Related documents

- `docs/02-research/MASTER_RESEARCH_PLAN.md`
- `docs/02-research/SOURCE_HIERARCHY.md`
- `docs/02-research/CITATION_STANDARD.md`
- `docs/02-research/RESEARCH_COMPLETION_STANDARD.md`
- `docs/01-vision/MESSAGE_GUARDRAILS.md`

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
