# Person Identity and Deduplication

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 planning for identity keys and duplicate handling. No identity service implementation. Research not claimed complete. Gate closed; implementation not authorized.

## Purpose

Ensure one human can hold many roles without fragmenting into disconnected pledge/volunteer/leader databases, while handling duplicate submissions safely without leaking other people’s private data or auto-merging destructively.

## Scope

- Identity keys and matching signals for launch
- Duplicate detection warnings for public forms and admin review
- Merge/split policy principles
- Account posture at launch (public users typically have no accounts)
- Enumeration and privacy constraints in messaging

## Out of scope

- Building auth for public supporter accounts (not launch-default)
- Voter-file matching or commercial identity graphs (deferred / not launch-authorized)
- Implementing merge UIs beyond planning for admin warnings
- Public person search directories

## Dependencies

- `DATA_STRATEGY.md`, `CONCEPTUAL_ENTITY_MODEL.md`
- `../05-user-experience/ERROR_AND_CONFIRMATION_EXPERIENCE.md`
- `../08-forms/FORM_SECURITY_AND_SPAM_PLAN.md`
- `../09-admin/RECORD_REVIEW_WORKFLOW.md`
- `PUBLIC_PRIVATE_DATA_BOUNDARY.md`

## Decisions already made

- Email is the primary soft identity key for launch intake; normalize case and trivial whitespace.
- Phone is a secondary signal when present; formatting normalization planned (exact storage format to be locked in an ADR).
- Duplicate status on Person supports admin warnings; automatic silent merges are disallowed without documented rules and preferably human confirmation.
- Public duplicate messaging must not reveal another person’s name, address, phone, or prior roles.
- Users may submit another role later with the same email; the system should attach roles to one Person when matched confidently.
- Public users do not receive accounts at launch unless later approved; admin users authenticate separately.
- Street address is never a public identity display field and is a weak merge key alone.
- Deferred CRM identity features (household graphs, voter IDs) are not launch-authorized.

## Open questions

- Exact normalization rules for plus-address emails and common provider aliases.
- Whether phone-only submissions (no email) are allowed on any form—default planning prefers email required on intake forms.
- Confidence thresholds for auto-link vs warn-only.
- How to handle two real people sharing an email (family)—prefer admin note + careful merge refusal.

## Required outputs

### Matching signals

| Signal | Strength | Use |
|---|---|---|
| Normalized email | Strong | Primary match |
| Normalized phone + email | Stronger confirmation | Support merge confidence |
| Name + ZIP + email mismatch | Conflict | Warn; do not auto-overwrite |
| Name alone | Weak | Never merge solely on name |
| Address alone | Weak / sensitive | Not public; careful admin use only |

### Public form behavior

```text
Submit with email already known
→ Soft warning or silent attach per form rules
→ Do not display prior private fields to the browser beyond what the user just entered
→ Admin sees duplicate warning flag
```

Preferred planning posture: allow continued submission for additional roles; flag duplicate for admin; avoid account-enumeration phrasing like “this email is registered to Jane Doe at 123 Main St.”

### Admin behavior

- Duplicate warning on record lists and detail panes.
- Tools for compare-and-merge reserved for authorized roles; merge writes audit note.
- Split/wrong-merge recovery process documented under failure/recovery when implemented later.

### Data integrity rules

- Prefer additive role events over deleting prior pledges when attaching.
- Consent records remain append-friendly; revocation is a new fact, not silent rewriting of history without audit.
- Leadership review notes stay admin-only across merges.

## Acceptance criteria

- Email-primary identity, anti-enumeration messaging, no automatic destructive merges, and no public address identity are specified.
- Deferred voter-file matching excluded.
- Gate closed.

## Documentation-gate impact

Supports data-model, privacy, security, and admin workflow audits. Gate remains CLOSED.

## Related documents

- `CONCEPTUAL_ENTITY_MODEL.md`
- `DATA_STRATEGY.md`
- `../09-admin/RECORD_REVIEW_WORKFLOW.md`
- `../08-forms/FORM_SECURITY_AND_SPAM_PLAN.md`
- `PUBLIC_PRIVATE_DATA_BOUNDARY.md`

### Planning notes — legal accuracy risks

Identity systems must not be marketed as government ID verification.

### Planning notes — privacy

Duplicate UX is a classic PII leak surface; suppress cross-user data.

### Planning notes — accessibility

Duplicate warnings must be keyboard and screen-reader perceivable in later UI.

### Planning notes — future compatibility

Stable Person IDs survive CRM expansion; avoid encoding role-specific primary keys as people.

### Planning notes — public trust

People who volunteer twice should feel remembered, not exposed or punished.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
