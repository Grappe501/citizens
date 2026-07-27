# ADR-001: H-Drive-Only Workspace

| Field | Value |
|---|---|
| **ID** | ADR-001 |
| **Title** | H-drive-only workspace |
| **Status** | Accepted |
| **Date** | 2026-07-27 |
| **Decision owner** | Steve (authority); Ernie (design); Burt (operations) |

## Context

Citizens must keep project artifacts on a single controllable root so caches, temp files, dependencies, logs, research, and documentation do not scatter onto `C:\`. Steve directed an H-drive-only workspace for auditability and cleanup. Host/IDE tools may still touch `C:\` outside project control; that must not become a reason to configure project tooling to prefer `C:\`.

## Decision

1. The canonical project root is `H:\citizens`.
2. Intentional project writes to `C:\` are forbidden.
3. Process-scoped environment overrides (TEMP, caches, etc.) are applied via project scripts (`scripts/h-drive-env.ps1`, `scripts/run-with-h-drive.ps1`).
4. Compliance is checked with `scripts/validate-h-drive.ps1` and recorded under `reports/`.
5. This ADR does **not** authorize system cleanup of `C:\` (no deletion or “fixing” of host paths outside the project).

## Alternatives

| Alternative | Why not |
|---|---|
| Dual root (`H:\` + `C:\` caches) | Undermines auditability and H-drive control. |
| User-profile caches only | Scatters artifacts; hard to validate and clean. |
| System-wide env changes | Out of project scope; unsafe for other work. |

## Consequences

- All docs and scripts assume `H:\citizens` paths.
- Burt activates H-drive wrappers before ordinary project tooling commands.
- Unavoidable host/IDE writes outside H: are exceptions to document, not to normalize.
- Does not authorize application code or the documentation gate to open.

## Risks

- Host tools (IDE, OS, browsers) may still write outside `H:\citizens`.
- Incomplete wrapper usage can leak caches to default locations.

**Mitigation:** Validate regularly; document exceptions; never configure project tooling to prefer `C:\`.

## Security implications

Keeps secrets and project state under one tree that can be gitignored and reviewed. Does not replace secrets hygiene or deployment security.

## Privacy implications

None beyond keeping research and form-planning artifacts under the project root rather than personal profile paths.

## Accessibility implications

None.

## Migration implications

If the root ever moves, all scripts, docs, and env wrappers must be updated together. No migration of `C:\` project debris is in scope for this ADR.

## Reversal plan

Only Steve may supersede this ADR. A superseding ADR would redefine the root, update `H_DRIVE_ONLY_PROTOCOL.md`, scripts, and validation reports, and mark this record Superseded.

## Related documents

- `docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md`
- `scripts/h-drive-env.ps1`
- `scripts/run-with-h-drive.ps1`
- `scripts/validate-h-drive.ps1`
- `docs/17-decisions/ADR_INDEX.md`
