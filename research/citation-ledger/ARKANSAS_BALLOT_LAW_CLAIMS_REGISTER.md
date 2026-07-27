# Arkansas Ballot Law — Claims Register (Phase 1B)

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

**Phase 1B research ledger only. Not public copy. Not legal advice.**
**Research date:** 2026-07-27
**Companion JSON:** `ARKANSAS_BALLOT_LAW_CLAIMS_REGISTER.json`
**Minimum required:** 75 | **This ledger:** 80
**Sources:** Cross-ref `ARKANSAS_LAW_SOURCE_MANIFEST` (`AR-SRC-*`)

## How to use
- Prefer constitutional percentages + SOS-cycle labels for absolute totals.
- `pending_litigation` / `contested` claims are not overview-safe without heavy qualification.
- NEVER mark contested 'only between elections' timing as `verified_current`.
- NEVER invent absolute signature totals without SOS-cycle label.
- Gate CLOSED — not publication-approved copy.

## Status legend

`draft` | `source_identified` | `verified_current` | `verified_historical` | `requires_qualification` | `pending_litigation` | `contested` | `superseded` | `rejected` | `requires_legal_review` | `requires_follow_up`

---

## Claims summary

| claimId | Topic | Status | Pending lit. | Overview-safe |
|---|---|---|---|---|
| AR-001 | Art. 5 §1 reserved powers | source_identified | false | true |
| AR-002 | Initiative statutory threshold 8% | source_identified | false | true |
| AR-003 | Initiative constitutional threshold 10% | source_identified | false | true |
| AR-004 | Referendum threshold 6% | source_identified | false | true |
| AR-005 | Signature computation base | source_identified | false | true |
| AR-006 | 15-county constitutional distribution | source_identified | false | true |
| AR-007 | Full text required | source_identified | false | true |
| AR-008 | Filing ~4 months before election | source_identified | false | true |
| AR-009 | Pre-filing publication 30 days | source_identified | false | true |
| AR-010 | Referendum 90-day filing | source_identified | false | true |
| AR-011 | Legislative referral limits | source_identified | false | true |
| AR-012 | Majority of votes on measure | source_identified | false | true |
| AR-013 | Conflicting measures | source_identified | false | false |
| AR-014 | Cure period constitutional | source_identified | false | true |
| AR-015 | Cure 75% statewide threshold | source_identified | false | true |
| AR-016 | Cure 75% county threshold (constitutional text) | source_identified | false | false |
| AR-017 | Unwarranted restrictions / compensation clause | source_identified | false | false |
| AR-018 | SOS first instance sufficiency | source_identified | false | true |
| AR-019 | 2025-2026 SOS amendment signature total | source_identified | false | true |
| AR-020 | 2025-2026 SOS initiated act total | source_identified | false | true |
| AR-021 | 2025-2026 SOS referendum total | source_identified | false | true |
| AR-022 | No unlabeled absolute totals | requires_qualification | false | true |
| AR-023 | Act 236 50-county attempt | source_identified | true | true |
| AR-024 | League v. Jester circuit holding | pending_litigation | true | false |
| AR-025 | Act 236 not settled final law | pending_litigation | true | true |
| AR-026 | SOS handbook still references fifty counties | requires_qualification | true | false |
| AR-027 | Half of designated percentage per county | source_identified | false | true |
| AR-028 | Current AG ballot-title process | source_identified | false | true |
| AR-029 | AG 10-business-day review window | source_identified | false | false |
| AR-030 | Act 376 of 2019 history | verified_historical | false | false |
| AR-031 | Act 376 not current AG process | requires_qualification | false | false |
| AR-032 | Post-AG SOS file-marked draft | source_identified | false | true |
| AR-033 | Eighth-grade reading level requirement (Act 602 context) | pending_litigation | true | false |
| AR-034 | Paid canvasser definition | source_identified | false | true |
| AR-035 | Paid canvasser statute chapter | requires_qualification | true | false |
| AR-036 | Cowles holding — training certification | source_identified | false | true |
| AR-037 | Cowles — volunteer signatures counted | source_identified | false | true |
| AR-038 | Cowles — facial validity threshold | source_identified | false | true |
| AR-039 | Facial insufficiency bars additional signatures | requires_qualification | true | false |
| AR-040 | Federal supremacy / cannot overturn CU | source_identified | false | true |
| AR-041 | Rejected — AR overturns CU | rejected | false | false |
| AR-042 | Pledge ≠ signature | verified_current | false | true |
| AR-043 | 2025 I&R Acts — handbook litigation note | pending_litigation | true | true |
| AR-044 | Federal LWV v. Jester canvasser/restriction suits | pending_litigation | true | false |
| AR-045 | Act 453 domicile requirement contested | pending_litigation | true | false |
| AR-046 | Contested timing — 'only between elections' | contested | false | false |
| AR-047 | Circulation timing requires qualification | requires_qualification | false | true |
| AR-048 | Initial cull before facial count | source_identified | false | false |
| AR-049 | Verification then possible cure | requires_qualification | true | true |
| AR-050 | Municipal/county cure 10 days | source_identified | false | false |
| AR-051 | Local I&R reserved | source_identified | false | false |
| AR-052 | Local signature percentage 15% | source_identified | false | false |
| AR-053 | BQC ethics reporting | source_identified | false | false |
| AR-054 | Ballot title impartial summary standard | source_identified | false | true |
| AR-055 | Ballot title need not be full synopsis | source_identified | false | true |
| AR-056 | Popular name standards | source_identified | false | true |
| AR-057 | Finn v. McCuen jurisdiction posture (historical) | requires_follow_up | false | false |
| AR-058 | Page / complexity line | requires_follow_up | false | false |
| AR-059 | Arkansas Hotels facial validity | source_identified | false | false |
| AR-060 | Zook verification stage | source_identified | false | false |
| AR-061 | Three sufficiency stages (Cowles taxonomy) | source_identified | false | true |
| AR-062 | 2026 publication deadline (SOS) | source_identified | false | true |
| AR-063 | 2026 filing deadline (SOS) | source_identified | false | true |
| AR-064 | 2026 SOS certification to counties | source_identified | false | false |
| AR-065 | Chapter 7-9 code home | source_identified | false | true |
| AR-066 | Emergency measures and referendum | source_identified | false | false |
| AR-067 | Burden of proof in challenges | source_identified | false | false |
| AR-068 | Preference cause for sufficiency challenges | source_identified | false | false |
| AR-069 | State Board canvass of results | source_identified | false | false |
| AR-070 | Paid petition blockers defined | source_identified | false | false |
| AR-071 | Not legal advice disclaimer required | source_identified | false | true |
| AR-072 | Gate CLOSED — no public settled process yet | source_identified | false | false |
| AR-073 | News is Tier 3 only | source_identified | false | false |
| AR-074 | Handbook vs constitution conflict risk | requires_qualification | true | true |
| AR-075 | Steele v. Thurston legislative referral titles | requires_follow_up | false | false |
| AR-076 | Knight v. Martin ballot title stage | source_identified | false | false |
| AR-077 | Dixon v. Hall 'want of initiation' argument rejected in Cowles | source_identified | false | false |
| AR-078 | Sponsor publication cost reimbursement | source_identified | false | false |
| AR-079 | Canvasser violation cull authority | requires_qualification | true | false |
| AR-080 | Half-percent example in handbook | source_identified | false | false |

---

## Claim detail (abbreviated)

### AR-001 — Art. 5 §1 reserved powers
- **Statement:** Arkansas Constitution article 5, section 1 reserves to the people the power to propose legislative measures, laws, and constitutional amendments, and to approve or reject acts or appropriation items at the polls, independent of the General Assembly.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=False; pendingLit=False; overview=True; drill=True; legalReview=False
- **Notes:** Core reserved-power text; paraphrase preferred.

### AR-002 — Initiative statutory threshold 8%
- **Statement:** Under article 5, section 1, eight percent of the legal voters may propose a law by initiative petition (statewide).
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Percent of legal voters; basis is last gubernatorial vote.

### AR-003 — Initiative constitutional threshold 10%
- **Statement:** Under article 5, section 1, ten percent of the legal voters may propose a constitutional amendment by initiative petition (statewide).
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True

### AR-004 — Referendum threshold 6%
- **Statement:** Under article 5, section 1, not less than six percent of the legal voters may order a statewide referendum by petition against a general Act, appropriation item, or measure passed by the General Assembly.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True

### AR-005 — Signature computation base
- **Statement:** The total number of votes cast for Governor in the last preceding general election is the constitutional basis for computing statewide initiative and referendum signature numbers.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Absolute totals change each cycle; always label SOS cycle.

### AR-006 — 15-county constitutional distribution
- **Statement:** Article 5, section 1 requires filing, from at least fifteen counties, petitions bearing signatures of not less than one-half of the designated percentage of the electors of such county.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Constitutional floor; Act 236 attempted statutory 50-county rule.

### AR-007 — Full text required
- **Statement:** Every statewide initiative petition must include the full text of the measure proposed.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=False; pendingLit=False; overview=True; drill=True; legalReview=False

### AR-008 — Filing ~4 months before election
- **Statement:** Historically and as stated in article 5, section 1, statewide initiative petitions shall be filed with the Secretary of State not less than four months before the election at which they are to be voted upon.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Cycle-specific calendar dates appear in SOS handbook; do not invent dates.

### AR-009 — Pre-filing publication 30 days
- **Statement:** At least thirty days before the constitutional filing deadline, the proposed statewide measure shall have been published once, at petitioners' expense, in a paper of general circulation.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True

### AR-010 — Referendum 90-day filing
- **Statement:** A statewide referendum petition shall be filed with the Secretary of State not later than ninety days after final adjournment of the session at which the Act was passed (with constitutional exception for longer temporary recess/adjournment).
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True

### AR-011 — Legislative referral limits
- **Statement:** Article 5, section 1 states that no measure shall be submitted to the people by the General Assembly except a proposed constitutional amendment or amendments as provided for in the Constitution.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Legislative referrals of constitutional amendments are a separate track (e.g., art. 19 §22 context).

### AR-012 — Majority of votes on measure
- **Statement:** A measure submitted under article 5, section 1 takes effect when approved by a majority of the votes cast upon such measure, and need not receive a majority of all electors voting at the election.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=False; pendingLit=False; overview=True; drill=True; legalReview=False

### AR-013 — Conflicting measures
- **Statement:** If conflicting initiated or referred measures are both approved, the one receiving the highest number of affirmative votes becomes law.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS 2025-2026 I&R Handbook FAQ; case=None
- **Flags:** qual=False; pendingLit=False; overview=False; drill=True; legalReview=False

### AR-014 — Cure period constitutional
- **Statement:** If the Secretary of State decides a statewide petition insufficient, sponsors shall be permitted at least thirty days for correction or amendment, subject to the constitution's 75% validity thresholds.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** County prong of cure text still references fifteen counties in constitutional language; interaction with Act 236 litigation must be qualified.

### AR-015 — Cure 75% statewide threshold
- **Statement:** For a statewide petition, correction/amendment is permitted only if the petition contains valid signatures equal to at least seventy-five percent of the required statewide signatures of legal voters (among other conditions).
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True

### AR-016 — Cure 75% county threshold (constitutional text)
- **Statement:** Constitutional cure text also requires valid signatures equal to at least seventy-five percent of the required number from each of at least fifteen counties.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True
- **Notes:** Do not silently replace 15 with 50; Act 236 interaction is pending_litigation.

### AR-017 — Unwarranted restrictions / compensation clause
- **Statement:** Article 5, section 1 includes an 'Unwarranted Restrictions Prohibited' clause stating no law shall be passed to prohibit giving or receiving compensation for circulating petitions, nor to prohibit circulation, nor in any manner interfering with the freedom of the people in procuring petitions (as set out in the constitutional text).
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True
- **Notes:** Scope of this clause vs later canvasser statutes is heavily litigated; never overclaim.

### AR-018 — SOS first instance sufficiency
- **Statement:** Sufficiency of statewide petitions is decided in the first instance by the Secretary of State, subject to review by the Arkansas Supreme Court with original and exclusive jurisdiction over such causes.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=Cowles v. Thurston, CV-24-455 (Ark. 2024)
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True

### AR-019 — 2025-2026 SOS amendment signature total
- **Statement:** Per the Arkansas Secretary of State's 2025-2026 Initiatives and Referenda Handbook (revised December 2025), a statewide initiated constitutional amendment petition must contain at least 90,704 signatures at filing for the 2026 general-election cycle.
- **Type:** administrative fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1 (percentage); stat=None; admin=SOS 2025-2026 I&R Handbook Fact Sheet; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** ALWAYS label as SOS 2025-2026 cycle figure; never present as permanent absolute.

### AR-020 — 2025-2026 SOS initiated act total
- **Statement:** Per the SOS 2025-2026 I&R Handbook Fact Sheet, a statewide initiated act petition must contain at least 72,563 signatures at filing for the 2026 cycle.
- **Type:** administrative fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS 2025-2026 I&R Handbook; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Cycle-labeled total only.

### AR-021 — 2025-2026 SOS referendum total
- **Statement:** Per the SOS 2025-2026 I&R Handbook Fact Sheet, a statewide referendum petition must contain at least 54,422 signatures at filing for the 2026 cycle.
- **Type:** administrative fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS 2025-2026 I&R Handbook; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Cycle-labeled total only.

### AR-022 — No unlabeled absolute totals
- **Statement:** Product and research claims must not invent or publish absolute statewide signature totals without an SOS-cycle label (or equivalent official computation date).
- **Type:** meta / process rule | **Status:** `requires_qualification` | **Confidence:** high
- **Authorities:** const=None; stat=None; admin=None; case=None
- **Flags:** qual=False; pendingLit=False; overview=True; drill=True; legalReview=False
- **Notes:** Project research rule for Phase 1B.

### AR-023 — Act 236 50-county attempt
- **Statement:** Act 236 of 2023 (HB1419), the Ensuring Access for All Arkansans and Voter Protection Act of 2023, amended Ark. Code Ann. § 7-9-126 to require petitions from at least fifty counties (with half-designated-percentage per county) for certification, and restricted cure if those requirements were unmet after the filing deadline.
- **Type:** statutory fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=Act 236 of 2023; Ark. Code Ann. § 7-9-126(e)–(f); admin=None; case=None
- **Flags:** qual=True; pendingLit=True; overview=True; drill=True; legalReview=True
- **Notes:** Enforcement enjoined by Pulaski Circuit Feb 2026; appeal risk — pending_litigation.

### AR-024 — League v. Jester circuit holding
- **Statement:** On February 12, 2026, the Pulaski County Circuit Court (60CV-23-1816) granted the League of Women Voters of Arkansas judgment on the pleadings, held Act 236 of 2023 unconstitutional as conflicting with article 5, section 1's fifteen-county requirement, and enjoined enforcement of Act 236.
- **Type:** holding | **Status:** `pending_litigation` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=League of Women Voters of Ark. v. Jester, 60CV-23-1816 (Pulaski Cir. Ct. Feb. 12, 2026)
- **Flags:** qual=True; pendingLit=True; overview=False; drill=True; legalReview=True
- **Notes:** Circuit court only — not final Arkansas Supreme Court or SCOTUS. AG/SOS indicated appeal intent (Tier 3 news).

### AR-025 — Act 236 not settled final law
- **Statement:** Because Act 236's invalidation is a circuit ruling subject to appeal risk, public materials must not treat the 50-county statute as permanently void or the 15-county rule as finally adjudicated beyond the circuit order without noting appellate posture.
- **Type:** meta-limit / litigation posture | **Status:** `pending_litigation` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=League v. Jester (circuit)
- **Flags:** qual=True; pendingLit=True; overview=True; drill=True; legalReview=True
- **Notes:** Use pending_litigation / requires_qualification.

### AR-026 — SOS handbook still references fifty counties
- **Statement:** The December 2025 SOS I&R Handbook Fact Sheet still states fifty-county distribution requirements and 2026 cycle signature totals, while also noting ongoing litigation including Act 236 of 2023.
- **Type:** administrative fact | **Status:** `requires_qualification` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS 2025-2026 I&R Handbook pp. 2, 9–10; case=None
- **Flags:** qual=True; pendingLit=True; overview=False; drill=True; legalReview=True
- **Notes:** Readers must reconcile handbook text with League injunction; do not pick one without qualification.

### AR-027 — Half of designated percentage per county
- **Statement:** Under longstanding SOS interpretation of the constitutional county-distribution rule, each qualifying county's petition parts must contain signatures of not less than one-half of the designated percentage for that measure type (5%/4%/3% of that county's gubernatorial vote for amendment/act/referendum).
- **Type:** administrative / interpretive | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS 2025-2026 I&R Handbook; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Interpretation historically applied; county count (15 vs 50) contested.

### AR-028 — Current AG ballot-title process
- **Statement:** Under the current process described in the SOS 2025-2026 handbook, before circulating a statewide initiative or referendum petition, the sponsor must submit the full text plus proposed popular name and ballot title to the Arkansas Attorney General for approval/opinion; if rejected, the sponsor may amend and resubmit.
- **Type:** administrative / statutory procedure | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=Ark. Code Ann. § 7-9-107 (as currently applied); admin=SOS 2025-2026 I&R Handbook Procedures §2; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Confirm code text against latest session laws before publication.

### AR-029 — AG 10-business-day review window
- **Statement:** Attorney General public guidance describes a statutory review window of ten business days to certify, substitute and certify, or reject a popular name and ballot title submission.
- **Type:** administrative fact | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=Arkansas AG — Ballot Title Review Process (The Brief); case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True
- **Notes:** Verify against current code before overview use.

### AR-030 — Act 376 of 2019 history
- **Statement:** Act 376 of 2019 altered the pre-circulation ballot-title process, including shifting away from the historic Attorney General certification model toward SOS filing/circulation and later Board of Election Commissioners review elements (historical).
- **Type:** statutory / historical fact | **Status:** `verified_historical` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=Act 376 of 2019; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True
- **Notes:** Historical; later legislation and case law restored/reconfigured AG role. Do not describe Act 376 as current process.

### AR-031 — Act 376 not current AG process
- **Statement:** Act 376's temporary displacement of AG pre-circulation review is historical; current SOS handbook describes AG review before circulation. Claims about 'current process' must not equate to Act 376 alone.
- **Type:** interpretive / historical | **Status:** `requires_qualification` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True
- **Notes:** Sequence: AG historically → Act 376 changes → subsequent restoration/reforms; cite current handbook + code.

### AR-032 — Post-AG SOS file-marked draft
- **Statement:** After Attorney General approval of popular name and ballot title, the sponsor must file a copy of the petition as it will be circulated with the Secretary of State and receive a file-marked copy before beginning circulation.
- **Type:** administrative procedure | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS 2025-2026 I&R Handbook Procedures §3; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True

### AR-033 — Eighth-grade reading level requirement (Act 602 context)
- **Statement:** The SOS 2025-2026 handbook states the proposed ballot title must not be above an eighth-grade reading level as determined by the Flesch-Kincaid Grade Level formula as it existed on January 1, 2025.
- **Type:** statutory / administrative | **Status:** `pending_litigation` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS handbook Procedures §2; case=None
- **Flags:** qual=True; pendingLit=True; overview=False; drill=True; legalReview=True
- **Notes:** Reading-level statute among 2025 measures in federal litigation; do not present as uncontested settled procedure.

### AR-034 — Paid canvasser definition
- **Statement:** A paid canvasser is a person paid money or anything of value for soliciting or obtaining signatures on a petition (SOS handbook definition).
- **Type:** administrative / statutory definition | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=Ark. Code Ann. § 7-9-601 et seq.; admin=SOS 2025-2026 I&R Handbook Definitions; case=None
- **Flags:** qual=False; pendingLit=False; overview=True; drill=True; legalReview=False

### AR-035 — Paid canvasser statute chapter
- **Statement:** Arkansas Code Annotated § 7-9-601 and related provisions set statutory requirements for paid canvassers, including sponsor duties regarding lists, training, and certifications (details cycle- and litigation-sensitive).
- **Type:** statutory fact | **Status:** `requires_qualification` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=Ark. Code Ann. § 7-9-601; admin=None; case=None
- **Flags:** qual=True; pendingLit=True; overview=False; drill=True; legalReview=True
- **Notes:** Portions subject to federal challenges; verify before public process claims.

### AR-036 — Cowles holding — training certification
- **Statement:** In Cowles v. Thurston, CV-24-455 (Ark. Aug. 22, 2024), the Arkansas Supreme Court held that failure to submit the required paid-canvasser training certification with the petition justified refusing to count paid-canvasser signatures.
- **Type:** holding | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=Cowles v. Thurston, 695 S.W.3d 60 (Ark. 2024); CV-24-455
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True

### AR-037 — Cowles — volunteer signatures counted
- **Statement:** Cowles ordered the Secretary to count signatures collected by volunteer canvassers but not those collected by paid canvassers given the missing training certification, and denied further relief because the facial count still failed the threshold.
- **Type:** holding | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=Cowles v. Thurston, CV-24-455 (Ark. 2024)
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True

### AR-038 — Cowles — facial validity threshold
- **Statement:** Cowles illustrates that if the initial facial signature count (after applying canvasser-compliance rules) fails the required statewide total, the petition does not proceed to full verification/cure pathways.
- **Type:** holding / practical effect | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=Cowles v. Thurston
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Pair with constitutional cure rules; do not overgeneralize.

### AR-039 — Facial insufficiency bars additional signatures
- **Statement:** Per SOS handbook FAQ, if a petition lacks the requisite facial signature totals (including county distribution as then applied) at filing, the sponsor is not permitted to submit more signatures; additional signatures are only for post-verification insufficiency meeting 75% thresholds.
- **Type:** administrative procedure | **Status:** `requires_qualification` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS 2025-2026 Handbook FAQ #12; case=None
- **Flags:** qual=True; pendingLit=True; overview=False; drill=True; legalReview=True
- **Notes:** County-count premise interacts with Act 236 litigation.

### AR-040 — Federal supremacy / cannot overturn CU
- **Statement:** An Arkansas statute or Arkansas constitutional amendment alone cannot overturn, nullify, or erase Citizens United v. FEC, 558 U.S. 310 (2010); federal supremacy and the U.S. Constitution bind state actors.
- **Type:** meta-limit | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=U.S. Const. art. VI; Ark. options education; stat=None; admin=None; case=Citizens United v. FEC, 558 U.S. 310 (2010)
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** HARD_BOUNDARY affirmation. Opposite claims rejected.

### AR-041 — Rejected — AR overturns CU
- **Statement:** REJECTED: Claim that an Arkansas initiated act or state constitutional amendment by itself overturns Citizens United.
- **Type:** rejected misconception | **Status:** `rejected` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=False; pendingLit=False; overview=False; drill=False; legalReview=True
- **Notes:** Hard-boundary rejection. May teach the negation as AR-040.

### AR-042 — Pledge ≠ signature
- **Statement:** A pledge, expression of support, petition interest form, or online commitment is not a legally valid petition signature under Arkansas initiative/referendum law; only signatures meeting constitutional and statutory petition formalities count toward qualification.
- **Type:** procedural / educational fact | **Status:** `verified_current` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Critical for public education; do not conflate advocacy pledges with petition signatures.

### AR-043 — 2025 I&R Acts — handbook litigation note
- **Statement:** The SOS 2025-2026 handbook (Dec 2025 revision) notes additional 2025 General Assembly changes (including Acts 218, 240, 241, 274, 453, 602, and others) and states that litigation was ongoing concerning Acts 218, 240, 241, 274, and 453 of 2025, Act 236 of 2023, and related code provisions including § 7-9-601.
- **Type:** administrative / litigation posture | **Status:** `pending_litigation` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS handbook NOTE 1–NOTE 2 (Procedures); case=None
- **Flags:** qual=True; pendingLit=True; overview=True; drill=True; legalReview=True

### AR-044 — Federal LWV v. Jester canvasser/restriction suits
- **Statement:** Federal litigation in the Western District of Arkansas captioned involving League of Women Voters of Arkansas v. Jester has preliminarily enjoined and/or invalidated enforcement of multiple 2025 petition-restriction statutes; remaining issues (including certain domicile/pay rules) have been reported as proceeding toward trial, with appellate activity in the Eighth Circuit — posture remains pending and non-final.
- **Type:** litigation posture | **Status:** `pending_litigation` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=League of Women Voters of Ark. v. Jester, No. 5:25-cv-05087 (W.D. Ark.)
- **Flags:** qual=True; pendingLit=True; overview=False; drill=True; legalReview=True
- **Notes:** Separate from Pulaski Circuit Act 236 case. Not SCOTUS. Use Tier 1 docket/orders for verification.

### AR-045 — Act 453 domicile requirement contested
- **Statement:** Act 453 of 2025 (paid canvasser residency/domicile requirements) is among the 2025 measures identified in SOS litigation notes and federal case coverage as contested; do not mark as verified_current operating rule without checking injunction/trial status as of the research date.
- **Type:** statutory / pending | **Status:** `pending_litigation` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=Act 453 of 2025; admin=None; case=None
- **Flags:** qual=True; pendingLit=True; overview=False; drill=True; legalReview=True

### AR-046 — Contested timing — 'only between elections'
- **Statement:** Any claim that Arkansas initiative petition circulation is permitted 'only between elections' (or similarly absolute off-year-only timing) is contested or oversimplified relative to constitutional filing deadlines and statutory process; it must not be marked verified_current.
- **Type:** contested timing claim | **Status:** `contested` | **Confidence:** low
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=False; legalReview=True
- **Notes:** NEVER mark verified_current. Prefer describing constitutional filing/publication deadlines and current SOS calendar.

### AR-047 — Circulation timing requires qualification
- **Statement:** Safe public language describes: AG approval → SOS file-marked draft → circulation → publication ≥30 days before filing → filing not less than four months before the election (plus cycle-specific SOS dates), without asserting a contested 'only between elections' absolute.
- **Type:** procedural framing | **Status:** `requires_qualification` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS handbook Procedures; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Pairs with AR-046.

### AR-048 — Initial cull before facial count
- **Statement:** Before the initial signature count, the Secretary reviews petition parts and may reject parts/signatures for statutory defects listed in Ark. Code Ann. § 7-9-126; rejected signatures are not counted for facial totals or county distribution.
- **Type:** statutory / administrative procedure | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=Ark. Code Ann. § 7-9-126; admin=SOS handbook Procedures ¶¶17–19; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-049 — Verification then possible cure
- **Statement:** If a petition is facially sufficient, the Secretary verifies signatures; if verified valid signatures fall short of the full requirement but meet the constitutional/statutory 75% thresholds (statewide and county prongs as then applicable), a thirty-day amendment/cure period applies for statewide petitions.
- **Type:** constitutional / statutory procedure | **Status:** `requires_qualification` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=True; overview=True; drill=True; legalReview=True
- **Notes:** County prong and Act 236 interaction require qualification.

### AR-050 — Municipal/county cure 10 days
- **Statement:** In the event of insufficiency of a municipal or county petition, the sponsor has ten days for correction or amendment under article 5, section 1.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-051 — Local I&R reserved
- **Statement:** Article 5, section 1 further reserves initiative and referendum powers to legal voters of each municipality and county as to local legislation, subject to constitution and general law.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-052 — Local signature percentage 15%
- **Statement:** For municipal or county measures, fifteen percent of the legal voters may order the referendum or invoke the initiative upon any local measure (computed on mayor vote or circuit clerk vote as specified).
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-053 — BQC ethics reporting
- **Statement:** Ballot question committees have Ethics Commission organization and monthly financial reporting duties as described in SOS handbook process materials.
- **Type:** regulatory / administrative | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS handbook; Arkansas Ethics Commission; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True
- **Notes:** Point to Ethics forms; not legal advice.

### AR-054 — Ballot title impartial summary standard
- **Statement:** Arkansas Supreme Court doctrine requires a ballot title to be an impartial summary giving voters a fair understanding of the issues and the scope and significance of proposed changes, free of misleading tendency by amplification, omission, or fallacy, and not tinged with partisan coloring.
- **Type:** doctrinal / holding lineage | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=May v. Daniels, 359 Ark. 100 (2004); Parker v. Priest; Rose v. Martin line
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Classic standard; confirm pinpoint cites before publication.

### AR-055 — Ballot title need not be full synopsis
- **Statement:** A ballot title need not contain a synopsis of the proposed amendment or cover every detail, but cannot omit material information that would give voters serious ground for reflection.
- **Type:** doctrinal | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=May v. Daniels; Cox v. Daniels; Rose v. Martin
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True

### AR-056 — Popular name standards
- **Statement:** A popular name identifies the proposal for discussion; it is not held to the same stringent standards as a ballot title but must be intelligible, honest, and impartial and must not use misleading catchphrases or partisan coloring.
- **Type:** doctrinal | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=May v. Daniels, 359 Ark. 100 (2004)
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True

### AR-057 — Finn v. McCuen jurisdiction posture (historical)
- **Statement:** Finn v. McCuen, 303 Ark. 418, 798 S.W.2d 34 (1990), addressed the scope of Amendment 7 original jurisdiction regarding review of ballot title/popular name relative to full petition certification; later overruled in part by Stilley v. Priest on other grounds — mark carefully.
- **Type:** holding / historical | **Status:** `requires_follow_up` | **Confidence:** low
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=Finn v. McCuen, 303 Ark. 418 (1990)
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True
- **Notes:** requires_follow_up for precise later treatment before overview use.

### AR-058 — Page / complexity line
- **Statement:** Arkansas case law in the Page v. McCuen / Christian Civic Action Committee v. McCuen line addresses when complexity or scope of a proposal can make a sufficient ballot title impossible or render a title misleading — research status requires careful holding statements.
- **Type:** doctrinal | **Status:** `requires_follow_up` | **Confidence:** low
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=Page v. McCuen; Christian Civic Action Comm. v. McCuen, 318 Ark. 241 (1994)
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True
- **Notes:** Identify exact holdings before product use.

### AR-059 — Arkansas Hotels facial validity
- **Statement:** Arkansas Hotels & Entertainment, Inc. v. Martin, 2012 Ark. 335, is part of the facial-validity-at-submission line distinguishing early SOS sufficiency determinations reviewable by the Supreme Court.
- **Type:** holding / procedural | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=Ark. Hotels & Entm't, Inc. v. Martin, 2012 Ark. 335
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True
- **Notes:** Cited in Cowles jurisdiction discussion.

### AR-060 — Zook verification stage
- **Statement:** Zook v. Martin, 2018 Ark. 306, 558 S.W.3d 385, is cited in Cowles as illustrating sufficiency issues arising during the signature-verification stage (distinct from ballot-title and facial-count stages).
- **Type:** procedural / case authority | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=Zook v. Martin, 2018 Ark. 306
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-061 — Three sufficiency stages (Cowles taxonomy)
- **Statement:** Cowles describes three sufficiency determination types: (1) ballot name/title; (2) facial validity upon submission; (3) sufficiency during signature verification.
- **Type:** procedural taxonomy | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=Cowles v. Thurston, CV-24-455 (Ark. 2024)
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True

### AR-062 — 2026 publication deadline (SOS)
- **Statement:** Per SOS 2025-2026 Fact Sheet: Wednesday, June 3, 2026 is the deadline for publication of a statewide initiative measure in a newspaper of general (statewide) circulation for the November 2026 general election.
- **Type:** administrative deadline | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS 2025-2026 Handbook Fact Sheet; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Cycle-specific; re-verify if handbook revises.

### AR-063 — 2026 filing deadline (SOS)
- **Statement:** Per SOS 2025-2026 Fact Sheet: Friday, July 3, 2026 is the deadline to file statewide initiative measures with the Secretary of State for the November 2026 general election.
- **Type:** administrative deadline | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS Fact Sheet; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Cycle-specific.

### AR-064 — 2026 SOS certification to counties
- **Statement:** Per SOS 2025-2026 Fact Sheet: Thursday, August 20, 2026 is the deadline for the Secretary of State to certify ballot measures to the counties for the November 2026 general election.
- **Type:** administrative deadline | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS Fact Sheet; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-065 — Chapter 7-9 code home
- **Statement:** Arkansas Code Annotated chapter 7-9 contains principal statutory provisions governing initiative and referendum petitions, including ballot titles, filing, signature counting, and canvasser rules.
- **Type:** statutory map | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=Ark. Code Ann. §§ 7-9-101 et seq.; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=True; drill=True; legalReview=True
- **Notes:** Always check session-law overlays and litigation.

### AR-066 — Emergency measures and referendum
- **Statement:** Constitutional text addresses emergency clauses and the effect of referendum petitions on emergency measures (measure remains law until voted upon; repealed if rejected).
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-067 — Burden of proof in challenges
- **Statement:** Article 5, section 1 provides that in legal proceedings attacking a petition's validity, the burden of proof is upon the person(s) attacking the petition.
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-068 — Preference cause for sufficiency challenges
- **Statement:** If petition sufficiency is challenged, such cause shall be a preference cause and tried at once; failure of courts to decide before the election shall not prevent the question from being placed on the ballot nor militate against validity if approved by the people (constitutional text).
- **Type:** constitutional procedure | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-069 — State Board canvass of results
- **Statement:** The result of the vote upon any state measure shall be canvassed and declared by the State Board of Election Commissioners (or legal substitute).
- **Type:** constitutional fact | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=False; pendingLit=False; overview=False; drill=True; legalReview=False

### AR-070 — Paid petition blockers defined
- **Statement:** SOS handbook defines paid petition blockers and petition-blocking sponsors with separate responsibilities — a distinct regulatory category from paid canvassers.
- **Type:** administrative definition | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS 2025-2026 Handbook; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-071 — Not legal advice disclaimer required
- **Statement:** Educational descriptions of Arkansas I&R process are not legal advice to petition sponsors; compliance decisions require counsel and official SOS/AG instructions.
- **Type:** meta / trust | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=None; stat=None; admin=None; case=None
- **Flags:** qual=False; pendingLit=False; overview=True; drill=True; legalReview=False

### AR-072 — Gate CLOSED — no public settled process yet
- **Statement:** Phase 1B ledgers seed claims under a CLOSED documentation gate; no claim herein is approved_for_publication as website copy.
- **Type:** meta / gate | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=None; stat=None; admin=None; case=None
- **Flags:** qual=False; pendingLit=False; overview=False; drill=False; legalReview=False

### AR-073 — News is Tier 3 only
- **Statement:** News reports (e.g., Arkansas Advocate, Democrat-Gazette) may flag litigation posture but are Tier 3 and cannot alone support overview holdings; prefer opinions, acts, SOS handbook, and code.
- **Type:** meta / source hierarchy | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=None; stat=None; admin=None; case=None
- **Flags:** qual=False; pendingLit=False; overview=False; drill=True; legalReview=False

### AR-074 — Handbook vs constitution conflict risk
- **Statement:** Where SOS handbook administrative text (e.g., fifty-county references) conflicts with constitutional fifteen-county text and/or a circuit injunction, public claims require explicit qualification and litigation status — not silent choice of one source.
- **Type:** meta / conflict rule | **Status:** `requires_qualification` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=None
- **Flags:** qual=True; pendingLit=True; overview=True; drill=True; legalReview=True

### AR-075 — Steele v. Thurston legislative referral titles
- **Statement:** Steele v. Thurston (Ark. 2020) addressed ballot-title review standards for legislatively referred constitutional amendments and the relationship of Act 376 to article 19, section 22 — distinct from citizen-initiative Amendment 7 title review.
- **Type:** holding / historical | **Status:** `requires_follow_up` | **Confidence:** low
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=Steele v. Thurston (Ark. 2020)
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True
- **Notes:** requires_follow_up for precise holding text.

### AR-076 — Knight v. Martin ballot title stage
- **Statement:** Knight v. Martin, 2018 Ark. 280, 556 S.W.3d 501, is cited in Cowles as an example of ballot name/title sufficiency determinations.
- **Type:** case pointer | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=Knight v. Martin, 2018 Ark. 280
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-077 — Dixon v. Hall 'want of initiation' argument rejected in Cowles
- **Statement:** In Cowles, the Secretary argued rejection was for 'want of initiation' under Dixon v. Hall rather than a sufficiency determination; the Court unanimously denied the motion to dismiss and treated the matter as a facial-validity sufficiency review.
- **Type:** procedural holding | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=None; case=Cowles v. Thurston; Dixon v. Hall, 210 Ark. 891 (1946)
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-078 — Sponsor publication cost reimbursement
- **Statement:** After a measure qualifies, sponsors must reimburse the Secretary of State for costs of publishing the measure as a ballot issue within thirty calendar days of notification of final publication costs (SOS handbook).
- **Type:** administrative procedure | **Status:** `source_identified` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=Ark. Code Ann. § 7-9-113; admin=SOS handbook Procedures ¶23; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True

### AR-079 — Canvasser violation cull authority
- **Statement:** SOS handbook states the Secretary shall not count signatures submitted by a canvasser if the Secretary finds by a preponderance of the evidence that the canvasser violated specified canvassing/fraud laws during the current election cycle.
- **Type:** administrative / statutory | **Status:** `requires_qualification` | **Confidence:** medium
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS handbook Procedures; case=None
- **Flags:** qual=True; pendingLit=True; overview=False; drill=True; legalReview=True
- **Notes:** Interacts with enjoined 2025 statutes — qualify.

### AR-080 — Half-percent example in handbook
- **Statement:** SOS handbook illustrates county math: if 1,000 people voted for governor in a county, a constitutional-amendment petition historically needs 50 signatures from that county to meet the half-of-10% county prong.
- **Type:** administrative illustration | **Status:** `source_identified` | **Confidence:** high
- **Authorities:** const=Ark. Const. art. 5, § 1; stat=None; admin=SOS handbook Signatures discussion; case=None
- **Flags:** qual=True; pendingLit=False; overview=False; drill=True; legalReview=True
- **Notes:** Illustration only; actual county tables are cycle-specific (handbook pp. 78–81).

