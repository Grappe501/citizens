# ADR-001: Project Root and H-Drive-Only Policy

- **Status:** Accepted
- **Date:** 2026-07-27
- **Deciders:** Steve (authority); Ernie (design); Burt (implementation)
- **Phase:** -1

## Context

The Citizens project must keep all intentional project artifacts on a single controllable root so caches, temp files, dependencies, logs, and research do not scatter onto `C:\`. This supports auditability, cleanup, and the H-drive-only operating rule.

## Decision

1. The only approved project root is `H:\citizens`.
2. All intentional project writes occur under that root.
3. Burt activates `scripts/h-drive-env.ps1` (or `scripts/run-with-h-drive.ps1`) before ordinary project tooling commands.
4. Compliance is validated with `scripts/validate-h-drive.ps1` and recorded in `reports/h-drive-compliance.md`.
5. Unavoidable host/IDE writes outside H: are documented as exceptions; they must not be used as justification for configuring project tooling to prefer `C:\`.

## Consequences

- Scripts and docs must assume `H:\citizens` paths.
- CI/local agents must set TEMP/TMP/cache variables under the project.
- Git metadata for this project lives under `H:\citizens\.git`.
- Application implementation remains forbidden until the documentation gate passes; this ADR does not authorize app code.

## Related

- `docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md`
- `scripts/h-drive-env.ps1`
- `scripts/validate-h-drive.ps1`
