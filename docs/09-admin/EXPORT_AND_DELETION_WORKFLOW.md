# Export and Deletion Workflow

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 planning for CSV export and personal-data deletion/erasure operations in launch admin. No export/deletion tooling implemented. Retention numeric periods remain pending counsel/privacy approval as noted in data retention docs; completeness of legal review not claimed. Gate closed; implementation not authorized.

## Purpose

Define safe, auditable export and deletion procedures so organizers can work with intake data and honor removal requests without leaking private addresses publicly, fabricating consent, or scattering uncontrolled copies.

## Scope

- Export purposes, contents, role permissions, logging, and handling rules
- Deletion/erasure request verification and execution steps
- Relationship to consent revocation (distinct from deletion)
- Backup and quarantine interactions at planning level
- Explicit statement that exports remain private

## Out of scope

- Implementing export APIs or self-service account deletion portals now
- Propagating deletes into deferred CRM systems that are not launch-authorized (future requirement when those systems exist)
- Using export files as a substitute public open-data portal of supporters

## Dependencies

- `LAUNCH_ADMIN_SCOPE.md`, `ROLE_MODEL_PLAN.md`, `RECORD_REVIEW_WORKFLOW.md`
- `../07-data/DATA_RETENTION_AND_DELETION.md`, `PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `../08-forms/CONSENT_LANGUAGE_PLAN.md`
- `../11-security-privacy/` (planned)

## Decisions already made

- CSV export is a launch-allowed capability for authorized roles with logging.
- Exports include private fields as needed for organizing and must be stored/handled as sensitive—never published to public county pages or Git.
- Quarantined spam rows excluded from default exports unless an Owner explicitly includes them for abuse analysis.
- Deletion requests arrive via privacy contact process at launch (public accounts not default).
- Consent revocation ≠ full deletion; both are supported as distinct operations.
- No workflow publishes addresses.
- Deferred volunteer platform deletion fan-out is future work, not launch scope.

## Open questions

- Exact CSV column sets per export preset (all people vs leadership only).
- Identity verification strength for email-only deletion requests.
- Maximum export row caps and async export needs.

## Required outputs

### Export workflow

```text
Authorized role selects filters
→ Chooses export preset
→ Confirms understanding that file contains private PII
→ System generates CSV
→ Log: who, when, filters, row count, preset
→ Download over authenticated session
→ Organizer stores per data-handling rules (encrypted drive / limited share)
```

### Export content principles

| Include | Exclude by default |
|---|---|
| Name, email, phone, ZIP, county, roles, statuses, consent flags/timestamps, form source | Admin password hashes, raw spam payloads, secrets |
| Pledge version IDs | Unrelated analytics secret keys |
| Address fields if collected and preset needs them | Publishing-oriented “public bio” fields (none at launch) |

Street addresses in an export remain private data in a file—not public web data.

### Deletion workflow

```text
Request received (privacy contact)
→ Log request
→ Verify requester controls the email/phone on file (documented challenge)
→ Offer export copy if requested and policy allows
→ Execute delete or irreversible de-identification in production DB
→ Update aggregates that would otherwise re-identify
→ Resolve duplicate links
→ Log completion actor/time
→ Confirm to requester without leaking other persons’ data
```

### Consent revocation subprocess

```text
Verified channel withdrawal
→ Set revocation timestamp for channel
→ Suppress future sends
→ Retain audit of prior consent as required for proof
→ Confirm to user when channels exist
```

### Failure handling (planning)

- Failed export: show error; do not create partial public artifact.
- Failed deletion: escalate to Owner; do not claim success.
- Accidental export leak: follow security incident process (planned in security docs); notify Steve.

### Prohibitions

- Emailing unencrypted exports to large distribution lists casually.
- Committing CSVs to the repository.
- “Export to public website.”
- Bulk-checking consent on export/import.

## Acceptance criteria

- Export and deletion steps, logging, consent distinction, private handling of addresses, and deferred CRM fan-out exclusion are documented.
- Gate closed; not implemented.

## Documentation-gate impact

Supports privacy, security, and admin audits. Public privacy policy text still required later. Gate remains CLOSED.

## Related documents

- `../07-data/DATA_RETENTION_AND_DELETION.md`
- `ROLE_MODEL_PLAN.md`
- `LAUNCH_ADMIN_SCOPE.md`
- `../07-data/PUBLIC_PRIVATE_DATA_BOUNDARY.md`
- `FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md`

### Planning notes — legal accuracy risks

Do not assert specific statutory deletion timelines in user emails until counsel-approved policy exists.

### Planning notes — privacy

Exports are the highest-volume leak risk—treat accordingly.

### Planning notes — accessibility

Confirmation dialogs and request instructions must be clear when implemented.

### Planning notes — future compatibility

Deletion events keyed by Person ID enable later system subscribers.

### Planning notes — public trust

Honoring deletion/unsubscribe is mandatory credibility.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
