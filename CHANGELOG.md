# CHANGELOG

## Ops — GitHub remote connected

**Date:** 2026-07-27

### Changed

- Added `origin` remote: https://github.com/Grappe501/citizens.git
- Pushed local `main` (Phase −1 through Phase 1B) to `origin/main`
- Updated status/handoff/dependency/risk language to reflect connected remote

### Still pending

- Netlify site connection (Steve)
- Documentation gate remains CLOSED
- Implementation remains NOT AUTHORIZED

## Phase 1B — Arkansas Constitutional and Statutory Research

**Slice:** `CITIZENS-PHASE-1B-ARKANSAS-CONSTITUTIONAL-AND-STATUTORY-RESEARCH-1.0`
**Date:** 2026-07-27

### Added

- `research/arkansas-law/` constitutional/statutory I&R research corpus (framework, crosswalk, master file, referral, ballot title, canvasser, timing, signatures/distribution, filing/cure, SOS process, CU response pathways, pledge vs signature, misconception matrix, timelines, public-content readiness)
- Source manifest (24 sources) + Arkansas ballot-law claims register (80 claims) + quote ledger + case index (10 cases) + case briefs
- Local archives: SOS 2025–2026 I&R Handbook PDF; Act 236 PDF; *League v. Jester* ruling; *Cowles v. Thurston* PDF; SOS I&R page HTML
- `scripts/validate-phase-1b-arkansas-law.ps1` and Phase 1B audit/completion reports

### Explicitly not done

- No final public Arkansas-process copy
- No Hawaii/Montana case-study completion
- No application code or packages
- Documentation gate remains CLOSED
- Implementation remains NOT AUTHORIZED

## Phase 1A — Citizens United Primary Research

**Slice:** `CITIZENS-PHASE-1A-CITIZENS-UNITED-PRIMARY-RESEARCH-1.0`
**Date:** 2026-07-27

### Added

- `research/citizens-united/` primary research corpus (master case file, opinion analyses, statutory framework, Super PAC/SpeechNow, dark money, public-content readiness)
- Ten campaign-finance case briefs; timeline; misconception and arguments matrices
- Source manifest + legal claims register (55 claims) + quote ledger
- Spending data plan/findings with methodology limits
- H:-local archives (FEC opinion PDF, U.S. Reports vol. 558, QP PDF, FEC/SCOTUS pages)
- `scripts/validate-phase-1a-research.ps1` and Phase 1A audit reports

### Explicitly not done

- No public final website copy
- No Arkansas/Hawaii/Montana completed case studies
- No application code or packages
- Documentation gate remains CLOSED

## Phase 0 — Master Documentation Foundation

**Slice:** `CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0`
**Date:** 2026-07-27

### Added / established

- Root planning system: `PHASE_ROADMAP.md`, `DOCUMENTATION_REGISTRY.md`, `BUILD_QUEUE.md`, decision/dependency/risk/open-question registers, content/research/launch dashboards
- Substantive planning specs across docs domains 01–16 (vision through future expansion)
- Machine-readable planning state under `.project/` (roadmap, slice queue, registries, progress snapshot)
- Documentation foundation scripts: `validate-documentation-foundation.ps1`, `sync-documentation-status.ps1`, `documentation-inventory.ps1`
- Phase 0 baseline, inventory, validation, scope-control, H-drive, and completion reports
- Legacy ADR reconciliation under `docs/17-decisions/legacy/`

### Explicitly not done

- No application code or packages
- No legal research conclusions or final public claims
- No GitHub remote / Netlify application deploy
- Documentation gate remains CLOSED

## Phase -1 — Governance and H-Drive Control

**Slice:** `CITIZENS-PHASE-NEGATIVE-1-GOVERNANCE-AND-H-DRIVE-CONTROL-1.0`
**Date:** 2026-07-27

### Added / established

- Canonical project root and documentation-first directory tree under `H:\citizens`
- Root orientation: `README.md`, `START_HERE.md`, `MASTER_BUILD_PLAN.md`, `PROJECT_STATUS.md`, `CHANGELOG.md`
- Repository hygiene: `.gitignore`, `.gitattributes`, `.editorconfig`
- Full governance set under `docs/00-governance/` including charter, protocols, documentation gate, scope, definition of done, change control, return protocol, source-of-truth hierarchy, and failure/recovery
- Section README navigation across docs 01–19
- ADR system with ADR-001 (H-drive-only) and ADR-002 (GitHub→Netlify) accepted at high level
- Audit index and template
- Thread handoff system
- Research folder staging READMEs (no legal downloads in this phase)
- H-drive workspace and verification scripts
- Governance validation and project status scripts
- Machine-readable `.project` JSON manifests
- Phase -1 preflight, compliance, governance validation, and completion reports

### Explicitly not done

- No website application code
- No framework installation
- No database, forms, auth, or Netlify Functions
- No GitHub remote connection
- No Netlify site connection
- Documentation gate remains CLOSED
