# Scope Boundaries

**Project:** Citizens / Citizens United Arkansas Initiative
**Document status:** Binding
**Canonical root:** `H:\citizens`
**Related:** `PROJECT_CHARTER.md`, `CHANGE_CONTROL_PROTOCOL.md`, `DOCUMENTATION_GATE.md`, `DEFINITION_OF_DONE.md`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Purpose

This document separates what the first public release may include, what is explicitly deferred, and what Phase -1 must not touch. Silent expansion is prohibited.

---

## Launch scope

- Public educational website
- Landing page
- Drill-down pages
- Source library
- Pledge intake
- Volunteer intake
- Leadership intake
- Town-hall interest
- Legislative-action interest
- County classification
- Basic secure administrative intake review

Launch also implies the supporting disciplines called for by the master plan for a polished first release: citation and legal-review system, mobile-first accessibility targeting WCAG 2.2 AA, privacy/terms/accessibility pages, consent capture as designed, GitHub-to-Netlify deployment, and admin-ready data architecture for intake review—not a full volunteer-management platform.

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

Launch admin is an **intake-and-review console**, not a complete volunteer-management platform.

---

## Deferred scope

- Full volunteer CRM
- Shift scheduling
- Turf
- Petition circulation management
- Phone banking
- Peer-to-peer texting
- Automated communications
- Volunteer accounts
- Advanced role permissions
- Training platform
- Internal messaging
- Canvass management
- Petition signature validation
- Voter-file matching
- Donor-management platform
- Full campaign operating system

These capabilities may be anticipated in architecture and future-expansion documents but are **not built** in the first release. During the 24-hour sprint, Burt and Ernie must not add deferred features “because there is time.” New ideas are logged under future expansion or decision records; they are not implemented until Steve authorizes a scope change.

---

## Prohibited Phase -1 scope

- Any application code
- Any framework installation
- Any database
- Any form handler
- Any live deployment
- Any production domain work

Phase -1 establishes governance, H-drive controls, documentation structure, Git discipline, and deployment protocols only. It does **not** authorize website code.

---

## Explicit claim and product exclusions

- Claims that Arkansas can directly nullify or overturn a U.S. Supreme Court decision
- Unverified Arkansas procedural statements published as settled fact
- Public display of private supporter data
- Paid-canvasser workflows (citizen-powered commitment; no paid-canvasser program in launch product)
- Out-of-state money solicitation flows that contradict published funding principles
- Scope expansion into deferred volunteer-platform features without Steve’s explicit written approval

---

## Required public distinctions (scope of messaging)

Launch content must distinguish:

- Opposition to the effects of *Citizens United*
- Lawful state-level responses
- Federal constitutional reform
- Arkansas legislative advocacy
- Arkansas ballot initiative and referendum powers

Do **not** state that Arkansas can directly nullify or overturn a U.S. Supreme Court decision.

---

## Change control for scope

Any proposed expansion requires:

1. Written note in `docs/17-decisions/` and/or `PROJECT_STATUS.md` (and future-expansion docs when appropriate)
2. Steve approval
3. Update to this document and related launch checklist / master plan sections

See `CHANGE_CONTROL_PROTOCOL.md`.

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
