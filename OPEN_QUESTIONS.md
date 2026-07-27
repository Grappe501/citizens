# Open Questions

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

**Project:** Citizens
**Canonical root:** `H:\citizens`
**Document role:** Decision and research question backlog
**Last updated:** 2026-07-27

**Operating rule:** Do not demand Steve answers now unless a question blocks the next slice. Phase 1A research start is not blocked by naming, domain, donations, or GitHub remote. GitHub remote blocks push/deploy evidence only.

| Marker | Meaning |
|---|---|
| `safe_during_phase_1` | May remain unresolved while Phase 1 research proceeds |
| `decide_before_content_freeze` | Needed before final public copy freeze |
| `decide_before_forms_live` | Needed before Phase 10 intake go-live |
| `decide_before_launch` | Needed before Phase 13 production launch |
| `blocks_phase_1A` | Would block 1A — **none currently** |

---

## Steve decisions

| ID | Question | Resolution window | Phase 1 marker | Notes |
|---|---|---|---|---|
| OQ-S-001 | Final public project name? | Branding / ADR-024 | safe_during_phase_1 | Working title sufficient for research docs |
| OQ-S-002 | Final domain? | Launch / DNS | safe_during_phase_1 | Plan URLs provisionally; cut over later |
| OQ-S-003 | Public posture: explicitly nonpartisan, cross-partisan, or issue-advocacy? | Vision / content | safe_during_phase_1; decide_before_content_freeze | Guardrails can draft options |
| OQ-S-004 | Whether supporters may publicly identify themselves? | Privacy / county UX | safe_during_phase_1; decide_before_forms_live | Default planning: opt-in only if ever public |
| OQ-S-005 | Whether live public supporter counts will be displayed? | Trust / launch | safe_during_phase_1; decide_before_launch | Default planning: off until verified rules exist |
| OQ-S-006 | Whether donations are part of launch scope? | Funding / compliance | safe_during_phase_1; decide_before_launch | Affects funding page and CTAs |
| OQ-S-007 | Whether a formal legal review will occur before launch? | Launch gate | safe_during_phase_1; decide_before_launch | Must be explicit yes/no/who—not implied |
| OQ-S-008 | Who receives leadership applications? | Admin ops | safe_during_phase_1; decide_before_forms_live | DEP-017 |
| OQ-S-009 | Whether email confirmation is required? | Forms / email | safe_during_phase_1; decide_before_forms_live | Ties to ADR-008 |
| OQ-S-010 | Whether text messaging is launch scope or consent-only preparation? | Privacy / SMS | safe_during_phase_1; decide_before_forms_live | ADR-009 |
| OQ-S-011 | Whether town halls begin immediately after the November 2026 general election? | Program ops | safe_during_phase_1 | Content can stay interest-collection only |
| OQ-S-012 | Whether public county pages launch with zero-state placeholders or only active counties? | County UX | safe_during_phase_1; decide_before_content_freeze | Affects Phase 3E/9 |
| OQ-S-013 | GitHub repository creation/connection? | Infra | resolved | Connected: https://github.com/Grappe501/citizens.git; main pushed |
| OQ-S-014 | Netlify site connection? | Infra | safe_during_phase_1 | After GitHub; not needed for Phase 1 research |

**Steve action required now:** none for Phase 0 documentation or Phase 1A start. Optional: connect GitHub when convenient so Burt can push.

---

## Legal research

| ID | Question | Resolution window | Phase 1 marker | Notes |
|---|---|---|---|---|
| OQ-L-001 | What exact holdings and non-holdings must every public CU summary include? | Phase 1A/1F | resolved during Phase 1 | Primary research task |
| OQ-L-002 | What are the current Arkansas initiative, referendum, and constitutional amendment requirements? | Phase 1B/1F | Phase 1B planning-complete; public verification continues in 1F | DEP-001/002 partially satisfied by `research/arkansas-law/`; litigation follow-ups remain |
| OQ-L-003 | What is the exact Hawaii legislative vehicle and status for the case study? | Phase 1C | resolved during Phase 1 | DEP-003 |
| OQ-L-004 | What is the exact Montana measure/history and outcome framing? | Phase 1D | resolved during Phase 1 | DEP-004 |
| OQ-L-005 | Which federal and state reform options can be described without implying unlawful state power? | Phase 1E/1F | resolved during Phase 1 | Pair with RISK-001 |
| OQ-L-006 | Which claims are educational opinion vs citeable legal fact? | Phase 1F ongoing | resolved during Phase 1 | Claims register taxonomy |

---

## Content

| ID | Question | Resolution window | Phase 1 marker | Notes |
|---|---|---|---|---|
| OQ-C-001 | Exact pledge language? | Phase 2 / forms | safe_during_phase_1; decide_before_forms_live | Do not invent final pledge in Phase 0/1 |
| OQ-C-002 | How strongly to emphasize constitutional conservatism vs progressive reform audiences on the landing hero? | Phase 2 | safe_during_phase_1 | Depends partly on OQ-S-003 |
| OQ-C-003 | FAQ depth vs drilldown depth tradeoff? | Phase 2E | safe_during_phase_1 | Planning matrix decides later |
| OQ-C-004 | Tone for “what the ruling did not do” pages? | Phase 2C | safe_during_phase_1 | Must stay claim-linked |

---

## Technical

| ID | Question | Resolution window | Phase 1 marker | Notes |
|---|---|---|---|---|
| OQ-T-001 | Final application framework? | Phase 6A / ADR-003 | safe_during_phase_1 | Not selected in Phase 0 |
| OQ-T-002 | Database provider and data-access layer? | Phase 5–6 / ADR-004/005 | safe_during_phase_1 | |
| OQ-T-003 | Search implementation approach? | Phase 6 / ADR-019 | safe_during_phase_1 | |
| OQ-T-004 | CMS vs git-backed content storage? | Phase 6 / ADR-020 | safe_during_phase_1 | |
| OQ-T-005 | Error monitoring vendor? | Phase 6 / ADR-018 | safe_during_phase_1 | |

---

## Privacy

| ID | Question | Resolution window | Phase 1 marker | Notes |
|---|---|---|---|---|
| OQ-P-001 | Whether full residential address is required at first contact? | Phase 5 forms | safe_during_phase_1; decide_before_forms_live | Prefer minimize (RISK-006) |
| OQ-P-002 | Retention periods by record type? | Phase 5D | safe_during_phase_1; decide_before_forms_live | |
| OQ-P-003 | Public identification / directory rules? | Phase 5 / ADR-013 | safe_during_phase_1 | Ties to OQ-S-004 |
| OQ-P-004 | Export and deletion SLA for requests? | Phase 5 / ADR-023 | safe_during_phase_1; decide_before_forms_live | |

---

## Design

| ID | Question | Resolution window | Phase 1 marker | Notes |
|---|---|---|---|---|
| OQ-D-001 | Visual direction and brand marks? | Phase 4A | safe_during_phase_1 | |
| OQ-D-002 | Typography and token system choices? | Phase 4B | safe_during_phase_1 | |
| OQ-D-003 | Citation/footnote visual pattern density? | Phase 4D | safe_during_phase_1 | Must not hide legal qualifiers |

---

## Launch

| ID | Question | Resolution window | Phase 1 marker | Notes |
|---|---|---|---|---|
| OQ-LN-001 | Soft-launch audience and duration? | Phase 15-launch docs / Phase 12 | safe_during_phase_1; decide_before_launch | |
| OQ-LN-002 | Content freeze start relative to legal verification? | Launch gate | safe_during_phase_1; decide_before_launch | |
| OQ-LN-003 | Production analytics enabled at T0? | Phase 6E/13 | safe_during_phase_1; decide_before_launch | |

---

## Future expansion

| ID | Question | Resolution window | Phase 1 marker | Notes |
|---|---|---|---|---|
| OQ-F-001 | When (if ever) to authorize volunteer-management Phase 1 features post-launch? | Phase 14+ | safe_during_phase_1 | Explicitly deferred now |
| OQ-F-002 | Petition circulation management priority vs legislative action network? | Future register | safe_during_phase_1 | Not launch scope |
| OQ-F-003 | Training/certification system necessity? | Future roadmap | safe_during_phase_1 | Deferred |

---

## Question intake rules

1. New questions get an ID in the right section and a Phase 1 marker.
2. Closing a question requires owner, date, and pointer to ADR, research note, or Steve decision record.
3. Burt must not treat silence as approval of implementation scope.

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
