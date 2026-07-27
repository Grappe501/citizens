# Citizens United — Source Manifest (Phase 1A)

**Gate:** CLOSED (research ledgers only; no app code)
**Updated:** 2026-07-27
**Companion JSON:** `CITIZENS_UNITED_SOURCE_MANIFEST.json`
**Minimum:** ≥25 sources (this ledger: 28)

## Tier rules

| Tier | Meaning | Typical materials |
|------|---------|-------------------|
| 1 | Primary official | SCOTUS slip opinions/PDFs, official dockets, U.S. Code / Statutes at Large, FEC official pages & AOs |
| 2 | Authoritative secondary / official summaries | CRS, LII curated pages, FEC explanatory guidance, peer-reviewed or government data reports |
| 3 | Tertiary / advocacy / news / spending trackers | OpenSecrets summaries, commentary, media; usable only with methodology caveats |

**Status legend:** `identified` → `retrieved` → `reviewed` → `verified` | `requires_follow_up`
Mark **verified** only after primary official materials are reviewed locally. Spending / cycle data often remains `requires_follow_up`.

**Copyright:** Prefer paraphrase. Short quotes only with page cites; see quote ledger and directory READMEs.

---

## Sources (summary table)

| sourceId | Title (short) | Tier | Type | Status |
|----------|---------------|------|------|--------|
| CU-SRC-001 | Citizens United v. FEC — Opinion PDF | 1 | SCOTUS opinion | identified |
| CU-SRC-002 | Citizens United — Syllabus | 1 | Syllabus | identified |
| CU-SRC-003 | SCOTUS Docket 08-205 | 1 | Docket | identified |
| CU-SRC-004 | FEC Citizens United page | 1 | Agency page | identified |
| CU-SRC-005 | FEC SpeechNow.org page | 1 | Agency page | identified |
| CU-SRC-006 | LII — Citizens United | 2 | Secondary curated | identified |
| CU-SRC-007 | Buckley v. Valeo | 1 | SCOTUS opinion | identified |
| CU-SRC-008 | Austin v. Michigan Chamber | 1 | SCOTUS opinion | identified |
| CU-SRC-009 | McConnell v. FEC | 1 | SCOTUS opinion | identified |
| CU-SRC-010 | FEC v. Wisconsin Right to Life | 1 | SCOTUS opinion | identified |
| CU-SRC-011 | SpeechNow.org v. FEC opinion | 1 | Circuit opinion | identified |
| CU-SRC-012 | McCutcheon v. FEC | 1 | SCOTUS opinion | identified |
| CU-SRC-013 | American Tradition Partnership v. Bullock | 1 | SCOTUS opinion | identified |
| CU-SRC-014 | Arizona Free Enterprise Club v. Bennett | 1 | SCOTUS opinion | identified |
| CU-SRC-015 | First National Bank of Boston v. Bellotti | 1 | SCOTUS opinion | identified |
| CU-SRC-016 | BCRA (Pub. L. 107-155) | 1 | Statute | identified |
| CU-SRC-017 | FECA (2 U.S.C. / 52 U.S.C.) | 1 | Statute | identified |
| CU-SRC-018 | FEC AO 2010-09 (Club for Growth) | 1 | Advisory opinion | identified |
| CU-SRC-019 | FEC AO 2010-11 (Commonsense Ten) | 1 | Advisory opinion | identified |
| CU-SRC-020 | FEC independent expenditures guidance | 1 | Agency guidance | identified |
| CU-SRC-021 | CRS — campaign finance overview | 2 | CRS report | identified |
| CU-SRC-022 | OpenSecrets — outside spending | 2/3 | Data aggregator | requires_follow_up |
| CU-SRC-023 | FEC — independent expenditure aggregates | 1/2 | Official data | requires_follow_up |
| CU-SRC-024 | CRS — Super PACs / disclosure | 2 | CRS report | identified |
| CU-SRC-025 | Caperton v. A.T. Massey Coal | 1 | SCOTUS (related) | identified |
| CU-SRC-026 | FEC Form 5 / IE reporting instructions | 1 | Regulatory form | identified |
| CU-SRC-027 | Oyez — Citizens United overview | 3 | Tertiary summary | identified |
| CU-SRC-028 | SCOTUS oral argument audio/transcript 08-205 | 1 | Oral argument | identified |

---

## Detailed entries

### CU-SRC-001 — Citizens United v. FEC (Opinion PDF)
- **documentType:** Supreme Court opinion (slip / U.S. Reports PDF)
- **authorOrAuthority:** Supreme Court of the United States (Kennedy, J., majority)
- **courtOrAgency:** SCOTUS
- **identifier:** 558 U.S. 310 (2010); No. 08-205
- **date:** 2010-01-21
- **url:** https://www.supremecourt.gov/opinions/09pdf/08-205.pdf
- **localArchivedPath:** `archives/` (not yet retrieved)
- **tier:** 1 | **primaryOrSecondary:** primary | **officialOrUnofficial:** official
- **topicTags:** corporate independent expenditures; electioneering communications; §441b; overruling Austin; partial overruling McConnell
- **keyPropositions:** Government may not ban corporations/unions from using general treasury funds for independent expenditures; disclosure upheld in relevant part
- **relevantSections:** Parts III–IV (majority); syllabus cross-ref
- **status:** identified | **notes:** Canonical primary text. Verify PDF checksum on retrieval. Syllabus is not the opinion.

### CU-SRC-002 — Citizens United syllabus
- **documentType:** Syllabus (Court-prepared headnote)
- **identifier:** Syllabus to 558 U.S. 310
- **url:** Same PDF as opinion (syllabus precedes opinion) / LII mirror
- **tier:** 1 | **primary:** primary | **official:** official
- **status:** identified
- **notes:** Syllabus is prepared by Reporter for convenience; not part of Court’s opinion. Prefer citing opinion body for holdings.

### CU-SRC-003 — Docket 08-205
- **documentType:** Supreme Court docket
- **identifier:** No. 08-205
- **url:** https://www.supremecourt.gov/docket/docketfiles/html/public/08-205.html
- **tier:** 1 | **status:** identified
- **notes:** Procedural history, reargument order, briefing, decision date. Use for procedural facts only.

### CU-SRC-004 — FEC Citizens United page
- **documentType:** Agency informational / litigation page
- **authorOrAuthority:** Federal Election Commission
- **url:** https://www.fec.gov/legal-resources/court-cases/citizens-united-v-fec/
- **tier:** 1 | **status:** identified
- **notes:** Official agency framing of case impact on Commission practice; confirm current URL on access.

### CU-SRC-005 — FEC SpeechNow.org page
- **documentType:** Agency court-cases page
- **authorOrAuthority:** FEC
- **url:** https://www.fec.gov/legal-resources/court-cases/speechnow-org-v-fec/
- **tier:** 1 | **status:** identified
- **notes:** Essential companion to CU for IE-only / Super PAC contribution-limit story. Do not conflate with CU holding.

### CU-SRC-006 — LII Cornell — Citizens United
- **documentType:** Curated case page / opinion HTML
- **authorOrAuthority:** Legal Information Institute (Cornell)
- **url:** https://www.law.cornell.edu/supct/html/08-205.ZO.html
- **tier:** 2 | **primaryOrSecondary:** secondary | **officialOrUnofficial:** unofficial
- **status:** identified
- **notes:** Research aid; verify against SCOTUS PDF for quotations and page cites.

### CU-SRC-007 — Buckley v. Valeo
- **documentType:** SCOTUS opinion
- **identifier:** 424 U.S. 1 (1976)
- **url:** https://supreme.justia.com/cases/federal/us/424/1/ (unofficial); prefer Library of Congress / official U.S. Reports
- **tier:** 1 | **status:** identified
- **notes:** Contribution vs expenditure distinction; independent expenditure protections; disclosure framework. Foundational.

### CU-SRC-008 — Austin v. Michigan Chamber of Commerce
- **documentType:** SCOTUS opinion
- **identifier:** 494 U.S. 652 (1990)
- **tier:** 1 | **status:** identified
- **notes:** Corporate independent expenditure ban upheld; **overruled** by Citizens United.

### CU-SRC-009 — McConnell v. FEC
- **documentType:** SCOTUS opinion
- **identifier:** 540 U.S. 93 (2003)
- **tier:** 1 | **status:** identified
- **notes:** Upheld BCRA electioneering communication restrictions as applied to corporations/unions in relevant part; **partially overruled** by CU as to corporate/union treasury funding of electioneering communications.

### CU-SRC-010 — FEC v. Wisconsin Right to Life, Inc.
- **documentType:** SCOTUS opinion
- **identifier:** 551 U.S. 449 (2007)
- **tier:** 1 | **status:** identified
- **notes:** As-applied relief for “issue ads” that are not express advocacy or functional equivalent; bridge between McConnell and CU.

### CU-SRC-011 — SpeechNow.org v. FEC
- **documentType:** D.C. Circuit opinion
- **identifier:** 599 F.3d 686 (D.C. Cir. 2010) (en banc)
- **url:** https://www.cadc.uscourts.gov/internet/opinions.nsf/ (locate PDF by docket)
- **tier:** 1 | **status:** identified
- **notes:** Contribution limits to IE-only PACs unconstitutional; with CU, key to Super PAC structure. Not a SCOTUS holding.

### CU-SRC-012 — McCutcheon v. FEC
- **documentType:** SCOTUS opinion
- **identifier:** 572 U.S. 185 (2014)
- **tier:** 1 | **status:** identified
- **notes:** Aggregate contribution limits struck; base limits remain. Distinct from CU independent-expenditure holding.

### CU-SRC-013 — American Tradition Partnership, Inc. v. Bullock
- **documentType:** SCOTUS opinion (per curiam)
- **identifier:** 567 U.S. 516 (2012)
- **tier:** 1 | **status:** identified
- **notes:** Applied CU to invalidate Montana corporate expenditure restriction; confirms CU’s reach beyond federal BCRA.

### CU-SRC-014 — Arizona Free Enterprise Club’s Freedom Club PAC v. Bennett
- **documentType:** SCOTUS opinion
- **identifier:** 564 U.S. 721 (2011)
- **tier:** 1 | **status:** identified
- **notes:** Matching-funds trigger for publicly financed candidates struck; post-CU speech/expenditure doctrine application.

### CU-SRC-015 — First National Bank of Boston v. Bellotti
- **documentType:** SCOTUS opinion
- **identifier:** 435 U.S. 765 (1978)
- **tier:** 1 | **status:** identified
- **notes:** Corporate speech in referendum context; cited heavily in CU majority lineage.

### CU-SRC-016 — Bipartisan Campaign Reform Act of 2002 (BCRA)
- **documentType:** Statute
- **identifier:** Pub. L. No. 107-155, 116 Stat. 81
- **tier:** 1 | **status:** identified
- **notes:** Soft money; electioneering communications. Cite specific sections (§§ 201, 203 historically) with current U.S. Code renumbering awareness.

### CU-SRC-017 — Federal Election Campaign Act (FECA) as amended
- **documentType:** Statute / U.S. Code
- **identifier:** Formerly 2 U.S.C. § 441 et seq.; now largely 52 U.S.C. § 30101 et seq. (incl. former §441b)
- **tier:** 1 | **status:** identified
- **notes:** Always note pre/post Title 52 relocation. Corporate/union contribution and expenditure restrictions historically in §441b.

### CU-SRC-018 — FEC Advisory Opinion 2010-09 (Club for Growth)
- **documentType:** FEC advisory opinion
- **identifier:** AO 2010-09
- **url:** https://www.fec.gov/files/legal/aos/2010-09/
- **tier:** 1 | **status:** identified
- **notes:** IE-only committees; contribution limits after SpeechNow/CU. Confirm exact AO text and date on retrieval.

### CU-SRC-019 — FEC Advisory Opinion 2010-11 (Commonsense Ten)
- **documentType:** FEC advisory opinion
- **identifier:** AO 2010-11
- **tier:** 1 | **status:** identified
- **notes:** Often paired with AO 2010-09 for unlimited contributions to IE-only PACs from individuals/corporations/unions (subject to other law).

### CU-SRC-020 — FEC independent expenditures / IE-only committee guidance
- **documentType:** Agency guidance / explanations
- **authorOrAuthority:** FEC
- **url:** https://www.fec.gov/help-candidates-and-committees/making-independent-expenditures/
- **tier:** 1 | **status:** identified
- **notes:** Operational definitions of IE coordination, reporting. Cross-check date of last update.

### CU-SRC-021 — CRS campaign finance overview
- **documentType:** CRS report
- **authorOrAuthority:** Congressional Research Service
- **identifier:** e.g., R41542 / related (confirm current number)
- **tier:** 2 | **status:** identified
- **notes:** Tier 2 summary of doctrine and statutes; good for orientation; not a substitute for opinions.

### CU-SRC-022 — OpenSecrets outside spending tracker
- **documentType:** Data aggregator / NGO report
- **authorOrAuthority:** Center for Responsive Politics / OpenSecrets
- **url:** https://www.opensecrets.org/outsidespending/
- **tier:** 2 or 3 depending on use | **status:** requires_follow_up
- **notes:** Useful for spending *trends*; methodology, FEC source lags, and cycle definitions required. Never imply causation from CU alone. Refresh for 2024+ cycles.

### CU-SRC-023 — FEC official spending / IE data products
- **documentType:** Official data / bulk downloads / summaries
- **authorOrAuthority:** FEC
- **url:** https://www.fec.gov/data/
- **tier:** 1 (raw) / 2 (summaries) | **status:** requires_follow_up
- **notes:** Prefer FEC for official aggregates; document query filters, date retrieved, and whether figures are incomplete for ongoing cycles.

### CU-SRC-024 — CRS Super PACs / disclosure reports
- **documentType:** CRS report
- **tier:** 2 | **status:** identified
- **notes:** Distinguishes CU vs SpeechNow roles; disclosure regimes. Confirm report number and revision date.

### CU-SRC-025 — Caperton v. A.T. Massey Coal Co.
- **documentType:** SCOTUS opinion
- **identifier:** 556 U.S. 868 (2009)
- **tier:** 1 | **status:** identified
- **notes:** Judicial due process / extreme campaign spending context; sometimes misused in CU debates. Keep scope clear.

### CU-SRC-026 — FEC Form 5 and IE reporting instructions
- **documentType:** Regulatory form / instructions
- **authorOrAuthority:** FEC
- **tier:** 1 | **status:** identified
- **notes:** Grounds disclosure claims about who must report independent expenditures.

### CU-SRC-027 — Oyez Citizens United
- **documentType:** Educational tertiary summary
- **authorOrAuthority:** Oyez Project
- **tier:** 3 | **status:** identified
- **notes:** Orientation only; not citable for holdings.

### CU-SRC-028 — Oral argument / reargument (08-205)
- **documentType:** Oral argument audio & transcript
- **authorOrAuthority:** SCOTUS
- **url:** https://www.supremecourt.gov/oral_arguments/argument_transcripts/ (2009 Term)
- **tier:** 1 | **status:** identified
- **notes:** Procedural/historical color; questions are not holdings.

---

## Retrieval checklist (Phase 1A → 1B)

1. Download CU opinion PDF + SHA256 into `archives/`.
2. Mirror FEC CU / SpeechNow pages (HTML + access date).
3. Retrieve SpeechNow.pdf (CADC), AO 2010-09 / 2010-11 PDFs.
4. Pull statutory text for BCRA §§ at issue and current 52 U.S.C. citations.
5. Snapshot OpenSecrets/FEC methodology notes before quoting any dollar figures.
6. Promote status only after local review; spending rows stay `requires_follow_up` until cycle-complete verification.

## Gate note

**Gate CLOSED.** These ledgers identify sources; they do not authorize product copy, UI claims, or app implementation.
