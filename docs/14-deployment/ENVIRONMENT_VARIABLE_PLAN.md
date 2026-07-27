# Environment Variable Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 catalog of environment variable categories and handling rules for local, preview, and production. Does not contain secret values. Does not create tracked `.env` files with credentials. Final variable names may be refined by stack ADR after selection—this plan defines categories and rules without selecting the stack.

## Purpose

Ensure secrets and configuration are classified, stored outside Git, separated by environment, and reported correctly—so implementation (when authorized) does not leak keys into the client bundle or commit history.

## Scope

- Variable categories: public runtime, server-only secrets, admin auth, data store, messaging, analytics, feature flags
- Storage locations per environment
- Rotation and incident hooks
- Client exposure rules
- Pending-provider placeholders policy (names only, never fake values)

## Out of scope

- Committing real API keys
- Selecting final provider product names as locked stack
- Provisioning production secrets before Steve is ready
- Using env vars to enable deferred platform features silently

## Dependencies

- `ENVIRONMENT_MODEL.md`
- `INTEGRATION_BOUNDARIES.md`
- `NETLIFY_SETUP.md`
- `docs/11-security-privacy/THREAT_MODEL.md`
- `SECURITY_TESTS.md`

## Decisions already made

1. Secrets must not be committed to Git.
2. Production secrets belong in Netlify (or equivalent) when connected.
3. Local secrets remain untracked under H: if used.
4. Public vs server-only configuration must be separated.
5. Preview must not reuse production credentials carelessly.
6. Gate CLOSED; catalog is planning.

## Open questions

1. Final naming convention after stack ADR (e.g., prefix scheme).
2. Which analytics keys are public-by-design vs forbidden.
3. Whether separate Netlify contexts map 1:1 to preview/production.
4. Emergency rotation owner beyond Steve for each secret class.

## Required outputs

### Category catalog

| Category | Examples (names illustrative) | Client-visible? | Store |
|---|---|---|---|
| Public site config | `PUBLIC_SITE_URL` | Yes | Netlify/public env |
| Data store URL/keys | Server database URL, service role keys | No | Netlify secrets / local untracked |
| Admin auth secrets | Client IDs may vary; client secrets never public | Secrets no | Host secret store |
| Transactional messaging | ESP API keys | No | Host secret store |
| Analytics | Public write key only if architecture requires | Only if designed public | Host; prefer privacy-minimal |
| Feature flags | `FEATURE_*` launch toggles | Prefer server | Host; no deferred CRM flags on by default |

### Rules

1. Never commit `.env` with secrets; if an example file exists later, it contains empty or dummy non-secret placeholders only.
2. Scan PRs/commits for accidental keys (SEC-05).
3. Rotate secrets on suspected leak per incident response.
4. Document each new variable in this plan or a linked ADR when added.
5. Do not invent values for pending Steve secrets in reports.

### Local H-drive note

Any local env files stay under `H:\citizens` and remain untracked; caches still follow H-drive protocol.

## Acceptance criteria

- Categories and client-visibility rules are explicit
- Storage locations defined per environment model
- No real secrets present in this document
- Stack-specific names explicitly marked as illustrative until ADR
- Security tests reference this plan

## Documentation-gate impact

Environment variable planning is a deployment/security gate input. Filling host secret stores for an unimplemented app is not required to write this plan and does not open the gate.

## Related documents

- `docs/10-technical-architecture/ENVIRONMENT_MODEL.md`
- `NETLIFY_SETUP.md`
- `docs/11-security-privacy/INCIDENT_RESPONSE_PLAN.md`
- `docs/13-testing/SECURITY_TESTS.md`
- `STACK_DECISION_FRAMEWORK.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
