# Documentation Gate

**Project:** Citizens / Citizens United Arkansas Initiative
**Document status:** Binding
**Canonical root:** `H:\citizens`
**Current gate state:** CLOSED
**Implementation:** NOT AUTHORIZED

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Purpose

No production application implementation may begin until the documentation set is complete and a documented audit returns PASS, followed by Steve’s authorization on Ernie’s recommendation. Burt may **not** self-authorize implementation.

## Default state

The gate is **closed by default**.

Until opened under this protocol, every governance and planning document should carry (top and/or footer):

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Required pre-code domains

Required pre-code documents must eventually cover:

- Governance
- Research
- Legal claims
- Content
- Routes
- UX
- Design
- Data
- Forms
- Consent
- Admin
- Technical architecture
- Security
- Privacy
- Accessibility
- Testing
- Deployment
- Launch
- Future expansion

These domains map to the documentation tree under `docs/` and to the audit set under `docs/18-audits/`.

Supporting completeness evidence also includes artifacts such as a complete route map, component map, content outline, legal research and citation plan, data model, form definitions, privacy rules, security rules, deployment architecture, testing requirements, accessibility requirements, launch acceptance criteria, and future-expansion boundaries.

---

## Gate banners

### Closed (current default)

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

Equivalent closed wording used in machine-readable or short notices may include `IMPLEMENTATION: NOT AUTHORIZED` with the same meaning.

### Pass (only after authorized audit outcome)

```text
DOCUMENTATION GATE: PASS
IMPLEMENTATION: AUTHORIZED
```

Alternate authorized banner form used in some audit outputs:

```text
DOCUMENTATION GATE: PASS
APPLICATION IMPLEMENTATION: AUTHORIZED
```

Both mean Steve has authorized implementation after Ernie’s documented audit recommendation. Until that happens, treat any PASS claim in chat or a lone report as non-binding if repository gate documents and Steve’s authorization are absent.

---

## Authorization authority

| Role | Authority |
|---|---|
| **Ernie** | Recommends gate passage only after a documented audit |
| **Steve** | Alone may authorize implementation after that recommendation |
| **Burt** | Must not self-authorize; must not begin application foundation while closed |

Only Steve, acting on an Ernie recommendation after a documented audit, may authorize implementation.

---

## What is allowed while the gate is closed

- Governance documents and protocols
- Documentation directories and Markdown blueprints
- Research staging READMEs and later authorized research notes (per phase rules)
- H-drive scripts and compliance tooling
- Project status, changelog, ADRs, audits, handoffs
- Git initialization and repository hygiene
- Deployment **planning** documents

## What is prohibited while the gate is closed

- Application source-code directories for the public site
- Production components, routes, schemas, or app configuration files
- Framework scaffolding intended as the launch application
- Database provisioning/migrations for the launch product
- Form handlers and live production domain cutover for an unimplemented app
- Treating planning ADRs as permission to code

---

## Audit expectation

Before gate passage, audits under `docs/18-audits/` must cover documentation completeness, legal research readiness, content coverage, routes/navigation, forms/consent, data model, security/privacy, accessibility planning, deployment readiness, H-drive compliance, and scope control (plus launch readiness when applicable). Ernie designs the audit instruction; Burt produces evidence; Steve authorizes only after recommendation.

---

## Phase mapping

| Phase | Gate relevance |
|---|---|
| -1 Governance | Gate remains closed; establish rules |
| 0 Master documentation foundation | Populate structure |
| 1–5 Architecture and planning | Complete required blueprints |
| 6 Documentation gate audit | Open gate only on PASS + Steve authorization |
| 7+ Implementation | Authorized only after PASS |

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
