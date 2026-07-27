# Dependency Register

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

**Project:** Citizens
**Canonical root:** `H:\citizens`
**Document role:** Planning dependency tracker (not npm/package lock)
**Last updated:** 2026-07-27

Status vocabulary: `open` · `in_progress` · `resolved` · `accepted_risk` · `blocked`

---

## Register table

| Dependency ID | Dependent document or slice | Required prerequisite | Owner | Status | Blocking effect | Resolution path |
|---|---|---|---|---|---|---|
| DEP-001 | Phase 1B Arkansas research; Arkansas law pages; signature-rule content | Current Arkansas constitutional and statutory primary sources | Burt (retrieve); Ernie (method); Steve (accept risk posture) | resolved (research corpus); open for public verification | Phase 1B planning research delivered under `research/arkansas-law/`; public claims still need claim-level `verified_current` + counsel | Follow `ARKANSAS_LAW_VERIFICATION_CHECKLIST.md`; use `research/arkansas-law/` + claims register; Phase 1F before public freeze |
| DEP-002 | Public claims about initiative/referendum signature windows and deadlines | Statutory text plus any controlling litigation/Attorney General or official election guidance verification | Burt / Ernie | in_progress | Misstatement risk High if published early | Timing/distribution analyses complete with litigation labels; withhold public final numbers until claims register says verified (1F) |
| DEP-003 | Hawaii case-study page and Phase 1C | Exact bill identification from official Hawaii legislative records | Burt / Ernie | open | Cannot finalize Hawaii narrative or citations | Execute `HAWAII_CASE_STUDY_RESEARCH_SPEC.md`; store IDs in `research/hawaii/` |
| DEP-004 | Montana case-study page and Phase 1D | Exact measure and legal/legislative history identification from official records | Burt / Ernie | open | Cannot finalize Montana narrative or citations | Execute `MONTANA_CASE_STUDY_RESEARCH_SPEC.md`; store IDs in `research/montana/` |
| DEP-005 | Form consent language; pledge/volunteer/leadership specs | Privacy architecture and communication-purpose rules (ADR-014) | Ernie draft; Steve accept | open | Consent copy and form fields cannot finalize | Complete `PRIVACY_MODEL.md` + `CONSENT_LANGUAGE_PLAN.md` in Phase 5 before Phase 10 |
| DEP-006 | County pages / county network UX | County data model + public/private boundary (ADR-013) | Ernie / Burt | open | Public county UI could leak PII or invent coverage | Accept boundary docs in Phase 5; UX in 3E stays aggregated |
| DEP-007 | Admin architecture and Phase 11 | Authentication decision (ADR-006) | Steve | open | Admin implementation blocked | Decide auth in Phase 6C window; keep admin scope narrow (ADR-012) |
| DEP-008 | Phases 8–13 implementation slices | Documentation gate PASS + Steve implementation authorization | Steve / Ernie audit / Burt | open | All application code blocked | Run Phase 7 audit package; Steve records authorization |
| DEP-009 | Netlify production deployment verification | GitHub remote connected + Netlify site linked to repo | Steve (accounts); Burt (verify) | in_progress (GitHub connected; Netlify pending) | Cannot complete deploy evidence; does not block docs/research | GitHub at https://github.com/Grappe501/citizens.git connected and pushed; Steve connects Netlify when ready |
| DEP-010 | Phase 2 content–legal alignment audit | Phase 1F legal claims register with statuses | Burt / Ernie | open | Content cannot claim legal alignment | Finish 1A–1F; link claim IDs in content matrix |
| DEP-011 | Phase 3A canonical sitemap acceptance | Stable Phase 2 page-family list and CTA inventory | Ernie / Burt | open | Routes may churn if content families shift | Complete 2C/2D before promoting sitemap off provisional |
| DEP-012 | Live public supporter counters (if ever enabled) | Verified counting rules, anti-fraud, and Steve product decision | Steve | open | Fake or premature 60k-style claims are High trust risk | Default launch posture: no unverified counters; decide explicitly later |
| DEP-013 | Pledge UX copy distinguishing pledge vs petition | Legal claims + message guardrails + form specs | Ernie / Burt | open | Users may think pledges are ballot signatures | Explicit disclaimer pattern in CTA and form specs (Phases 2/5) |
| DEP-014 | Domain cutover and public naming on launch assets | ADR-024 final name/domain decisions | Steve | open | Blocks final DNS and brand freeze | Steve decides; `DOMAIN_AND_DNS_PLAN.md` executed in launch window |
| DEP-015 | Email/SMS at launch | ADR-008 / ADR-009 scope decisions + consent model | Steve | open | Cannot implement messaging channels | Keep launch consent-prep capable; add providers only if Accepted |
| DEP-016 | Phase 0 closure → Phase 1A ready | Phase 0 validators PASS; research control docs present | Burt | in_progress | 1A should not start without research specs | Complete Phase 0 foundation slice |
| DEP-017 | Leadership application routing | Steve decision: who receives leadership applications | Steve | open | Blocks final notification routing, not Phase 1 research | Record in OPEN_QUESTIONS; decide before Phase 10 leadership go-live |
| DEP-018 | Funding principles page accuracy | Steve decision on whether donations are launch scope + legal constraints | Steve / counsel as needed | open | Funding appearance risk if vague | Decide donations scope; publish principles consistent with law and posture |
| DEP-019 | Accessibility acceptance at hardening | WCAG 2.2 AA plan + design/a11y test evidence | Burt / Ernie | open | Launch hardening can FAIL | Execute a11y docs Phases 0/4/6/12 |
| DEP-020 | H-drive compliance continuity | Workspace entry script + cache env wrappers used before tooling | Burt | open (ongoing) | C-drive leakage warnings or FAIL | Always `enter-citizens-workspace.ps1`; run verify script each major slice |

---

## Dependency operating rules

1. Open dependencies may sit unresolved during Phase 1 when marked non-blocking for research (see `OPEN_QUESTIONS.md`).
2. A dependency that blocks a slice must appear in that slice’s kickoff and in `BUILD_QUEUE.md` Blocked if it actually stops work.
3. Resolving a dependency requires evidence path (research file, ADR status change, or Steve decision note)—not a verbal claim alone.
4. Package/lockfile dependencies are out of scope for this register until Phase 8+.

---

## Related documents

- `RISK_REGISTER.md` — consequence view of unmet deps
- `DECISION_REGISTER.md` — ADR statuses
- `BUILD_QUEUE.md` — slice sequencing
- `.project/DEPENDENCY_REGISTER.json` — machine-readable mirror

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
