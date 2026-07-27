```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Landing Page Blueprint

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This blueprint plans the 25-section landing sequence. It is not final public copy, does not complete research, and does not authorize implementation.

## Purpose

Specify the one-job-per-section sequence for the eventual home page so narrative, CTAs, legal limits, trust commitments, and action entry points appear in a controlled order—especially pairing “what changed” with “what did not change.”

## Scope

- Ordered 25-section planning blueprint with section job, audience intent, primary CTA hints, and guardrail notes.
- Mapping to provisional in-page anchors and related routes.
- Explicit hard-boundary requirements for sections 5 and related FAQ pointers.
- Constraints against cramming secondary marketing modules into the hero.

## Out of scope

- Final headlines, body copy, imagery, or motion specs.
- Component implementation or CMS blocks.
- Completed Hawaii/Montana findings inside sections 8–9.
- Authorization to build the page.

## Dependencies

- `MASTER_BUILD_PLAN.md` §9.
- `MOVEMENT_NARRATIVE.md`, `MESSAGE_GUARDRAILS.md`, `PUBLIC_TRUST_COMMITMENTS.md`.
- `CTA_LIBRARY_PLAN.md`, `MASTER_CONTENT_MATRIX_SPEC.md`.
- Research completion standard for claim-bearing sections.
- `PROVISIONAL_SITE_MAP.md`.

## Decisions already made

- Landing uses the 25-section sequence from the master plan.
- Hero budget stays lean: brand/initiative identity, one headline job, one supporting sentence job, one CTA group job, one dominant visual plan—without stats strips or floating claim badges (detailed visual system later).
- Section 5 and FAQ reinforcement must teach that a state cannot unilaterally overturn a U.S. Supreme Court holding by ordinary state legislation or a state constitutional amendment alone.
- Sections 8–9 are comparative teasers linking to case-study routes, not nullification proofs.
- Sections 14–15 carry planned trust commitments (no paid canvassers; funding principles).
- Forms referenced in sections 17–19 are planning entry points; form schemas arrive in later doc phases.

### Legal accuracy risks

Hero or central-promise wording that implies Arkansas overturns *Citizens United*; teaser sections overstating Hawaii/Montana; network-goal section implying legal power.

### Privacy implications

Pledge/volunteer/leadership sections must plan consent-aware entry, not dark patterns.

### Accessibility implications

Section headings must be unique and sequential; CTA groups keyboard-friendly in later UX; avoid information only in images.

### Future compatibility implications

Section IDs `#01`–`#25` should remain stable for matrix joins even if copy changes.

### Public trust implications

Trust sections appear before or with action forms—not only in the footer.

## Open questions

- Exact hero CTA pairing (Learn vs Join) after Steve review.
- Whether town-hall section is interest-only or includes dates when available.
- Depth of county coverage module at launch versus link-out to `/counties`.

## Required outputs

- Full 25-section blueprint with jobs and guardrails.
- Cross-links to related routes and matrix section IDs.
- Hard-boundary callouts on sections 5 and 23 (FAQ).

## Acceptance criteria

- All 25 sections listed with substantive planning jobs (no placeholder filler phrases).
- Hard boundary embedded in section 5 planning.
- Blueprint labeled planning-not-final-copy; gate CLOSED; no implementation authorization.

## Documentation-gate impact

Landing blueprint is part of the content-outline gate family. Completing this blueprint does not open the gate. Gate remains CLOSED.

## Related documents

- `MASTER_BUILD_PLAN.md` §9
- `docs/01-vision/MOVEMENT_NARRATIVE.md`
- `docs/03-content/CTA_LIBRARY_PLAN.md`
- `docs/03-content/MASTER_CONTENT_MATRIX_SPEC.md`
- `docs/04-information-architecture/NAVIGATION_MODEL.md`

---

## 25-section sequence (planning blueprint)

### 1. Hero
- **Job:** Establish initiative identity and the education-first invitation to learn and join.
- **CTA hint:** Learn What Happened; Join the Network.
- **Guardrail:** No overturn/nullify claim in hero.

### 2. Central promise
- **Job:** State what the site helps an Arkansas resident do (understand, explore lawful options, participate).
- **Guardrail:** Promise education and organizing—not state erasure of Supreme Court holdings.

### 3. Plain-language explanation
- **Job:** Short explanation of *Citizens United* with link to `/citizens-united`.
- **CTA hint:** See What the Court Decided.

### 4. What changed
- **Job:** Summarize commonly taught changes after the ruling—only with sourced claim slots.
- **Guardrail:** Distinguish holdings from aftermath; qualify.

### 5. What did not change
- **Job:** Teach limits, including that **a state cannot unilaterally overturn a U.S. Supreme Court holding by ordinary state legislation or a state constitutional amendment alone.**
- **CTA hint:** See `/arkansas-options/legal-limits`.
- **Guardrail:** HARD_BOUNDARY mandatory.

### 6. Why it matters in Arkansas
- **Job:** Localize stakes for Arkansas residents without false legal remedies.
- **CTA hint:** Explore Arkansas Options.

### 7. Arkansas citizens’ options
- **Job:** Map pathway types (legislative, initiative/referendum education, federal pathways) as distinct.
- **Related:** `/arkansas-options/overview`.

### 8. Hawaii example
- **Job:** Teaser to `/states/hawaii` as case study; no nullification story.
- **Guardrail:** Comparative only.

### 9. Montana example
- **Job:** Teaser to `/states/montana` as case study; no nullification story.
- **Guardrail:** Comparative only.

### 10. Legislative path
- **Job:** Invite deeper reading on legislative advocacy options with qualifications.
- **Related:** `/arkansas-options/legislative-path`.

### 11. Citizen initiative path
- **Job:** Introduce initiative education and process links without guaranteeing ballot placement.
- **Related:** `/arkansas-options/initiative`, `/arkansas-process/*`.

### 12. Referendum network vision
- **Job:** Explain referendum concept and network readiness framing, qualified by Arkansas law verification status.
- **Related:** `/arkansas-options/referendum`.

### 13. 60,000-person network goal
- **Job:** Organizing aspiration and participation invitation.
- **Guardrail:** Not a legal threshold that changes federal holdings.

### 14. No-paid-canvasser commitment
- **Job:** Trust beat linking to `/about/no-paid-canvassers`.

### 15. No-out-of-state-money commitment
- **Job:** Trust beat linking to `/about/funding-principles` (final policy language pending Steve).

### 16. Choose-your-role section
- **Job:** Route visitors into pledge, volunteer, lead, legislator contact, town hall, county paths.

### 17. Pledge form
- **Job:** Entry to `/take-action/pledge` (form planning later); consent-aware.

### 18. Volunteer form entry
- **Job:** Entry to `/take-action/volunteer`.

### 19. Leadership recruitment
- **Job:** Entry to `/take-action/lead`; set launch-scope expectations.

### 20. County coverage
- **Job:** Motivate geographic participation; link `/counties`.

### 21. Town-hall announcement
- **Job:** Interest/announcement pattern; link `/take-action/host-a-town-hall`.

### 22. Research and source library
- **Job:** Invite verification mindset; link `/research/source-library`.

### 23. Frequently asked questions
- **Job:** Answer high-frequency questions; reinforce hard boundary and pathway distinctions.
- **Related:** `/citizens-united/frequently-asked-questions` and/or on-page FAQ subset.

### 24. Closing call to action
- **Job:** Single closing action cluster without new claims.

### 25. Footer legal and privacy links
- **Job:** Privacy, terms, accessibility, About contact, legal-limits link as appropriate in footer model.

---

## Section-to-matrix IDs

Use `landing:#01-hero` through `landing:#25-footer-legal-and-privacy-links` in `MASTER_CONTENT_MATRIX_SPEC.md`.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
