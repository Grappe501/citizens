# Content Accessibility Rules

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 rules for accessible educational and policy content. Complements legal-accuracy rules; neither domain may waive the other.

## Purpose

Ensure published Citizens content remains perceivable and understandable: headings, link text, media alternatives, language of parts, readable structure, and citation presentation that works without relying on color or vision alone.

## Scope

- Editorial structure for pages in the source library and education routes
- Images, icons, video/audio (if any), PDFs linked as sources
- Tables used for educational comparison
- Link and button naming in content
- Plain-language expectations for non-lawyer audiences without sacrificing required legal distinctions

## Out of scope

- Form-control labeling (see `FORM_ACCESSIBILITY_RULES.md`)
- Map/chart specific alternatives (see `MAP_AND_DATA_ALTERNATIVES.md`)
- Implementing a CMS
- Using accessibility as permission to oversimplify into false legal claims

## Dependencies

- `ACCESSIBILITY_STANDARD.md`
- Content and citation plans under `docs/03-content/`
- `docs/15-launch/LEGAL_VERIFICATION_GATE.md`
- `docs/10-technical-architecture/CONTENT_STORAGE_PLAN.md`

## Decisions already made

1. WCAG 2.2 AA applies to content presentation.
2. Material claims need citations; citation UI must itself be accessible.
3. Required public distinctions (opposition, state responses, federal reform, Arkansas legislation, direct democracy) must remain clear in structure and wording.
4. Decorative images must not be presented as informative without alternatives.
5. Color alone must not convey meaning in content callouts.
6. Gate CLOSED; rules bind future content implementation and freeze reviews.

## Open questions

1. Whether long court PDFs always open in new contexts with clear warnings and document titles.
2. How footnote vs sidebar citation patterns will be standardized for screen-reader flow.
3. Maximum acceptable motion in content-related decorative animation, if design uses motion.
4. Transcript requirements if any town-hall recordings are published later (likely post-launch).

## Required outputs

### Structural rules

1. One `h1` per page; hierarchical headings without skipped levels for style.
2. Lists marked as lists; quotes marked as quotes where semantically appropriate.
3. Link text describes destination (“Read the FEC summary”) rather than “click here.”
4. Language attribute set for page; rare foreign phrases marked when meaning matters.

### Media rules

1. Informative images require equivalent alt text; decorative images have empty alt when appropriate.
2. Complex figures require long description or adjacent text equivalent.
3. Linked PDFs need human-readable link names and, where feasible, accessible source HTML alternatives.
4. Do not convey “warning” or “approved” status by color alone—include text labels.

### Readability and legal care

1. Prefer short sections with descriptive headings for mobile readers.
2. Keep advocacy tone visually/structurally distinguishable from legal description blocks where templates provide that pattern.
3. Never “simplify” into a claim that Arkansas can directly overturn a U.S. Supreme Court decision.

## Acceptance criteria

- Heading, link, media, and color rules are explicit
- Citation presentation is included as an accessibility concern
- Legal hard boundary remains stated
- Content tests can sample pages against these rules
- No claim that existing drafts already pass AA

## Documentation-gate impact

Required accessibility and content-domain input. Content freeze and legal gates must include these checks before production promotion.

## Related documents

- `ACCESSIBILITY_STANDARD.md`
- `MAP_AND_DATA_ALTERNATIVES.md`
- `docs/13-testing/CONTENT_AND_CITATION_TESTS.md`
- `docs/13-testing/ACCESSIBILITY_TESTS.md`
- `docs/15-launch/LAUNCH_CONTENT_FREEZE.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
