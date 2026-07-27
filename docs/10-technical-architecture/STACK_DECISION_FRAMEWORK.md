# Stack Decision Framework

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Phase:** 0 (planning)
**Authority:** Steve (final); Ernie (design); Burt (execution after gate PASS)

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Binding planning artifact for Phase 0. This document defines how stack choices will be evaluated and recorded. It does **not** select a final application framework, language, database, CMS, or third-party product. No `package.json`, application scaffold, or production provider binding is authorized by this file. Gate remains CLOSED.

## Purpose

Provide a decision framework so later ADRs can choose runtime, rendering model, data store, auth, and integrations against explicit criteria aligned to launch scope, H-drive discipline, privacy, accessibility, and GitHub→Netlify deployment—without premature lock-in during documentation-only phases.

## Scope

- Evaluation criteria and scoring dimensions for candidate stacks
- Mandatory constraints from charter, scope boundaries, and H-drive protocol
- Required evidence before any stack ADR is accepted
- Separation of “candidate shortlist” from “accepted decision”
- Mapping of stack decisions to gate audits and implementation phases

## Out of scope

- Naming or locking a final framework, ORM, CMS, or hosting product as “the stack”
- Creating application directories, lockfiles, or CI build configs for a product app
- Provisioning databases, auth tenants, or form backends
- Implementing deferred volunteer-management platform capabilities

## Dependencies

- `docs/00-governance/PROJECT_CHARTER.md`
- `docs/00-governance/SCOPE_BOUNDARIES.md`
- `docs/00-governance/DOCUMENTATION_GATE.md`
- `docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md`
- `docs/00-governance/GIT_AND_DEPLOYMENT_PROTOCOL.md`
- `docs/17-decisions/ADR-002-github-netlify-deployment.md`
- Sibling architecture plans in `docs/10-technical-architecture/`
- Data, forms, admin, security, accessibility, and testing plans under `docs/07`–`docs/13`

## Decisions already made

1. Canonical workspace is `H:\citizens`; intentional project artifacts must not scatter onto `C:\`.
2. GitHub is the canonical remote; Netlify deploys from GitHub (`main` as production branch unless change control amends).
3. Launch product is an educational site plus intake forms and a basic secure admin intake-and-review console—not a full CRM or campaign OS.
4. Documentation gate is CLOSED; application implementation is NOT AUTHORIZED until PASS + Steve authorization.
5. Stack selection, when it occurs, must be recorded as one or more ADRs under `docs/17-decisions/` after criteria in this framework are satisfied.
6. Secrets must never be committed to Git; environment variables belong in host/secret stores when connected.

## Open questions

1. Which rendering and content-authoring model best supports citation-heavy educational pages while keeping legal-review workflows workable for Steve and Ernie?
2. Which data-store and admin-auth approach satisfies launch intake review without prematurely implementing deferred volunteer-platform features?
3. How will transactional email or SMS (if any at launch) be bounded so consent rules stay enforceable and out-of-scope automation stays deferred?
4. What preview-environment strategy gives Ernie and Steve reviewable deploys without production data exposure?
5. Which analytics approach (including a possible “no third-party tracker” option) meets measurement needs without violating privacy commitments?

## Required outputs

- A scored comparison worksheet (Markdown table) for shortlisted candidates before any stack ADR
- Explicit ADR(s) only after gate-relevant planning domains are complete enough to judge fit
- Traceability from each accepted stack ADR back to criteria in this document
- Confirmation that H-drive cache/temp paths remain project-local under any chosen tooling
- Confirmation that WCAG 2.2 AA and citation/legal-review workflows remain feasible under the candidate

## Acceptance criteria

- No document in this repository claims a final stack solely because of this framework
- Every criterion below is used (or explicitly waived by Steve with ADR rationale) before stack ADR acceptance
- Launch-scope fit, privacy minimization, accessibility feasibility, deploy path (GitHub→Netlify), and H-drive compliance are each scored
- Deferred-scope features are scored as “must not force early implementation,” not as launch requirements
- Framework remains usable if GitHub or Netlify account connection is still pending

### Evaluation criteria (must score)

| Dimension | What “good” means for Citizens |
|---|---|
| Launch-scope fit | Supports public educational pages, intake forms, and intake-and-review admin without requiring CRM/scheduling/turf modules |
| Content & citations | Supports structured pages, source library, and reviewable claim/citation workflows |
| Privacy & consent | Minimizes PII; supports consent timestamps and channel-purpose mapping; avoids silent tracking defaults |
| Accessibility | Allows WCAG 2.2 AA patterns for forms, focus, alternatives to maps/charts |
| Security | Supports secure admin auth, least privilege, secret handling outside Git |
| Deployability | Compatible with GitHub remote and Netlify auto-deploy model |
| H-drive discipline | Tooling can honor project-local TEMP/cache under `H:\citizens` |
| Operability | Burt can validate, commit, push, and report without Steve as terminal operator |
| Reversibility | Changing a component later has a documented migration/reversal path |
| Complexity cost | Does not introduce deferred-platform complexity into the launch sprint |

### Decision process

1. Ernie proposes a shortlist with scored table against this framework.
2. Burt may research candidates under documentation rules but must not scaffold the app while the gate is closed.
3. Steve accepts or rejects via ADR under change control.
4. Only after documentation gate PASS and Steve authorization may Burt implement against the accepted ADR.

## Documentation-gate impact

This file is a required technical-architecture input for gate audits. Completing the framework does **not** open the gate. A later stack ADR is also a gate input, but selecting a stack is forbidden until planning criteria here are applied and Steve accepts an ADR. While CLOSED: no application code, no `package.json`, no final stack claim from this document alone.

## Related documents

- `docs/10-technical-architecture/SYSTEM_CONTEXT.md`
- `docs/10-technical-architecture/ENVIRONMENT_MODEL.md`
- `docs/10-technical-architecture/INTEGRATION_BOUNDARIES.md`
- `docs/14-deployment/GITHUB_SETUP.md`
- `docs/14-deployment/NETLIFY_SETUP.md`
- `docs/17-decisions/ADR_TEMPLATE.md`
- `docs/17-decisions/ADR-002-github-netlify-deployment.md`
- `docs/00-governance/DOCUMENTATION_GATE.md`

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
