# Risk Register

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

**Project:** Citizens
**Canonical root:** `H:\citizens`
**Document role:** Operating risk log for documentation, legal, privacy, scope, and launch
**Last updated:** 2026-07-27

Likelihood and Impact use: **High** · **Medium** · **Low**
Status vocabulary: `watch` · `mitigating` · `accepted` · `closed`

---

## Register table

| Risk ID | Category | Description | Likelihood | Impact | Mitigation | Owner | Trigger | Current status | Gate effect |
|---|---|---|---|---|---|---|---|---|---|
| RISK-001 | Legal accuracy | Inaccurately stating that Arkansas can overturn a U.S. Supreme Court decision | Medium | High | Message guardrails; claims register; mandatory qualifiers; Phase 2F/1F audits | Ernie / Burt | Any draft implying state nullification of SCOTUS | watch | Blocks legal-content acceptance; gate FAIL if present at Phase 7 |
| RISK-002 | Legal accuracy | Misstating current Arkansas signature rules or windows | Medium (mitigated by 1B) | High | DEP-001/002; primary statutes; timing analysis forbids “only between elections” without authority; no invented totals | Burt / Ernie | Publishing numeric signature requirements or fifty-county as settled | mitigating | Blocks verified status on process pages |
| RISK-003 | Legal accuracy | Misidentifying Hawaii legislation | Medium | High | DEP-003; official bill IDs only; Phase 1C | Burt | Hawaii page naming a bill without ledger proof | watch | Blocks Hawaii page finalization |
| RISK-004 | Legal accuracy | Misidentifying Montana’s proposal or outcome | Medium | High | DEP-004; official measure/history; Phase 1D | Burt | Montana page asserting outcome without sources | watch | Blocks Montana page finalization |
| RISK-005 | Legal accuracy | Publishing outdated initiative/referendum requirements | Medium | High | Verification dates on claims; re-check Act 236/*League* and 2025 Act injunctions before launch freeze | Burt / Ernie | Content freeze with stale statute cites or handbook fifty-county text as current | mitigating | Launch legal gate FAIL |
| RISK-006 | Privacy | Collecting unnecessary personal information at first contact | Medium | High | Minimize fields; ADR-014; form specs challenge each field | Ernie / Steve | Forms requiring full address or extras without purpose | watch | Form/consent audit FAIL |
| RISK-007 | Privacy | Exposing supporter residential addresses publicly | Low if rules hold | High | ADR-013 aggregated public data; admin-only PII | Burt / Steve | County page or export made public with addresses | watch | Immediate scope/security FAIL |
| RISK-008 | Privacy / consent | Ambiguous text-message consent | Medium | High | Non-preselected SMS consent; ADR-009 deferred until clear; purpose language | Steve / Ernie | SMS checkbox bundled or pre-ticked | watch | Consent audit FAIL |
| RISK-009 | Data quality | Duplicate supporter records distort organizing and counts | Medium | Medium | Person identity + dedup model (Phase 5A) | Burt / Ernie | Multiple intakes same person untreated | watch | Data-model audit finding |
| RISK-010 | Security | Spam or bot submissions flood intake | High on public forms | Medium | ADR-022 spam plan; rate limits; review queues | Burt | Launch forms without abuse controls | watch | Hardening FAIL if uncontrolled |
| RISK-011 | Security | Unsecured admin access | Medium | High | ADR-006 auth; admin boundary; no public admin routes | Burt / Steve | Admin reachable without auth | watch | Security audit FAIL; no Phase 11 ship |
| RISK-012 | Scope | Scope creep into a full CRM / volunteer-management platform | Medium | High | SCOPE_BOUNDARIES; ADR-012/015; future docs marked deferred | Steve / Ernie / Burt | Slice adds scheduling, turf, blast mail, etc. | mitigating | Scope-control audit FAIL |
| RISK-013 | Infrastructure | Missing GitHub remote delays push and deploy chain | Low (resolved for GitHub) | Medium | Remote connected: https://github.com/Grappe501/citizens.git; Burt pushes after slices | Steve / Burt | Any need to prove remote deploy | mitigating (GitHub done; Netlify still open) | Does not close documentation gate; Netlify still blocks deploy evidence |
| RISK-014 | Infrastructure | Failed Netlify deploys after app exists | Medium | Medium | ADR-002; rollback plan; deploy return format | Burt | Red deploy on main post-gate | watch | Launch ops blocker |
| RISK-015 | Workspace | C-drive cache leakage or project files outside `H:\citizens` | Medium | Medium | H-drive protocol; enter-workspace script; verify script | Burt | Tooling writes under `%LOCALAPPDATA%` project caches by misconfig | mitigating | H-drive compliance FAIL if project-controlled |
| RISK-016 | Trust | Unverified public progress counters | Medium | High | Default off; DEP-012; no vanity metrics | Steve / Ernie | UI shows live counts without rules | watch | Content trust FAIL |
| RISK-017 | Trust / legal | Claiming ~60,000 supporters before verified | Medium under timeline pressure | High | Forbid unverified headcount claims; evidence standard | Steve / Ernie | Marketing copy cites 60k without ledger | watch | Gate FAIL for trust/legal |
| RISK-018 | Legal / UX | Presenting a pledge as a legally valid petition signature | Medium | High | DEP-013; explicit pledge≠petition labeling on CTA/forms | Ernie / Burt | Pledge success page says “signed petition” | watch | Legal + form audit FAIL |
| RISK-019 | Messaging | Partisan framing that weakens cross-ideological trust | Medium | Medium | PUBLIC_TRUST_COMMITMENTS; message guardrails; review tone | Ernie / Steve | Copy alienates half the audience needlessly | watch | Content alignment finding |
| RISK-020 | Compliance / trust | Accepting or appearing to accept prohibited funding | Low–Medium | High | Funding principles page; donations scope decision (DEP-018); no implied pay-to-play | Steve | Donate CTA without legal posture | watch | Launch funding review required |
| RISK-021 | Accessibility | Accessibility failures (WCAG 2.2 AA misses) | Medium | High | A11y standard docs; design + test phases; checklist | Burt / Ernie | Forms/maps without keyboard/SR paths | watch | A11y audit FAIL |
| RISK-022 | UX | Mobile form abandonment from long or hostile flows | Medium | Medium | Mobile-first requirements; conversion-without-manipulation; field minimization | Ernie / Burt | Multi-screen mandatory fields | watch | UX audit finding; conversion risk |
| RISK-023 | Process | Timeline pressure overriding legal accuracy | High in 24h framing | High | Documentation gate; Phase 1 before final claims; Steve enforces accuracy-over-speed | Steve / Ernie / Burt | Request to “just publish” unverified law | mitigating | Gate must stay CLOSED until research/content ready |
| RISK-024 | Legal process | No formal legal review before launch if Steve expected one | Medium | High | OPEN_QUESTIONS; LEGAL_VERIFICATION_GATE; do not imply counsel signed off | Steve | Launch without recording review posture | watch | Launch checklist item must be explicit |
| RISK-025 | Ops | Leadership applications arrive with no owner | Medium | Medium | DEP-017 decide recipient before leadership go-live | Steve | Leadership form live undirected | watch | Organizing intake ops FAIL |

---

## Risk review cadence

| When | Action |
|---|---|
| End of each phase | Update statuses and triggers hit |
| Before Phase 7 | Re-score legal and scope risks with evidence |
| Before production launch | Close or accept with Steve record each High impact open risk |
| Post-launch (Phase 14) | Add operational risks from real traffic |

---

## Related documents

- `DEPENDENCY_REGISTER.md`
- `OPEN_QUESTIONS.md`
- `docs/00-governance/SCOPE_BOUNDARIES.md`
- `.project/RISK_REGISTER.json`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
