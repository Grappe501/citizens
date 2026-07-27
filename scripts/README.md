# Scripts

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

## Purpose

Host H-drive compliance, repository hygiene, and documentation-support scripts for the Citizens project root (`H:\citizens`). Scripts help enforce location, structure, and audit helpers—not build the public application.

## Expected contents (current and future)

| Kind | Intent |
|---|---|
| H-drive compliance checks | Confirm work stays under `H:\citizens` |
| Structure validators | Required folders / README presence |
| Report generators | Write summaries into `reports/` |
| Git hygiene helpers | Non-destructive status aids (no force operations) |

## Current status (Phase -1 / scaffolding)

Scripts may exist or be added for compliance and scaffolding verification. They must not scaffold application frameworks, create `package.json` for the product, or deploy a site.

## Prohibition on application implementation

Do not use this folder to bootstrap Next.js/React apps, database CLIs for the product, or production build pipelines while the documentation gate is closed.

## Documentation gate relationship

Compliance scripts support `H_DRIVE_COMPLIANCE_AUDIT` and scope control; they do not open the gate. State remains:

- **DOCUMENTATION GATE: CLOSED**
- **APPLICATION IMPLEMENTATION: NOT AUTHORIZED**
