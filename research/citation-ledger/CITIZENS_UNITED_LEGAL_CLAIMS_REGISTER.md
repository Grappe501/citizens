# Citizens United — Legal Claims Register (Phase 1A)

**Gate:** CLOSED
**Updated:** 2026-07-27
**Companion JSON:** `CITIZENS_UNITED_LEGAL_CLAIMS_REGISTER.json`
**Minimum required:** 50 | **This ledger:** 55
**Sources:** Cross-ref `CITIZENS_UNITED_SOURCE_MANIFEST` (`CU-SRC-*`)

## How to use

- Every claim needs a primary authority **or** an explicit unresolved / `requires_follow_up` note.
- Do **not** mark interpretive or contested claims as uncontested.
- `safeForOverviewPage` is conservative: high-confidence, uncontested doctrinal/procedural facts only.
- Spending data and contested consequences default to qualification + legal review flags.

## Status legend

`draft` | `source_identified` | `verified` | `requires_qualification` | `contested` | `rejected` | `requires_legal_review`

---

## Claims

### Holdings & doctrinal core

| claimId | Topic | Statement (short) | Type | Confidence | Safe overview | Status |
|---------|-------|-------------------|------|------------|---------------|--------|
| CU-001 | Holding | CU held unconstitutional BCRA/FECA restrictions barring corporations and unions from using general treasury funds for independent expenditures and electioneering communications. | holding | high | yes* | source_identified |
| CU-002 | Overruling | CU overruled *Austin v. Michigan Chamber of Commerce*. | holding | high | yes | source_identified |
| CU-003 | Overruling | CU overruled *McConnell* in part as to corporate/union treasury funding of electioneering communications. | holding | high | yes | source_identified |
| CU-004 | Disclosure | CU upheld the challenged disclosure and disclaimer requirements as applied to the ads and movie at issue. | holding | high | yes | source_identified |
| CU-005 | Anti-distortion | Majority rejected the anti-distortion rationale from *Austin* as a basis to ban corporate independent expenditures. | holding | high | with qual | source_identified |
| CU-006 | Speaker identity | Majority held the government may not suppress political speech based solely on the speaker’s corporate identity for independent expenditures. | holding | high | with qual | source_identified |
| CU-007 | Contribution limits | CU did **not** invalidate base limits on contributions to candidates or traditional PACs that make contributions. | interpretive claim | high | yes | source_identified |
| CU-008 | Foreign nationals | CU did not authorize foreign nationals to spend in U.S. elections; separate FECA foreign-national bans remain. | statutory fact / interpretive | medium | with qual | requires_qualification |
| CU-009 | Coordination | Independent expenditures that are coordinated with a candidate may be treated as contributions; CU does not eliminate coordination rules. | regulatory fact | high | yes | source_identified |
| CU-010 | Soft money parties | CU did not strike BCRA’s soft-money restrictions on political parties as such. | interpretive claim | medium | with qual | requires_qualification |

\*Overview-safe if carefully worded; avoid “corporations are people” shorthand.

### Procedure & case history

| claimId | Topic | Statement | Type | Status |
|---------|-------|-----------|------|--------|
| CU-011 | Procedure | Citizens United challenged application of BCRA to *Hillary: The Movie* and related ads. | procedural fact | source_identified |
| CU-012 | Procedure | The Supreme Court ordered reargument on broader questions, including whether to overrule *Austin* and part of *McConnell*. | procedural fact | source_identified |
| CU-013 | Procedure | Decision issued January 21, 2010; docket No. 08-205. | procedural fact | source_identified |
| CU-014 | Procedure | Majority opinion by Justice Kennedy; Chief Justice Roberts and Justices Scalia, Alito joined in full; Thomas joined in part; Stevens dissent (joined by Ginsburg, Breyer, Sotomayor). | procedural fact | source_identified |
| CU-015 | Syllabus | The syllabus is not the opinion of the Court and is prepared by the Reporter for convenience. | procedural fact | source_identified |

### What CU did / did not do

| claimId | Topic | Statement | Type | Disputed? | Status |
|---------|-------|-----------|------|-----------|--------|
| CU-016 | Scope | CU concerned independent expenditures / electioneering communications, not a blanket end to all campaign finance regulation. | interpretive claim | uncontested (careful wording) | source_identified |
| CU-017 | Misconception | Popular claim “CU held that corporations are people” is a **mischaracterization**; the opinion addresses First Amendment protection of political speech by corporations, not corporate personhood as a general doctrine. | common misconception | contested framing | contested |
| CU-018 | Misconception | CU alone did not create Super PACs; Super PAC contribution structure rests heavily on *SpeechNow* + FEC AOs after CU. | common misconception | uncontested if carefully stated | source_identified |
| CU-019 | Misconception | CU did not abolish disclosure of independent expenditures. | common misconception | uncontested | source_identified |
| CU-020 | Scope | CU did not strike contribution limits to candidates. | interpretive claim | uncontested | source_identified |
| CU-021 | Scope | CU did not decide the constitutionality of all state corporate expenditure laws in one stroke; *ATP v. Bullock* later applied CU to Montana. | interpretive / historical | uncontested | source_identified |
| CU-022 | Consequence | Assertion that CU “caused” all post-2010 outside spending growth is a contested causal claim; safer language is that CU (with SpeechNow/AOs) *enabled in part* or *coincided with* growth. | contested consequence | disputed | contested |

### SpeechNow & Super PACs

| claimId | Topic | Statement | Type | Status |
|---------|-------|-----------|------|--------|
| CU-023 | SpeechNow | *SpeechNow.org v. FEC*, 599 F.3d 686 (D.C. Cir. 2010), held contribution limits unconstitutional as applied to a PAC making only independent expenditures. | holding | source_identified |
| CU-024 | SpeechNow | SpeechNow is a D.C. Circuit decision, not a Supreme Court holding. | procedural fact | source_identified |
| CU-025 | Super PACs | FEC AO 2010-09 and AO 2010-11 addressed unlimited contributions to IE-only committees after CU/SpeechNow. | regulatory fact | source_identified |
| CU-026 | Super PACs | “Super PAC” is a common label for independent-expenditure-only committees that may accept unlimited contributions from permissible sources, subject to coordination and other rules. | interpretive / regulatory | requires_qualification |
| CU-027 | Super PACs | Corporations and unions may contribute to IE-only PACs under the post-SpeechNow/AO framework (subject to other law), which is distinct from CU’s expenditure holding. | regulatory fact | requires_qualification |

### Disclosure & regulation that remains

| claimId | Topic | Statement | Type | Status |
|---------|-------|-----------|------|--------|
| CU-028 | Disclosure | Federal independent expenditure reporting (e.g., Form 5) continues after CU. | regulatory fact | source_identified |
| CU-029 | Disclosure | Disclaimer requirements for independent expenditures / electioneering communications remain a core compliance topic. | regulatory fact | source_identified |
| CU-030 | Dark money | CU did not create 501(c) “dark money” organizations; nonprofit disclosure regimes are largely separate statutes/regulations and remain contested policy terrain. | interpretive / contested | contested |
| CU-031 | Buckley lineage | Buckley’s contribution/expenditure distinction remains foundational after CU. | interpretive claim | source_identified |
| CU-032 | WRTL | *WRTL* (2007) provided as-applied protection for certain “issue ads” before CU’s broader facial holding. | holding / historical | source_identified |

### Related cases

| claimId | Topic | Statement | Type | Status |
|---------|-------|-----------|------|--------|
| CU-033 | McCutcheon | *McCutcheon* (2014) struck aggregate contribution limits; base limits remain—distinct from CU. | holding | source_identified |
| CU-034 | ATP | *American Tradition Partnership v. Bullock* applied CU to invalidate Montana’s corporate expenditure ban. | holding | source_identified |
| CU-035 | Bennett | *Arizona Free Enterprise v. Bennett* struck matching-funds triggers in public financing—post-CU speech doctrine application. | holding | source_identified |
| CU-036 | Bellotti | *Bellotti* (1978) protected corporate speech in a referendum context and is part of CU’s doctrinal lineage. | historical fact | source_identified |
| CU-037 | Caperton | *Caperton* concerns judicial due process/recusal from extreme spending; it is not a holding about corporate IE bans. | interpretive | requires_qualification |

### Statutory / FECA-BCRA facts

| claimId | Topic | Statement | Type | Status |
|---------|-------|-----------|------|--------|
| CU-038 | BCRA | BCRA (Pub. L. 107-155) created the federal electioneering communications regime challenged in relevant part in CU. | statutory fact | source_identified |
| CU-039 | FECA | Former 2 U.S.C. §441b (now Title 52 relocation) restricted corporate/union contributions and expenditures; CU addressed expenditure/electioneering aspects of that regime. | statutory fact | requires_qualification |
| CU-040 | Code relocate | FECA provisions formerly in Title 2 were relocated to Title 52; cite forms carefully. | statutory fact | source_identified |
| CU-041 | Soft money | BCRA soft-money restrictions on national parties are a different regulatory axis from the corporate IE ban struck in CU. | interpretive / statutory | requires_qualification |

### Spending data caveats

| claimId | Topic | Statement | Type | Status |
|---------|-------|-----------|------|--------|
| CU-042 | Spending | Outside spending after 2010 rose substantially in successive cycles per FEC/OpenSecrets trackers; exact latest-cycle totals require verification. | spending data | requires_follow_up |
| CU-043 | Spending | Dollar figures must specify cycle, nominal vs inflation-adjusted, and whether Super PAC, IE, electioneering, or “outside spending” definitions apply. | spending data | source_identified |
| CU-044 | Spending | OpenSecrets aggregates FEC data with its own methodology; treat as Tier 2/3 and disclose caveats. | spending data | requires_qualification |
| CU-045 | Causation | Prefer “followed,” “coincided with,” or “enabled in part by CU and SpeechNow,” not unsupported “CU caused.” | contested consequence | contested |
| CU-046 | 2024 cycle | 2024-cycle outside spending totals are marked requires_follow_up until official/complete figures are retrieved and documented. | spending data | requires_follow_up |

### Misconceptions & contested framings

| claimId | Topic | Statement | Type | Status |
|---------|-------|-----------|------|--------|
| CU-047 | Misconception | CU did not hold that money is speech in a slogan sense; doctrine protects spending as a means of political speech (*Buckley* lineage, reiterated in CU context). | common misconception | requires_qualification |
| CU-048 | Misconception | CU did not eliminate contribution limits to candidates. | common misconception | source_identified |
| CU-049 | Misconception | Equating CU with unlimited secret corporate donations to candidates is incorrect; candidate contribution limits and disclosure rules remain. | common misconception | source_identified |
| CU-050 | Dissent | The Stevens dissent argued the majority broke from precedent and would damage the integrity of elections; dissenting views are contested interpretations, not holdings. | contested / interpretive | contested |
| CU-051 | Majority rationale | Majority emphasized that independent expenditures do not give rise to *quid pro quo* corruption under existing doctrine—this framing is contested by critics and dissent. | contested consequence | contested |
| CU-052 | Public financing | Public financing systems remain constitutionally available in many forms, though *Bennett* constrains certain matching triggers. | interpretive | requires_qualification |
| CU-053 | Unions | CU’s expenditure holding applies to labor unions as well as corporations regarding treasury-funded IEs/electioneering communications. | holding | source_identified |
| CU-054 | PACs | CU did not eliminate the option for corporations/unions to speak through separate segregated funds (PACs); it held they could not be limited to only that channel for independent expenditures. | holding / interpretive | source_identified |
| CU-055 | Product gate | No overview page may assert unverified 2024 spending totals or causal claims without legal/data review; Gate CLOSED for product copy. | procedural / governance | draft |

---

## Confidence & safety notes

1. Mark `verified` only after local review of primary PDFs/AOs.
2. Contested consequences and common misconceptions: `safeForOverviewPage=false` unless rewritten as “critics argue / dissent argued.”
3. Spending claims: always attach methodology block from spending findings ledger.
4. SpeechNow vs CU separation is a **non-negotiable** overview hygiene rule.

## Gate

**CLOSED.** Claims are research inventory, not approved product text.
