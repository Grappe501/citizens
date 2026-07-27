# Definition of Done

**Project:** Citizens  
**Document status:** Binding acceptance reference  

---

## Documentation

Done when:

- Required governance, vision, research, content, IA, UX, design, data, forms, admin, technical, security, accessibility, testing, deployment, launch, and future-expansion docs exist for the launch blueprint
- Documentation gate audit returns PASS
- Indexes and status bars reflect reality

## Research

Done when:

- Source hierarchy is defined
- Legal claims register covers material public claims
- Primary authorities identified for *Citizens United*, Arkansas process, Hawaii, and Montana case studies
- Arkansas verification checklist exists and critical procedural claims are dated and sourced before publication

## Design

Done when:

- Visual direction and tokens are documented
- Component inventory covers launch UI
- Trust patterns are specified
- Mobile-first requirements are documented

## Forms

Done when:

- Launch forms are specified (join, pledge, volunteer, leadership, town hall, legislative contact report)
- Consent language is defined and non-preselected
- Validation, privacy notices, spam posture, and data mapping are documented

## Database

Done when:

- Conceptual model uses one person record with many roles/actions/consents
- Future compatibility reservations are documented
- Retention and deletion rules are documented
- Provider decision is recorded in an ADR before implementation

## Deployment

Done when:

- GitHub repository connected
- Netlify automatic deploy connected
- Environment model documented
- Rollback path documented
- Production deploy healthy for launch

## Content

Done when:

- Content matrix covers all launch routes
- Landing-page blueprint is complete
- Plain-language and CTA standards exist
- Material claims are citation-backed and legally reviewed before public release

## Accessibility

Done when:

- WCAG 2.2 AA target documented
- Key journeys keyboard-accessible
- Forms labeled with useful errors
- Map/chart text alternatives planned and implemented at launch

## Security

Done when:

- Threat model and privacy model documented
- Public/private data boundary enforced
- Admin authentication planned and implemented at launch
- Secrets excluded from Git

## Launch

Done when an Arkansas resident can complete the success definition in the Master Build Plan (education → options → action → confirmation → trust), and the organizing team can review intake, county coverage, consent, and exports—without shipping the deferred volunteer platform.

## Interaction-level done (Burt)

Each authorized slice is done when:

- Files are written under `H:\citizens`
- Validation required for the slice has run
- `PROJECT_STATUS.md` / `CHANGELOG.md` updated
- Changes committed
- Pushed when remote exists
- Structured return completed
