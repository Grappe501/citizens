# Legal Verification Gate

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 legal verification gate for public claims, citations, and required distinctions. Distinct from the documentation gate: documentation gate controls coding authorization; this gate controls whether specific public legal/educational content may promote to production.

## Purpose

Ensure no material public claim ships without sourcing and review discipline, and that the hard boundary against stating Arkansas can directly nullify or overturn a U.S. Supreme Court decision is enforced as a blocking check.

## Scope

- Verification obligations for educational pages, FAQs, graphics captions, form explanatory legal text, and press-facing blurbs
- Required distinctions checklist
- Hard-boundary negative scan
- Reviewer roles (Ernie research/legal-content planning support; Steve authority; external counsel if Steve requires)
- Re-verification triggers after edits
- Evidence recording

## Out of scope

- Providing attorney-client legal advice via Burt
- Verifying deferred training-platform curricula not in launch
- Allowing advocacy intensity to override accuracy
- Opening the documentation gate

## Dependencies

- `PROJECT_CHARTER.md` accuracy commitments
- `CONTENT_AND_CITATION_TESTS.md`
- `LAUNCH_CONTENT_FREEZE.md`
- `CONTENT_STORAGE_PLAN.md`
- Content docs under `docs/03-content/` as authored

## Decisions already made

1. Material public claims require primary or authoritative sources and legal-review discipline before publication.
2. Unverified Arkansas procedural statements must not publish as settled fact.
3. Advocacy language must remain distinguishable from legal description.
4. Hard boundary: do not state that Arkansas can directly nullify or overturn a U.S. Supreme Court decision.
5. Five required public distinctions must be maintained.
6. Documentation gate CLOSED; legal gate planning is still mandatory.

## Open questions

1. Whether Steve will require external counsel sign-off on specific pages before soft launch.
2. Standard “as of {date}” qualification format for procedural content.
3. Re-check cadence for external citation link rot after launch.
4. Owner for emergency legal corrections during freeze.

## Required outputs

### Gate checks before promoting sensitive content

| Check | Blocking? |
|---|---|
| Hard-boundary scan clean | Yes |
| Required distinctions present where the IA requires them | Yes |
| Material claims mapped to citations | Yes |
| Arkansas procedure statements dated/sourced/qualified | Yes |
| Advocacy vs description separation honored | Yes if template requires |
| Policy pages consistent with privacy/consent models | Yes |
| Accessibility of citation UI sampled | Yes if defects block understanding |

### Status values

- **NOT VERIFIED** — cannot promote
- **VERIFIED WITH QUALIFICATIONS** — may promote with visible qualifications Steve accepts
- **VERIFIED** — cleared for freeze/promotion
- **FAILED** — must revise

### Re-verification triggers

- Any material claim edit
- Citation replacement
- New page in education/legal IA
- Incident involving misstatement

## Acceptance criteria

- Legal gate is distinct from documentation gate
- Hard boundary is blocking
- Status vocabulary is defined
- Tests and freeze docs reference this gate
- No content is claimed verified by this planning file alone

## Documentation-gate impact

Legal verification planning is required for content/legal readiness audits under the documentation gate. Passing documentation completeness does not mark individual pages VERIFIED; page-level verification happens under this gate before launch promotion.

## Related documents

- `LAUNCH_CONTENT_FREEZE.md`
- `docs/13-testing/CONTENT_AND_CITATION_TESTS.md`
- `LAUNCH_CHECKLIST.md`
- `docs/00-governance/PROJECT_CHARTER.md`
- `docs/00-governance/DOCUMENTATION_GATE.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
