```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Research Completion Standard

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This standard defines when a research package is complete enough for drafting or publication eligibility. Declaring this standard does not mean project research is complete, and it does not authorize implementation.

## Purpose

Set fail-closed criteria that separate “sources gathered,” “claims approved for drafting,” and “claims approved for publication,” so schedule pressure cannot push unsourced or guardrail-violating statements onto public pages.

## Scope

- Completion levels and required evidence at each level.
- Per-page and per-claim checklists.
- Special rules for Arkansas process claims, case studies, and the hard legal boundary.
- Relationship to content review workflow and documentation gate.
- Re-verification triggers.

## Out of scope

- Certifying any current claim family as complete.
- Automatic publishing pipelines.
- Substituting this standard for Steve’s authorization to implement software.

## Dependencies

- All sibling specs in `docs/02-research/`.
- `docs/03-content/CONTENT_REVIEW_WORKFLOW.md`.
- `docs/00-governance/DOCUMENTATION_GATE.md`.
- `MESSAGE_GUARDRAILS.md`.

## Decisions already made

### Completion levels

| Level | Name | Meaning |
|---|---|---|
| L0 | Planned | Questions and claim stubs exist |
| L1 | Gathered | Ledger entries retrieved with dates |
| L2 | Claim-sourced | Claims linked to adequate tier sources |
| L3 | Review-passed | Reviewer accepted qualifications and guardrails |
| L4 | Draft-eligible | May be used in non-public drafts |
| L5 | Publication-eligible | May appear on public pages once publishing exists and page review passes |

Phase 0 documentation work is at planning level; it does not advance topic research to L5.

### Fail-closed rules

- Missing pinpoint for a holding claim → cannot exceed L1.
- Arkansas procedure claim without `verified_current` checklist dependency → cannot reach L5 as settled fact.
- Any claim that Arkansas can overturn *Citizens United* by state legislation or state constitutional amendment alone → `rejected`; cannot reach L4/L5 in that form.
- Aftermath statistics without method notes → cannot reach L5.
- Case-study pages cannot reach L5 if they teach state nullification of the Court.

### Hard-boundary completion requirement

Legal-limits education is not optional. The affirmative teaching that **Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone** must itself reach publication eligibility (with appropriate citations) before options/process pages that could be misread as nullification tools are published.

### Re-verification triggers

- New U.S. Supreme Court campaign-finance decision.
- Arkansas legislative session changes to initiative/referendum/election procedures.
- Material Hawaii/Montana legal developments cited on live pages.
- Broken official URLs or superseded code sections.

### Legal accuracy risks

Treating L2 as L5; bundling many claims under one loose source; skipping re-verification after law changes.

### Privacy implications

Completion packages should not require storing unnecessary personal data to “finish” research.

### Accessibility implications

Completion includes availability of a plain-language formulation that preserves meaning—not only a dense legal note.

### Future compatibility implications

Levels L0–L5 should remain stable for audits across phases.

### Public trust implications

Public honesty that research is incomplete until L5 is a feature, not a failure, during Phase 0.

## Open questions

- Identity of required reviewers per claim family (Steve assigns).
- Whether two-person review is required for all L5 claims or only for HARD_BOUNDARY and AR process families.
- Grace period for re-verification after legislative adjournment.

## Required outputs

- Level definitions and fail-closed rules.
- Per-page completion checklist template.
- Explicit statement that project research is not complete by virtue of this file.

## Acceptance criteria

- Levels and fail-closed rules include hard-boundary rejection and Arkansas checklist coupling.
- File states research/content not complete.
- Gate CLOSED; implementation not authorized.

## Documentation-gate impact

The documentation gate requires a legal research and citation plan; this completion standard is part of that plan’s quality bar. Meeting the standard for all launch claims is future work. Gate remains CLOSED; this file does not authorize implementation and does not claim research complete.

## Related documents

- `docs/02-research/MASTER_RESEARCH_PLAN.md`
- `docs/02-research/ARKANSAS_LAW_VERIFICATION_CHECKLIST.md`
- `docs/02-research/LEGAL_CLAIMS_REGISTER_SPEC.md`
- `docs/03-content/CONTENT_REVIEW_WORKFLOW.md`
- `docs/00-governance/DOCUMENTATION_GATE.md`

---

## Per-page completion checklist template

1. Page ID / provisional route listed.
2. All claim_ids listed in matrix row.
3. Each claim_id at required level for intended use (draft vs publish).
4. Guardrail flags checked; HARD_BOUNDARY contradictions absent.
5. Arkansas checklist dependencies satisfied or claims qualified.
6. Citations present with retrieval dates.
7. Plain-language summary meaning-checked against sources.
8. Accessibility review status recorded (later workflow).
9. Reviewer sign-off recorded.
10. Re-verification date or trigger noted.

## Statement on current project state

As of this Phase 0 planning document, topic research packages are **not** complete, Arkansas law is **not** verified by this repository planning set, and no publication-eligible determination is made here.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
