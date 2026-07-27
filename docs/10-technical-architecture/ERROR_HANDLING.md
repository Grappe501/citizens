# Error Handling

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 plan for user-facing errors, operator-facing failures, and observability expectations. Planning only; no logging stack is finalized here.

## Purpose

Specify how the launch product must behave when forms fail, pages are missing, admin actions error, integrations are unavailable, or Burt’s validation/deploy path fails—so visitors see clear, non-leaky messages and operators get actionable evidence without exposing secrets or private data.

## Scope

- Public site error classes (not found, validation, server/unavailable)
- Intake form error and success messaging rules
- Admin console error and conflict handling (including duplicate warnings)
- Integration failure posture (email, auth, analytics) when those exist
- Logging/observability principles and PII redaction
- Alignment with Burt BUILD RETURN / deployment failure reporting

## Out of scope

- Choosing a specific APM or log vendor
- Implementing error pages or exception middleware
- Automated incident paging product selection
- Deferred platform workflows (scheduling failures, canvass sync errors)

## Dependencies

- `SYSTEM_CONTEXT.md`, `ENVIRONMENT_MODEL.md`, `INTEGRATION_BOUNDARIES.md`
- Forms and data plans under `docs/07-data/`, `docs/08-forms/`
- `docs/11-security-privacy/INCIDENT_RESPONSE_PLAN.md`
- `docs/00-governance/FAILURE_AND_RECOVERY_PROTOCOL.md`
- `docs/00-governance/CURSOR_RETURN_PROTOCOL.md`
- Accessibility form rules under `docs/12-accessibility/`

## Decisions already made

1. User-facing errors must be understandable to non-lawyers and must not expose stack traces, secrets, or other users’ PII.
2. Form validation errors must be associated with fields and remain accessible (see form accessibility rules).
3. Burt reports blockers truthfully; Steve is not asked to run routine remediation commands.
4. H-drive verification failures stop nonessential dependent work; unrelated C: cleanup is forbidden.
5. False success reporting for GitHub/Netlify is prohibited.
6. Security-relevant failures feed the incident response plan when they meet incident criteria.

## Open questions

1. What public status-page or outage notice pattern will Steve approve for production incidents?
2. Which error events require admin notification versus silent logging at launch?
3. What retention window applies to application and edge logs containing metadata about intakes?
4. How should duplicate-intake warnings be phrased to avoid confirming sensitive associations to unauthorized parties?

## Required outputs

### Public error classes

| Class | Visitor experience | Must not include |
|---|---|---|
| Not found | Clear page with path back to home/nav | Internal routes for admin |
| Validation | Inline field errors + summary | Raw schema/provider errors |
| Rate limit / abuse | Calm retry guidance | Evidence of other users’ activity |
| Service unavailable | Apology + retry; optional contact path | Secret or host internals |
| Permission denied (admin) | Re-auth or access denied | Existence details about other records beyond policy |

### Form and admin rules

1. Success states confirm receipt without echoing unnecessary PII on shared screens.
2. Network failures preserve user-entered data where feasible (implementation detail later) and explain next step.
3. Admin duplicate warnings are for authenticated reviewers; public forms must not become an oracle for “is this person already in the database?” beyond Steve-approved messaging.
4. CSV export failures must not leave partial files in public locations.

### Logging principles

- Log enough to diagnose; redact email, phone, address, and free-text notes in shared logs where possible.
- Separate security audit events (login failures, export actions) from routine request noise.
- Local logs live under `H:\citizens\logs` during development work.
- Preview and production logging must be environment-tagged.

### Operator / Burt failures

Follow `FAILURE_AND_RECOVERY_PROTOCOL.md` and report via BUILD RETURN fields for validation, H-drive, GitHub, and Netlify.

## Acceptance criteria

- Error classes cover public, form, admin, and integration boundaries
- PII/secret leakage prohibitions are explicit
- Accessibility-compatible error announcement expectations are referenced
- No vendor is locked as final logging stack
- Incident handoff criteria point to `INCIDENT_RESPONSE_PLAN.md`

## Documentation-gate impact

Required technical-architecture and security-adjacent planning input. Does not authorize implementing monitoring agents or error UI.

## Related documents

- `ANALYTICS_PLAN.md`
- `docs/11-security-privacy/INCIDENT_RESPONSE_PLAN.md`
- `docs/12-accessibility/FORM_ACCESSIBILITY_RULES.md`
- `docs/13-testing/FORM_AND_DATA_TESTS.md`
- `docs/00-governance/FAILURE_AND_RECOVERY_PROTOCOL.md`
- `docs/14-deployment/DEPLOYMENT_RETURN_FORMAT.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
