# Launch Content Freeze

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 policy for freezing educational and policy content before soft launch and broad launch. Freeze discipline applies to publishable claims and citations; it does not freeze documentation-gate planning work currently underway.

## Purpose

Stop late unverified edits from introducing legal or accuracy defects after verification, while still allowing Steve-approved emergency corrections for hard-boundary or safety issues.

## Scope

- What is frozen (public education copy, citations, policy pages, form microcopy that makes legal/privacy claims)
- What may continue (bug fixes to non-claim UI, infra, tests) with care
- Exception process
- Relationship to legal verification gate and rollback
- Evidence of freeze window in launch records

## Out of scope

- Freezing private admin notes
- Freezing future-expansion roadmap drafting
- Allowing freeze exceptions without Steve approval for material claim changes
- Using freeze as an excuse to skip accessibility fixes that do not alter claims (those should still land if blockers)

## Dependencies

- `LEGAL_VERIFICATION_GATE.md`
- `CONTENT_STORAGE_PLAN.md`
- `CONTENT_AND_CITATION_TESTS.md`
- `LAUNCH_CHECKLIST.md`
- `ROLLBACK_PLAN.md`

## Decisions already made

1. Material claims require sources and legal-review discipline.
2. Hard-boundary violations are emergency-fix eligible.
3. Schedule pressure does not authorize unverified statements.
4. Content tests include freeze compliance checks.
5. Advocacy vs legal description distinctions must survive freeze.
6. Documentation gate CLOSED now; freeze activates as a launch control later.

## Open questions

1. Exact freeze start time relative to soft launch.
2. Named approver list for emergency exceptions besides Steve.
3. Whether form button labels unrelated to legal claims are inside freeze.
4. Duration of freeze after broad launch before normal editorial process resumes.

## Required outputs

### Freeze states

| State | Meaning |
|---|---|
| Pre-freeze | Normal reviewed editing under legal process |
| Freeze active | Material public content changes require exception approval |
| Emergency exception | Steve-approved fix for blocker legal/safety/accuracy issues |
| Post-freeze editorial | Controlled process resumes after observation window |

### Exception procedure

1. Document the defect and proposed change.
2. Steve approves exception in writing (handoff/status note).
3. Re-run affected citation/legal checks.
4. Deploy via normal GitHub→Netlify path.
5. Record exception in launch notes under `H:\citizens\reports\` or status docs.

### Still allowed during freeze (non-exhaustive)

- Dependency/security patches that do not alter claims (still tested)
- Admin-only bugfixes without public copy changes
- Documentation of incidents and observation notes

## Acceptance criteria

- Frozen artifact classes are listed
- Exception path requires Steve
- Emergency hard-boundary fixes are allowed under control
- Tests reference freeze compliance
- Freeze does not claim to be active during Phase 0 planning by default

## Documentation-gate impact

Content freeze policy is a launch-domain gate input. Activating a freeze does not itself open or close the documentation gate.

## Related documents

- `LEGAL_VERIFICATION_GATE.md`
- `docs/13-testing/CONTENT_AND_CITATION_TESTS.md`
- `SOFT_LAUNCH_PLAN.md`
- `docs/14-deployment/ROLLBACK_PLAN.md`
- `24_HOUR_SPRINT_PLAN.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
