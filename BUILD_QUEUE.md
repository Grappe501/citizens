# Build Queue

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

**Project:** Citizens
**Canonical root:** `H:\citizens`
**Document role:** Operational slice queue for Burt execution
**Last updated:** 2026-07-27
**Sync note:** The generated block below is maintained by `scripts/sync-documentation-status.ps1` once that script exists; human sections outside the markers are authoritative for narrative detail.

---

<!-- BEGIN GENERATED: BUILD_QUEUE -->
Active slice: none
Next ready slice: CITIZENS-PHASE-1B-ARKANSAS-CONSTITUTIONAL-AND-STATUTORY-RESEARCH-1.0
Completed count: 3
Queued count: 4
Blocked count: 0
Implementation authorized: false
Documentation gate: CLOSED
Synced from: .project/SLICE_QUEUE.json
<!-- END GENERATED: BUILD_QUEUE -->

---

## Current active

| Field | Value |
|---|---|
| Slice ID | `CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0` |
| Phase | 0 — Master Documentation Foundation |
| Owner executor | Burt |
| Planning authority | Ernie |
| Final authority | Steve |
| Objective | Establish complete Markdown planning framework, registries, validators, and domain planning specs |
| Code allowed | No |
| Expected exit | Phase 0 complete; next ready = Phase 1A; gate still CLOSED |

### Active slice required outputs

| Output | Path / artifact |
|---|---|
| Phase roadmap | `PHASE_ROADMAP.md` + `.project/PHASE_ROADMAP.json` |
| Documentation registry | `DOCUMENTATION_REGISTRY.md` + `.project/DOCUMENTATION_REGISTRY.json` |
| Build queue | `BUILD_QUEUE.md` + `.project/SLICE_QUEUE.json` |
| Decision / dependency / risk / questions | Root registers + `.project` mirrors |
| Content / research / launch dashboards | `CONTENT_STATUS.md`, `RESEARCH_STATUS.md`, `LAUNCH_READINESS.md` |
| Domain planning docs | `docs/01`–`docs/16` planning set per Phase 0 instruction §12 |
| Validators | `scripts/validate-documentation-foundation.ps1`, inventory, sync scripts |
| Audits / reports | `reports/PHASE_0_*.md` |

---

## Next ready

| Field | Value |
|---|---|
| Slice ID | `CITIZENS-PHASE-1A-CITIZENS-UNITED-PRIMARY-RESEARCH-1.0` |
| Phase | 1 — Legal and Research Foundation |
| Prerequisite | Phase 0 completion (documentation foundation present) |
| Why ready after Phase 0 | Research specs, citation standard, claims-register spec, and research folders exist |
| Blocks implementation? | No — research only |
| Steve required to start? | No |

---

## Queued (Phase 1 remaining)

| Order | Slice ID | Depends on |
|---|---|---|
| 1 | `CITIZENS-PHASE-1B-ARKANSAS-CONSTITUTIONAL-AND-STATUTORY-RESEARCH-1.0` | 1A recommended before deep Arkansas claims cross-links; may proceed after Phase 0 if Ernie sequences otherwise, but queue order is 1A→1B |
| 2 | `CITIZENS-PHASE-1C-HAWAII-LEGISLATIVE-CASE-STUDY-1.0` | Exact bill identification sources (DEP-003) |
| 3 | `CITIZENS-PHASE-1D-MONTANA-BALLOT-AND-LEGISLATIVE-CASE-STUDY-1.0` | Exact measure/history identification (DEP-004) |
| 4 | `CITIZENS-PHASE-1E-FEDERAL-AND-STATE-REFORM-OPTIONS-1.0` | 1A–1D inputs preferred for accurate option framing |
| 5 | `CITIZENS-PHASE-1F-LEGAL-CLAIMS-REGISTER-AND-RESEARCH-AUDIT-1.0` | 1A–1E claims material |

---

## Blocked

| Slice / item | Blocker | Blocks docs? | Blocks code? | Resolution |
|---|---|---|---|---|
| GitHub push of Phase −1 / Phase 0 commits | GitHub remote pending Steve account-level setup | No | N/A (code unauthorized anyway) | Steve creates/connects repo; Burt pushes |
| Netlify site connection | Depends on GitHub remote | No | N/A | After GitHub exists, Steve connects Netlify; Burt verifies |
| Implementation phases 8–13 | Documentation gate CLOSED | N/A | Yes | Phase 7 PASS + Steve authorization |
| ADR final tech choices (003+) | Not yet decided | No for Phase 0–1 docs | Yes for install | Decide in Phase 5–6 windows |

**Current blocked slices:** none for documentation work.

---

## Completed

| Slice ID | Completed | Evidence |
|---|---|---|
| `CITIZENS-PHASE-NEGATIVE-1-GOVERNANCE-AND-H-DRIVE-CONTROL-1.0` | 2026-07-27 | `reports/PHASE_NEGATIVE_1_COMPLETION_REPORT.md`; governance PASS; H-drive PASS |

---

## Future (Phases 2+)

Summarized only—do not treat as authorized active work.

| Phase | Representative next slices | Notes |
|---|---|---|
| 2 | `CITIZENS-PHASE-2A` … `2F` | Messaging and content architecture |
| 3 | `CITIZENS-PHASE-3A` … `3F` | IA and UX; promote sitemap from provisional |
| 4 | `CITIZENS-PHASE-4A` … `4F` | Visual design and component architecture |
| 5 | `CITIZENS-PHASE-5A` … `5F` | Data, forms, privacy, admin specs |
| 6 | `CITIZENS-PHASE-6A` … `6F` | Technical and deployment architecture |
| 7 | `CITIZENS-PHASE-7-DOCUMENTATION-GATE-AUDIT-1.0` | Gate audit; no code before PASS |
| 8–13 | Reserved implementation phases | Unauthorized until gate PASS |
| 14 | Post-launch observation | Planning/observation; no silent CRM expansion |

Full purpose/IO/gates: `PHASE_ROADMAP.md`.

---

## Dependencies

| Dependent | Prerequisite | Status |
|---|---|---|
| Phase 0 active work | Phase −1 complete | Met |
| Phase 1A start | Phase 0 foundation (research control system) | In progress this slice |
| Phase 1 public claims use | Primary sources + claims register | Not started |
| Content Phase 2 | Phase 1 research enough for high-risk claims | Not started |
| Implementation | Phase 7 PASS + Steve | Blocked by gate |
| Netlify production deploy | GitHub remote + site + app (post-gate) | Pending remote |

See also `DEPENDENCY_REGISTER.md`.

---

## Required outputs (operating checklist)

| When | Required |
|---|---|
| End of every slice | Update this queue, `PROJECT_STATUS.md`, handoff, CHANGELOG as applicable |
| End of Phase 0 | Validation scripts PASS; Phase 1A next ready; gate still CLOSED |
| End of Phase 1F | Research audit; claims register usable by content |
| End of Phase 7 | Gate audit package; authorization record only if PASS |

---

## Gate effects

| Event | Documentation gate | Implementation |
|---|---|---|
| Phase −1 / 0 / 1–6 work | Remains CLOSED | NOT AUTHORIZED |
| Phase 7 FAIL | CLOSED | NOT AUTHORIZED |
| Phase 7 PASS + Steve authorize | May flip to PASS | AUTHORIZED for listed slices only |
| Any unauthorized code attempt | Treat as scope violation | Stop; record in audits |

---

## Authorized paths (now — documentation phases)

Burt may create or modify project-controlled files under:

| Path | Use |
|---|---|
| `H:\citizens\docs\` | Governance and planning Markdown |
| `H:\citizens\research\` | Research staging and ledgers (population rules by phase) |
| `H:\citizens\scripts\` | PowerShell validators and workspace tools |
| `H:\citizens\reports\` | Audits and completion evidence |
| `H:\citizens\.project\` | Machine-readable state JSON |
| `H:\citizens\logs\`, `temp\`, `cache\` | Runtime artifacts under H: |
| Root planning Markdown listed in Phase 0 | Roadmaps, registers, status dashboards |

---

## Forbidden paths (now)

Do not create or populate as application implementation:

| Path / artifact | Reason |
|---|---|
| `src/` | Application source |
| `app/` | Framework app routes |
| `pages/` | Framework pages |
| `components/` | UI implementation |
| `public/` | App static assets |
| `api/` | API implementation |
| `prisma/` and migrations | Database implementation |
| `package.json` / lockfiles / `node_modules/` | Package installation |
| `.next/`, `dist/`, `build/` | Build outputs for an app not authorized |
| `netlify/functions` | Serverless app functions |
| Any project tree on `C:\` | H-drive-only violation |

---

## Queue change control

1. Only Ernie-issued slice instructions (or Steve override) move Active.
2. Burt must not self-authorize Phase 8+ work.
3. Completing a slice requires evidence paths cited in `PHASE_ROADMAP.md`.
4. GitHub remote absence never marks documentation slices blocked.

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

