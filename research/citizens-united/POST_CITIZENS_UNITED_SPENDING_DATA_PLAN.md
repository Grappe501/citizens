# Post–Citizens United Spending — Data Plan (Phase 1A)

**Gate:** CLOSED
**Updated:** 2026-07-27
**Companion findings:** `POST_CITIZENS_UNITED_SPENDING_FINDINGS.md`
**Related sources:** CU-SRC-022, CU-SRC-023, CU-SRC-024, CU-SRC-021

## Purpose

Define metrics, sources, and language rules for discussing campaign spending **after** Citizens United (2010), without unsupported causation claims and without shipping unverified cycle totals.

## Causation language (mandatory)

| Prefer | Avoid |
|--------|-------|
| followed | caused (unsupported) |
| coincided with | because of CU alone |
| enabled in part by CU and SpeechNow / FEC AOs | CU created dark money |
| associated with the post-2010 legal environment | CU abolished all limits |

Multiple legal and political factors changed after 2010 (CU, SpeechNow, FEC AOs, party/outside strategies, presidential vs midterm cycle effects). Causal attribution requires qualification.

## Metric definitions

| Metric ID | Metric | Definition | Typical source |
|-----------|--------|------------|----------------|
| M-IE | Independent expenditures (federal) | Expenditures expressly advocating election/defeat of a clearly identified candidate, not coordinated | FEC Form 5 / IE data |
| M-EC | Electioneering communications | Broadcast ads meeting BCRA EC definition (as applicable) | FEC EC filings |
| M-SPAC | Super PAC (IE-only committee) spending | Independent expenditures (and related activity) by IE-only PACs | FEC committee + IE data; OpenSecrets classifications |
| M-OUT | Outside spending (broad) | Aggregator category combining IEs, ECs, and related non-candidate spend | OpenSecrets Outside Spending (methodology required) |
| M-DISC | Disclosure coverage | Share/type of spending with itemized donor disclosure vs limited-disclosure channels | CRS / academic / OpenSecrets with caveats |

**Always record:** cycle (e.g., 2010, 2012, …, 2024), nominal vs inflation-adjusted, retrieval date, query filters, and whether totals are preliminary.

## Source tiers for spending

| Tier | Source | Use |
|------|--------|-----|
| 1 | FEC data catalog / bulk / official summaries | Preferred official aggregates |
| 2 | CRS reports summarizing spending/disclosure | Context and definitions |
| 2/3 | OpenSecrets | Trends and accessible tables; methodology mandatory |
| 3 | News summaries | Orientation only; not for ledger numbers |

## Retrieval protocol

1. Snapshot FEC and OpenSecrets methodology pages into `archives/` with access date.
2. Pull cycle totals for M-IE and M-OUT for 2008 (pre baseline), 2010, 2012, 2014, 2016, 2018, 2020, 2022; **2024 = requires_follow_up** until verified.
3. Prefer inflation-adjusted series when comparing across cycles; if only nominal available, label clearly.
4. Separate presidential vs midterm cycles when interpreting levels.
5. Document whether figures include presidential, Senate, House, or all federal.
6. Never publish a number without the findings-ledger fields (Metric, Year/cycle, Nominal/inflation-adjusted, Source, Methodology, Scope, Limitations, Date retrieved).

## Baseline & comparison design

- **Pre-CU baseline:** 2008 cycle outside spending / IE totals (and earlier if available).
- **Transition:** 2010 cycle (partial-year post-decision effects; SpeechNow March 2010; AOs mid-2010).
- **Post environment:** 2012+ cycles where Super PAC structure is established.
- Compare **like with like** (same metric ID). Do not mix OpenSecrets “outside spending” with raw FEC IE without noting the difference.

## Inflation adjustment

- State CPI series used (e.g., CPI-U) and base year.
- If no adjustment performed, mark `Nominal` and prohibit cross-decade “growth” claims without caveat.

## Quality gates before product use

| Gate | Requirement |
|------|-------------|
| G1 | Source URL + retrieval date recorded |
| G2 | Metric ID matches definition table |
| G3 | Scope (offices, committee types) stated |
| G4 | Limitations paragraph present |
| G5 | Causation language compliant |
| G6 | Legal review for any overview-facing number |
| G7 | 2024 (or latest incomplete cycle) labeled preliminary or withheld |

## Open questions (requires_follow_up)

1. Exact 2024 M-OUT and M-SPAC totals (complete vs preliminary).
2. Preferred inflation series and base year for this project.
3. Whether product will show FEC-only or FEC+OpenSecrets dual display.
4. Treatment of 501(c) spending estimates (high uncertainty).

## Deliverables dependency

- Findings ledger stores candidate numbers and caveats.
- Claims register CU-042–CU-046 govern claim status.
- No app code until Gate opens.
