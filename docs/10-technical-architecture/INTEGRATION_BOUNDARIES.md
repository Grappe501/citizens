# Integration Boundaries

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding Phase 0 map of external integration boundaries for launch. Provider-agnostic except where ADRs already accept GitHub and Netlify as the deployment path. Does not authorize connecting production SaaS accounts beyond Steve’s pending setup actions.

## Purpose

Draw hard boundaries around which external systems the launch product may touch, what data may cross each boundary, which integrations are deferred, and how failures at the edge are handled—so implementation cannot quietly become an automated communications or field-organizing platform.

## Scope

- In-boundary launch integrations: Git hosting, site hosting/CDN, future auth, future transactional messaging, optional analytics, future data store APIs
- Data allowed to cross each boundary
- Explicit non-integrations at launch
- Failure and secret-handling rules at boundaries
- ADR requirements before binding a vendor

## Out of scope

- Signing up for vendors in Burt’s name or inventing API keys
- Implementing webhooks, workers, or CRM sync
- Peer-to-peer texting, phone banking, voter-file, donor processors as launch integrations
- Paid-canvasser vendor workflows

## Dependencies

- `ADR-002-github-netlify-deployment.md`
- `SYSTEM_CONTEXT.md`, `ERROR_HANDLING.md`, `ANALYTICS_PLAN.md`
- `docs/11-security-privacy/CONSENT_AND_COMMUNICATION_RULES.md`
- `docs/14-deployment/GITHUB_SETUP.md`, `NETLIFY_SETUP.md`, `ENVIRONMENT_VARIABLE_PLAN.md`
- `SCOPE_BOUNDARIES.md`

## Decisions already made

1. GitHub is the canonical remote; Netlify deploys from GitHub when connected.
2. Manual local Netlify production publish is not the normal path.
3. Secrets stay out of Git; Steve supplies account-level connections.
4. Communications require documented consent; no preselected consent.
5. Automated communications platforms are deferred from launch scope.
6. Integration choices that affect privacy/security require ADRs.

## Open questions

1. Which auth integration pattern will protect admin routes at launch?
2. Will transactional email be required for intake confirmation at launch, or is on-page confirmation sufficient?
3. If SMS is contemplated, which consent and carrier-compliance boundaries must an ADR prove before enablement?
4. Are any government or legislative data feeds in launch scope, or are all such links purely editorial citations?

## Required outputs

### Boundary catalog

| Boundary | Launch posture | Data that may cross | Must not cross |
|---|---|---|---|
| GitHub | Accepted path; connection may be pending | Source code, docs, CI metadata | Secrets, production PII exports |
| Netlify | Accepted path; connection may be pending | Build artifacts, public site, env keys in host store | Unapproved private datasets in public bundle |
| Admin auth provider | Required before live admin; vendor via ADR | Auth tokens, admin identity | Supporter passwords (supporters are not account holders at launch) |
| Transactional email/SMS | Optional at launch; ADR + consent rules | Consented contact fields, message templates | Unconsented marketing blasts; deferred automation |
| Analytics | Optional; privacy ADR | Aggregates/events per analytics plan | Full intake payloads |
| Primary data store | Required for live intake; vendor via ADR | Intake records for admin review | Public read of private fields |
| P2P text / dialer / voter file | Deferred | None at launch | Any launch traffic |
| Donor processors | Out unless Steve authorizes separate scope | None by default | Flows contradicting funding principles |

### Contract rules

1. Every new vendor requires an ADR referencing this boundary map.
2. Webhooks must authenticate and must not expand scope into deferred automation.
3. Exports (CSV) leave through admin policy, not through public integrations.
4. Integration failures degrade gracefully per `ERROR_HANDLING.md`.

## Acceptance criteria

- Launch vs deferred integrations are explicit
- GitHub/Netlify match accepted ADRs without inventing IDs
- Consent-bearing channels are called out
- No silent CRM/automation boundary crossing
- Secret handling rules are stated

## Documentation-gate impact

Integration boundary planning is required for architecture, security, and deployment readiness audits. Connecting production integrations for an unimplemented app remains unauthorized while the gate is CLOSED.

## Related documents

- `SYSTEM_CONTEXT.md`
- `STACK_DECISION_FRAMEWORK.md`
- `docs/11-security-privacy/THREAT_MODEL.md`
- `docs/14-deployment/ENVIRONMENT_VARIABLE_PLAN.md`
- `docs/16-future-expansion/FUTURE_FEATURE_REGISTER.md`
- `docs/00-governance/SCOPE_BOUNDARIES.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
