# Citizens United research tree

**Path:** `H:\citizens\research\citizens-united\`
**Gate:** CLOSED (Phase 1A research ledgers only — no app code)

## What belongs here

Primary research workspace for *Citizens United v. FEC* and closely related doctrine (SpeechNow, IE-only committees, disclosure, post-2010 spending). Ledgers, archived PDFs, source notes, and verified extracts live in subfolders below.

## Canonical ledgers (start here)

| File | Role |
|------|------|
| `CITIZENS_UNITED_SOURCE_MANIFEST.md` + `.json` | Master source inventory (tiers, status) |
| `../citation-ledger/CITIZENS_UNITED_LEGAL_CLAIMS_REGISTER.md` + `.json` | Discrete claims + safety flags |
| `CITIZENS_UNITED_QUOTE_LEDGER.md` | Short quotes + paraphrase alternatives |
| `POST_CITIZENS_UNITED_SPENDING_DATA_PLAN.md` | Metrics & language rules |
| `POST_CITIZENS_UNITED_SPENDING_FINDINGS.md` | Numbered findings with methodology |

## Subdirectories

| Dir | Contents |
|-----|----------|
| `primary/` | Official primary materials (opinions, statutes, AOs) |
| `secondary/` | CRS, LII mirrors, official summaries used as aids |
| `case-law/` | SCOTUS/circuit PDFs and cite packages |
| `statutes/` | BCRA/FECA/U.S. Code extracts |
| `fec/` | FEC pages, AOs, forms, guidance |
| `data/` | Dated spending extracts & query notes |
| `commentary/` | Scholarship/advocacy (non-canonical) |
| `source-notes/` | Verification worksheets |
| `archives/` | Immutable snapshots (PDF/HTML) with checksums |

## Source-quality requirements

- **Tier 1** required for holdings and statutory facts.
- Tier 2/3 only with caveats; never sole support for overview holdings.
- Mark `verified` only after local review of official text.
- Spending data defaults to `requires_follow_up` until dated extracts exist.

## File-naming

- Sources: `YYYY-MM-DD__{court-or-agency}__{short-slug}__{id}.{ext}`
- Notes: `{sourceId}__notes.md`
- Data: `{metricId}__{cycle}__{YYYY-MM-DD}.csv` (+ `.meta.md`)

## Copyright / quotation

Prefer paraphrase. Short quotes only (see quote ledger). No long opinion dumps in product or notes meant for shipping copy.

## Verification expectations

1. Retrieve → archive → note checksum/access date.
2. Update manifest status.
3. Align claims register.
4. Legal review before overview-safe promotion.

## Canonical vs research aid

- **Canonical for holdings:** SCOTUS/circuit opinions, statutes, FEC AOs/guidance.
- **Research aids:** LII, Oyez, news, OpenSecrets narratives.
- **This README:** Process canon for the research tree, not law.
