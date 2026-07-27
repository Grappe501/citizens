# Content Storage Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 plan for how educational content, citations, and legal-review artifacts will be stored and promoted. Does not select a final CMS or database and does not authorize application content pipelines yet.

## Purpose

Describe storage planes for public educational content versus private intake data, how citations remain reviewable, how content freezes work at launch, and how authors avoid mixing unverified legal claims into production—independent of final stack choice.

## Scope

- Content types: narrative pages, source library entries, claim/citation links, legal-review status metadata
- Storage planes: repository documentation/research vs publishable site content vs private intake
- Versioning, review, and freeze expectations
- Media and document asset rules (PDFs, images) at planning level
- Separation from deferred training-platform content systems

## Out of scope

- Choosing Markdown-in-repo vs headless CMS vs database-driven pages as final
- Uploading production binaries or creating app `content/` implementation trees before authorization
- Storing private supporter records inside public content files
- Full LMS/training content platform (deferred)

## Dependencies

- `PROJECT_CHARTER.md` accuracy commitments
- `docs/03-content/` (as authored)
- `SYSTEM_CONTEXT.md`, `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `docs/15-launch/LAUNCH_CONTENT_FREEZE.md`
- `docs/15-launch/LEGAL_VERIFICATION_GATE.md`
- `docs/13-testing/CONTENT_AND_CITATION_TESTS.md`

## Decisions already made

1. Material public claims require primary or authoritative sources and legal-review discipline.
2. The site must not state that Arkansas can directly nullify or overturn a U.S. Supreme Court decision.
3. Unverified Arkansas procedural statements must not publish as settled fact.
4. Advocacy language must remain distinguishable from legal description.
5. Private supporter data is never a public content asset.
6. Launch content freeze and legal verification gates control what may promote to production.

## Open questions

1. Will publishable page bodies live primarily as reviewed files in Git, in a managed content store, or a hybrid—subject to later ADR?
2. What canonical identifier scheme will bind claims to citation records across the source library?
3. How will “last legally reviewed” dates surface on sensitive pages without cluttering UX?
4. Which asset types (court PDFs, charts) require text alternatives before freeze clearance?

## Required outputs

### Storage planes

| Plane | Examples | Public? | Gate notes |
|---|---|---|---|
| Research staging | Working notes, draft citations | No | Not automatic production content |
| Publishable education content | Pages, FAQs, explainers | Yes after review | Legal + content tests |
| Source library | Citation records, links, quotes with context | Yes after review | Citation integrity tests |
| Legal-review metadata | Claim status, reviewer, date | Admin/internal as designed | Required before sensitive publish |
| Private intake | Pledge/volunteer/etc. | No | Separate boundary |
| Deferred training content | Courses, modules | N/A at launch | Future expansion only |

### Promotion rules

1. Draft → reviewed → freeze-cleared → production.
2. Citation changes that alter material claims re-trigger legal verification for affected pages.
3. Content freeze windows block non-critical edits (see launch freeze doc).
4. Repository paths under `H:\citizens` remain the operational home for documentation; application content paths are chosen only after stack ADR + gate PASS.

### Asset rules (planning)

- Prefer text-first pages; media must have equivalents per accessibility docs.
- Do not commit secrets or private CSVs into content directories.
- Large binaries should be justified; prefer linked authoritative sources when license and stability allow.

## Acceptance criteria

- Public vs private planes are unambiguous
- Citation/legal-review coupling is required for material claims
- No final CMS/stack is selected here
- Deferred training platform storage is explicitly excluded from launch
- Freeze and legal gates are referenced as blocking controls

## Documentation-gate impact

Content storage planning supports content, legal, and architecture audits. It does not authorize implementing a CMS or seeding production content APIs.

## Related documents

- `SYSTEM_CONTEXT.md`
- `docs/11-security-privacy/PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `docs/15-launch/LAUNCH_CONTENT_FREEZE.md`
- `docs/15-launch/LEGAL_VERIFICATION_GATE.md`
- `docs/13-testing/CONTENT_AND_CITATION_TESTS.md`
- `docs/12-accessibility/CONTENT_ACCESSIBILITY_RULES.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
