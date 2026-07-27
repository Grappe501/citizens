# Content and Citation Tests

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 test specification for educational content accuracy, required distinctions, and citation integrity. Executable against published content only after implementation/content promotion is authorized; usable now as a documentation review checklist for drafts.

## Purpose

Prevent launch of unverified or overclaimed legal/procedural statements by defining tests that every material public claim has a source, review status, and correct framing relative to charter hard boundaries.

## Scope

- Presence of required public distinctions
- Hard-boundary negative tests (forbidden nullification claims)
- Citation presence, resolution, and context adequacy
- Separation of advocacy tone vs legal description where templates require it
- Source library completeness sampling
- Freeze and legal-gate linkage

## Out of scope

- Offering legal advice as a test outcome
- Testing deferred training-course content
- Guaranteeing third-party URL uptime forever (record failures; remediate)
- Replacing Steve/counsel judgment on contested claims

## Dependencies

- `PROJECT_CHARTER.md` accuracy commitments
- `docs/15-launch/LEGAL_VERIFICATION_GATE.md`
- `docs/15-launch/LAUNCH_CONTENT_FREEZE.md`
- `docs/10-technical-architecture/CONTENT_STORAGE_PLAN.md`
- `docs/12-accessibility/CONTENT_ACCESSIBILITY_RULES.md`

## Decisions already made

1. Material public claims require primary or authoritative sources and legal-review discipline.
2. Do not state that Arkansas can directly nullify or overturn a U.S. Supreme Court decision.
3. Unverified Arkansas procedural statements must not publish as settled fact.
4. Five required distinctions must appear in site messaging architecture.
5. Content freeze controls late edits.
6. Gate CLOSED; tests guide documentation quality now and release quality later.

## Open questions

1. Sampling rate for citation audits on large page sets.
2. Whether broken external links are blockers or majors during soft launch.
3. Required metadata fields for “legally reviewed on {date}.”
4. Owner for emergency post-freeze legal corrections.

## Required outputs

### Mandatory checks

| ID | Check | Fail if |
|---|---|---|
| CIT-01 | Hard boundary scan | Any page claims Arkansas can directly overturn/nullify SCOTUS decision |
| CIT-02 | Distinctions present | Education IA lacks clear separation of the five required concepts |
| CIT-03 | Material claim sourcing | Material claim lacks citation or uses non-authoritative sole support without qualification |
| CIT-04 | Procedural caution | Arkansas procedure stated as settled without dated source/qualification |
| CIT-05 | Advocacy vs description | Templates that require separation fail to distinguish |
| CIT-06 | Source library entry quality | Entry missing title/source/context needed for verification |
| CIT-07 | Link integrity sample | Critical citations 404 or clearly wrong document |
| CIT-08 | Policy pages present | Privacy/terms/accessibility missing or contradict models |
| CIT-09 | Freeze compliance | Post-freeze material edits lack exception approval |
| CIT-10 | A11y content sample | Heading/alt/link issues on sampled pages |

### Method

1. Manual review with checklist evidence.
2. Optional link checkers writing reports under `H:\citizens\reports\`.
3. Legal verification gate sign-off before production promotion of sensitive pages.

## Acceptance criteria

- Forbidden claim test is explicit and blocking
- Distinctions and citation checks are listed
- Freeze/legal gates referenced
- Accessibility content sampling included
- No assertion that production content already passed

## Documentation-gate impact

Required testing and legal-readiness input. Passing documentation review of this plan is not the same as passing content tests on a live site.

## Related documents

- `MASTER_TEST_PLAN.md`
- `docs/15-launch/LEGAL_VERIFICATION_GATE.md`
- `USER_ACCEPTANCE_TESTS.md`
- `docs/03-content/README.md`
- `ACCESSIBILITY_TESTS.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
