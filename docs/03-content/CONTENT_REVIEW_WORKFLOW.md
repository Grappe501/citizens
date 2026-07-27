```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Content Review Workflow

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This workflow plans how future drafts will be reviewed. It does not approve any public content and does not authorize application implementation.

## Purpose

Define the human review path from outline → draft → legal/guardrail review → accessibility review → publication eligibility so inaccurate or unlawful claims—especially state-overturn claims—cannot reach the public site.

## Scope

- Review stages, entrances, and exit criteria.
- Role responsibilities (author, research linker, guardrail reviewer, accessibility reviewer, Steve decision points).
- Required artifacts: matrix row, claim_ids, citation_ids, checklist dependencies.
- Rejection and rewrite handling.
- Relationship to documentation gate and research completion levels.

## Out of scope

- CMS approval software.
- Real-time collaborative editing policy details.
- Final staffing assignments (Steve names people later).
- Publishing while documentation gate is CLOSED (forbidden for product application content).

## Dependencies

- `MASTER_CONTENT_MATRIX_SPEC.md`, `MESSAGE_GUARDRAILS.md`.
- `RESEARCH_COMPLETION_STANDARD.md`, `LEGAL_CLAIMS_REGISTER_SPEC.md`.
- `PLAIN_LANGUAGE_STANDARD.md`.
- `docs/00-governance/DOCUMENTATION_GATE.md`.
- Future accessibility and launch docs.

## Decisions already made

### Stages

| Stage | Exit criteria |
|---|---|
| S0 Outline | Matrix row exists; user question and primary message planning set; claim slots listed |
| S1 Draft | Draft follows drilldown/landing template; citations attached to fact sentences |
| S2 Research link check | claim_ids/citation_ids at required level for intended use |
| S3 Guardrail / legal integrity review | No HARD_BOUNDARY violations; pathway distinctions intact; Arkansas checklist coupling honored |
| S4 Plain-language check | Plain-English module present; accuracy preserved |
| S5 Accessibility review | Structural/heading/link/contrast planning checks as defined in later a11y docs |
| S6 Publication eligibility | Research L5 where required; Steve/policy approvals for commitment pages; matrix statuses updated |

While `DOCUMENTATION GATE: CLOSED`, S6 cannot authorize shipping application pages. Eligibility recording may exist on paper for readiness, but implementation/publishing of the product remains unauthorized.

### Mandatory reject conditions

- Claims that Arkansas can overturn, nullify, or erase *Citizens United* via state legislation or state constitutional amendment alone.
- Settled-fact Arkansas procedure without `verified_current` dependencies.
- Holdings sourced only to advocacy materials.
- Missing legal-limits teaching on pages that market pathway power without qualifications.

### Legal accuracy risks

Rubber-stamping S3; reviewing screenshots without claim IDs; splitting a forbidden claim across sentences to evade detection.

### Privacy implications

S3/S6 for form pages must include consent and privacy-link checks.

### Accessibility implications

S5 is required for publication eligibility, not optional polish.

### Future compatibility implications

Stage codes S0–S6 should appear in audit checklists across phases.

### Public trust implications

Documented rejects of nullification claims are evidence of integrity for later audits.

## Open questions

- Whether external counsel is required at S3 for all pages or a sample plus all HARD_BOUNDARY pages.
- SLA timing for reviews (organizational, not set here).
- How public correction workflow after launch interacts with S0–S6 (preview: re-enter at S1).

## Required outputs

- Stage table and reject conditions.
- Artifact checklist for each stage.
- Explicit note that gate CLOSED blocks product publishing regardless of paper eligibility.

## Acceptance criteria

- Workflow includes guardrail reject for hard boundary.
- Couples to research completion levels.
- Does not claim content review is finished project-wide.
- Gate CLOSED; implementation not authorized.

## Documentation-gate impact

Review workflow is how content integrity will be enforced once drafting begins. Creating the workflow does not open the documentation gate. Gate remains CLOSED.

## Related documents

- `docs/03-content/MASTER_CONTENT_MATRIX_SPEC.md`
- `docs/01-vision/MESSAGE_GUARDRAILS.md`
- `docs/02-research/RESEARCH_COMPLETION_STANDARD.md`
- `docs/00-governance/DOCUMENTATION_GATE.md`
- `docs/18-audits/README.md`

---

## Artifact checklist (per page)

1. Matrix `page_id` and statuses.
2. Draft conforming to template/blueprint.
3. claim_id list with levels.
4. citation_id list with retrieval dates.
5. Guardrail review notes (including hard-boundary scan).
6. Plain-language check notes.
7. Accessibility review notes.
8. Decision record for eligibility (and reminder that product publish requires open gate + Steve authorization).

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
