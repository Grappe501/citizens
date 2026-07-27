# Data Retention and Deletion

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 retention and deletion planning. Numeric retention periods remain subject to legal/privacy review and are framed as decision requirements—not finalized counsel opinions. Research and counsel review not claimed complete. No deletion tooling implemented. Gate closed.

## Purpose

Define how long launch intake data should be kept, how consent withdrawal works, how user deletion/export requests are handled, and how backups and admin notes interact with erasure—before any production database exists.

## Scope

- Retention principles by data class
- Consent withdrawal vs full erasure
- User and admin deletion request workflows at planning level
- Export-before-delete expectations
- Backup and soft-delete considerations
- Coordination with admin export/deletion workflows

## Out of scope

- Implementing GDPR/CCPA tooling code paths now
- Automating CRM purge across deferred systems that do not exist
- Guaranteeing jurisdictional legal conclusions without counsel review
- Public self-service account deletion UX beyond contact-based requests at launch (public accounts not launch-default)

## Dependencies

- `DATA_STRATEGY.md`, `CONCEPTUAL_ENTITY_MODEL.md`, `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../09-admin/EXPORT_AND_DELETION_WORKFLOW.md`
- `../08-forms/CONSENT_LANGUAGE_PLAN.md`
- `../11-security-privacy/` privacy model (planned)
- `../00-governance/PROJECT_CHARTER.md`

## Decisions already made

- Retention and deletion expectations must be documented before launch implementation.
- Consent withdrawal stops future communications for that channel without necessarily erasing historical consent audit records needed to prove prior permission—policy must keep proof vs contactability distinct.
- Full deletion requests remove or irreversibly de-identify personal data from production organizing systems per workflow, subject to narrow legal hold exceptions if ever applicable (process to be counsel-reviewed).
- Exports for admin organizing are privileged actions; deletion requests should be logged.
- Public pages never retain public displays of private addresses because they must not display them at all.
- Deferred CRM replicas are not launch-authorized; when they exist later, deletion propagation becomes an additional requirement under change control.
- Soft-delete with restricted access is acceptable interim design if hard delete follows within a defined window—exact window pending review.

## Open questions

- Exact retention durations for inactive supporters, denied leadership applications, and spam-rejected submissions.
- Whether anonymized aggregate county counts retain historical snapshots after person deletion.
- Backup TTL and restore constraints with erasure requests.
- Identity verification steps for email-based deletion requests without over-collecting ID documents.

## Required outputs

### Data class posture

| Class | Retention posture | Deletion notes |
|---|---|---|
| Person contact PII | Keep while organizing relationship active or per published policy | Delete/de-identify on verified request |
| Consent audit | Keep as proof of capture/revocation | Do not use revoked channels for outreach |
| Pledge content | Keep for organizing history unless deletion requested | May anonymize pledge counts |
| Volunteer/leadership packets | Keep through review cycle + policy window | Deny-status records still deletable on request |
| Admin notes | Sensitive; retain with record | Delete with person or scrub |
| Spam blocked payloads | Short retention | Prefer discard |
| Aggregates | May persist without PII | Recompute after deletions |

### Consent withdrawal

```text
User withdraws text consent
→ Record revocation timestamp
→ Suppress text sends
→ Email consent unchanged unless also withdrawn
→ Confirm to user when messaging channels exist
```

Withdrawal is not an error state; it is a success path.

### Deletion request principles

1. Provide a public contact path for data-removal requests (privacy page).
2. Verify control of the email/phone on the record via documented process.
3. Export if the requester wants a copy and policy allows.
4. Delete or de-identify production records; update duplicate links.
5. Log admin action; restrict who can perform erasure.
6. Confirm completion without leaking whether other related people exist.

### Legal hold (planning)

If a legitimate legal hold ever applies, document it; do not invent holds to avoid inconvenient deletions. Counsel review required before asserting hold policy publicly.

## Acceptance criteria

- Distinguishes consent withdrawal vs erasure; requires logging; forbids public address retention-as-display; notes open numeric periods as explicitly “pending counsel/privacy approval” rather than leaving blank placeholders.
- Deferred CRM deletion propagation acknowledged as future work, not launch scope.
- Gate closed.

## Documentation-gate impact

Privacy and launch-readiness audits require this plan. Final public privacy policy text still needed later. Gate remains CLOSED.

## Related documents

- `../09-admin/EXPORT_AND_DELETION_WORKFLOW.md`
- `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../08-forms/CONSENT_LANGUAGE_PLAN.md`
- `../11-security-privacy/README.md`
- `DATA_STRATEGY.md`

### Planning notes — legal accuracy risks

Do not publish precise statutory retention claims until reviewed. Avoid implying compliance certifications the project has not obtained.

### Planning notes — privacy

Minimization reduces deletion burden. Never publicly list who requested deletion.

### Planning notes — accessibility

Deletion request instructions on privacy pages must be clear and keyboard accessible when implemented.

### Planning notes — future compatibility

Erasure APIs should target Person IDs so later systems can subscribe to deletion events.

### Planning notes — public trust

Honoring deletion and unsubscribe requests promptly is core credibility.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
