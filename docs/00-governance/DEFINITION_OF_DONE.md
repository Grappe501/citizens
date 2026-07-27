# Definition of Done

**Project:** Citizens / Citizens United Arkansas Initiative
**Document status:** Binding acceptance reference
**Canonical root:** `H:\citizens`
**Related:** `SCOPE_BOUNDARIES.md`, `DOCUMENTATION_GATE.md`, `PROJECT_CHARTER.md`, `GIT_AND_DEPLOYMENT_PROTOCOL.md`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Purpose

“Done” means measurable acceptance for a phase or slice—not vibes, not partial scaffolding mistaken for launch, and not unauthorized code.

---

## Governance slice (including Phase -1)

Done when the authorized governance slice’s acceptance criteria are met and status documents tell the truth about remotes, gate state, and blockers.

### Phase -1 complete only when

Phase -1 is complete only when:

1. All required governance files exist.
2. H-drive scripts exist.
3. Governance validation passes.
4. H-drive compliance report exists.
5. Project status is updated.
6. Git is initialized or safely recognized.
7. Existing Git state is preserved.
8. GitHub status is accurately reported.
9. Netlify status is accurately reported.
10. No application code is created.

If any item fails, Phase -1 is not complete—even if many documents were written.

---

## Documentation phase

Done when:

- Required governance, vision, research, content, IA, UX, design, data, forms, admin, technical, security, privacy, accessibility, testing, deployment, launch, and future-expansion docs exist for the launch blueprint at the depth the active phase requires
- Indexes and navigation READMEs are useful (not title-only shells)
- Gate banners remain accurate while closed
- Documentation gate audit can be executed against a complete set when Phase 6 is reached
- Progress bars in `PROJECT_STATUS.md` reflect reality

---

## Research phase

Done when:

- Source hierarchy is defined (primary, authoritative analysis, secondary explanation, advocacy, unverified lead, archived)
- Legal claims register covers material public claims
- Primary authorities are identified for *Citizens United*, Arkansas process, and comparative case studies called for by the master plan
- Arkansas verification checklist exists
- Critical procedural claims are dated and sourced before publication
- Phase rules against premature downloads/findings were respected until research collection was authorized

---

## Content phase

Done when:

- Content matrix covers all launch routes
- Landing-page and drill-down blueprints are complete
- Plain-language and CTA standards exist
- Required distinctions among opposition, state responses, federal reform, Arkansas legislation, and initiative/referendum powers are documented
- Material claims are citation-backed and legally reviewed before public release
- No prohibited nullification/overturn claims appear

---

## Design phase

Done when:

- Visual direction and tokens are documented
- Component inventory covers launch UI
- Trust patterns are specified
- Mobile-first requirements are documented
- Accessibility-related design constraints for WCAG 2.2 AA target are captured

---

## Data and forms phase

Done when:

- Conceptual data model uses one person record with many roles/actions/consents (as planned)
- Launch forms are specified (including pledge, volunteer, leadership, town-hall interest, legislative-action interest, and related join/intake as scoped)
- Consent language is defined and non-preselected
- Validation, privacy notices, spam posture, and data mapping are documented
- Future compatibility reservations for deferred volunteer platform are documented
- Retention and deletion rules are documented
- Provider/architecture choices needed before build are recorded in ADRs

---

## Technical architecture phase

Done when:

- Application, data-access, auth, forms, email/SMS posture, analytics, admin, and deployment architecture are documented to launch depth
- Security and privacy models are documented
- Testing requirements are documented
- H-drive and GitHub→Netlify paths are specified
- Future-expansion boundaries are explicit
- No unauthorized application implementation has begun while the gate is closed

---

## Implementation phase

Done when (only after documentation gate PASS and Steve authorization):

- Authorized slices implement the documented blueprint without silent scope expansion
- Validations required for each slice pass
- Secrets remain out of Git
- Accessibility and privacy rules are enforced in shipped surfaces
- Admin remains intake-and-review scope unless Steve expands scope
- Commits and pushes follow `GIT_AND_DEPLOYMENT_PROTOCOL.md`
- BUILD RETURNs remain truthful

---

## Launch phase

Done when:

- An Arkansas resident can complete the success definition in the Master Build Plan (education → options → action → confirmation → trust)
- Organizers can review intake, county coverage, consent, and exports
- Citation and legal-review expectations for published claims are satisfied
- Accessibility target commitments for launch journeys are met
- GitHub-to-Netlify production path is healthy
- Deferred volunteer-management platform remains unshipped unless explicitly authorized

---

## Interaction-level done (Burt)

Each authorized slice is done when:

- Files are written under `H:\citizens`
- Validation required for the slice has run
- `PROJECT_STATUS.md` / `CHANGELOG.md` updated when material
- Changes committed
- Pushed when remote exists
- Structured BUILD RETURN completed per `CURSOR_RETURN_PROTOCOL.md`
- Documentation gate and implementation authorization stated accurately
- Steve action required is `None` unless an unavoidable account-level action exists

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
