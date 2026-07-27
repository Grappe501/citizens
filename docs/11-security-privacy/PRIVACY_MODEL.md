# Privacy Model

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 privacy model for launch collection, use, sharing, retention, and visitor expectations. Planning artifact; does not publish final legal privacy policy text by itself (policy pages are content deliverables under launch readiness).

## Purpose

Translate charter privacy commitments into an operable model: what categories of data exist, why they are collected, who may access them, how long they are retained, and how rights/requests will be handled at launch—so forms, admin, analytics, and tests stay aligned.

## Scope

- Data categories for launch people classifications (supporter, pledge, volunteer, leadership, town-hall, legislative interest)
- Purpose limitation and minimization rules
- Access roles (public, submitter echo, admin, Steve)
- Retention and deletion expectations at planning level
- Relationship to public privacy/terms pages
- Analytics and logging privacy constraints

## Out of scope

- Implementing privacy request automation portals
- Selling or renting supporter lists
- Building a full preference center equivalent to deferred communications platforms
- Final statutory legal opinion substituting for counsel review where Steve requires it

## Dependencies

- `PROJECT_CHARTER.md`
- `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `CONSENT_AND_COMMUNICATION_RULES.md`
- `docs/07-data/` and `docs/08-forms/` planning
- `docs/10-technical-architecture/ANALYTICS_PLAN.md`
- `ADMIN_ACCESS_SECURITY.md`

## Decisions already made

1. Minimize collection to launch needs.
2. Keep private supporter data off public pages.
3. Capture consent for email/text/phone without preselected consent.
4. Document retention and deletion expectations before launch implementation.
5. Exclude secrets from Git.
6. Launch admin may review intakes, update status, note, warn on duplicates, and export CSV under policy—not run a full CRM.

## Open questions

1. Exact retention periods per record type (pledge vs volunteer vs leadership) awaiting Steve policy confirmation before implementation.
2. Whether deletion requests at launch are manual-admin fulfillment only or semi-automated.
3. Whether county-level public aggregates will be published and at what minimum-n suppression threshold.
4. What contact channel Steve designates for privacy requests on the public privacy page.

## Required outputs

### Data category model

| Category | Examples | Primary purposes |
|---|---|---|
| Identity & contact | Name, email, phone, locality/county | Intake, follow-up with consent |
| Participation intent | Pledge, volunteer interests, leadership application fields | Organizing readiness (manual) |
| Consent records | Channel, purpose, timestamp, language version | Compliance and preference enforcement |
| Admin operational | Status, notes, duplicate flags | Intake review |
| Technical | Security logs, coarse analytics | Integrity and reliability |
| Public educational | Pages, citations | Education (not PII) |

### Rules

1. **Purpose limitation:** Launch data is for education support and intake review, not for deferred automated canvassing stacks.
2. **Minimization:** Do not collect fields “for the future platform” unless Steve explicitly approves them as launch-necessary.
3. **Access:** Public sees educational content only; admins see intakes under auth; exports are privileged events.
4. **Sharing:** No sale/rent of personal data; processors (hosting, email) only under agreements and minimization.
5. **Retention:** Define per-type periods in data docs before go-live; suppress or delete per policy.
6. **Transparency:** Public privacy page must match this model’s substance.

### Submitter expectations

- Clear notice before submit
- Honest statement of what happens next (manual review vs immediate automated blasts—launch must not imply deferred automation exists)
- Path to contact for privacy concerns

## Acceptance criteria

- Categories, purposes, and access rules are explicit
- Minimization forbids silent deferred-platform field creep
- Consent model is referenced, not contradicted
- Analytics/logging constraints align with analytics plan
- Retention/deletion are acknowledged as pre-implementation requirements

## Documentation-gate impact

Privacy model is a mandatory privacy-domain gate input. Policy page copy and implementation must not diverge without change control after PASS.

## Related documents

- `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `CONSENT_AND_COMMUNICATION_RULES.md`
- `THREAT_MODEL.md`
- `docs/10-technical-architecture/ANALYTICS_PLAN.md`
- `docs/13-testing/FORM_AND_DATA_TESTS.md`
- `docs/15-launch/LEGAL_VERIFICATION_GATE.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
