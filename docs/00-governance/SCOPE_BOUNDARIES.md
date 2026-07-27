# Scope Boundaries

**Project:** Citizens  
**Document status:** Binding for the 24-hour launch sprint  
**Related:** `docs/09-admin/FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md` (Phase 0+)  

---

## Launch scope (in)

- Educational landing page and drill-down library
- Pledge, volunteer, and leadership intake
- Town-hall interest and legislative-action reporting intake
- Arkansas county coverage (public aggregates + admin detail)
- Admin-ready data architecture
- GitHub-to-Netlify deployment
- Citation and legal-review system
- Mobile-first accessibility targeting WCAG 2.2 AA
- Privacy, terms, and accessibility pages
- Consent capture for email/text/phone as designed

### People classifications allowed at launch

- Supporter
- Pledge signer
- Volunteer
- Leadership applicant
- Town-hall host / interest
- Legislative action participant

### Admin capabilities allowed at launch

- Secure login
- Dashboard totals
- Recent signups
- Record review for pledges, volunteers, leadership, town halls
- County coverage views
- Search, filters, status updates, notes
- CSV export
- Duplicate warning
- Consent review

## Deferred scope (explicitly out of launch)

- Full volunteer-management platform
- Volunteer shift scheduling
- Full relational organizing tools
- Turf assignment
- Canvassing routes
- Phone banking
- Peer-to-peer texting
- Advanced training management
- Internal team messaging
- Volunteer hour tracking
- Complex permissions matrices beyond launch admin roles
- Automated campaign sequences
- Full constituent relationship management

These capabilities are anticipated in architecture (`docs/07-data/FUTURE_COMPATIBILITY.md` and `docs/16-future-expansion/`) but **not built** in the first release.

## Explicit exclusions during the sprint

- Claims that Arkansas can directly overturn a U.S. Supreme Court decision by state act alone
- Unverified Arkansas procedural statements
- Public display of private supporter data
- Paid-canvasser workflows (commitment is citizen-powered; no paid-canvasser program in launch product)
- Out-of-state money solicitation flows that contradict published funding principles (details in vision/content docs)
- Scope expansion into deferred volunteer-platform features without Steve’s explicit written approval

## No-scope-expansion rule

During the 24-hour sprint, Burt and Ernie must not add deferred features “because there is time.” New ideas are logged under future expansion or decision records; they are not implemented until Steve authorizes a scope change.

## Future volunteer-management boundary

Launch admin is an **intake-and-review console**, not a complete volunteer-management platform. Data model must remain compatible with later phases without implementing those phases now.

## Change control

Any proposed expansion requires:

1. Written note in `docs/17-decisions/` or `PROJECT_STATUS.md`
2. Steve approval
3. Update to this document and launch checklist
