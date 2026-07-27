# Testing (Planning)

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

## Purpose

Define how Citizens will prove documentation completeness and, after gate PASS, how product quality will be verified (functional, accessibility, privacy/consent, UAT)—without writing application test suites yet.

## Documents expected in future phases

| Document | Intent |
|---|---|
| Documentation test / review checklist | Pre-code verification |
| Product test plan | Post-authorization coverage |
| UAT scripts | Steve / stakeholder acceptance |
| Form & consent test cases | Linked to form specs |
| Accessibility test plan | Align with `12-accessibility` |
| Regression / smoke lists | Launch readiness |

## Current status (Phase -1 / scaffolding)

Scaffolding only. Pre-code “tests” are audits under `18-audits/`. Application unit/e2e suites are unauthorized until implementation is authorized.

## Prohibition on application implementation

Do not create Jest/Playwright projects, CI test pipelines for the app, or `package.json` test scripts for the product while the gate is closed.

## Documentation gate relationship

Testing requirements are a required gate input. Gate remains:

- **DOCUMENTATION GATE: CLOSED**
- **APPLICATION IMPLEMENTATION: NOT AUTHORIZED**
