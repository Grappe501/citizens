```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# FAQ and Glossary Plan

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This plan inventories FAQ and glossary needs. It does not provide verified legal answers as finished research and does not authorize implementation.

## Purpose

Specify the FAQ question set and glossary term set the site must eventually answer or define—so common misconceptions (especially about Arkansas power relative to *Citizens United*) are handled consistently across landing, `/citizens-united/frequently-asked-questions`, and drilldown “what this does not mean” modules.

## Scope

- Priority FAQ question list with intended answer **angles** (not final sourced answers).
- Glossary term inventory with definition-status rules.
- Placement rules (landing subset vs full FAQ route).
- Cross-links to claims register and legal-limits page.
- Update rules when research statuses change.

## Out of scope

- Final FAQ answer copy presented as verified.
- Chatbot or search-answer engine implementation.
- Exhaustive election-law encyclopedia.

## Dependencies

- `CITIZENS_UNITED_RESEARCH_SPEC.md`, `ARKANSAS_LAW_VERIFICATION_CHECKLIST.md`.
- `MESSAGE_GUARDRAILS.md`, `PLAIN_LANGUAGE_STANDARD.md`.
- `LANDING_PAGE_BLUEPRINT.md` section 23.
- `PROVISIONAL_SITE_MAP.md`.

## Decisions already made

- Full FAQ hub lives at provisional `/citizens-united/frequently-asked-questions`; landing may carry a subset.
- Glossary may be a section within FAQ or a linked definition set; terms must not redefine holdings contrary to T1 sources.
- FAQ answers that touch Arkansas procedure inherit checklist verification rules.
- A dedicated FAQ item must address whether Arkansas can overturn *Citizens United* by state legislation or state constitutional amendment alone; the planned answer angle is **no**—with explanation pointing to `/arkansas-options/legal-limits` and distinguishing federal pathways.

### Legal accuracy risks

Publishing FAQ answers before claim L5; glossary definitions that smuggle advocacy; answering process questions from memory.

### Privacy implications

FAQ about data use must align with privacy planning; do not invent retention periods here.

### Accessibility implications

FAQ should use expandable patterns that remain usable with keyboard/screen readers in later UX; plan unique headings per question.

### Future compatibility implications

Question IDs (`FAQ-##`) stable for matrix joins.

### Public trust implications

Explicit hard-boundary FAQ is a trust feature for skeptical readers.

## Open questions

- Exact landing subset size (planning assumption: 5–7 questions).
- Whether glossary is alphabetical page or contextual only at launch.
- Inclusion of legislator-contact scripting FAQs after legal review.

## Required outputs

- FAQ inventory with IDs and answer angles.
- Glossary term inventory with status rule.
- Hard-boundary FAQ requirement.

## Acceptance criteria

- FAQ list covers holdings, limits, pathways, trust, and action expectations.
- Hard-boundary question included with accurate answer angle.
- No presentation of answers as research-complete; gate CLOSED; no implementation authorization.

## Documentation-gate impact

FAQ/glossary planning supports content completeness. Does not open the gate. Gate remains CLOSED.

## Related documents

- `docs/03-content/LANDING_PAGE_BLUEPRINT.md`
- `docs/03-content/PLAIN_LANGUAGE_STANDARD.md`
- `docs/02-research/CITIZENS_UNITED_RESEARCH_SPEC.md`
- `docs/01-vision/MESSAGE_GUARDRAILS.md`
- `docs/04-information-architecture/PROVISIONAL_SITE_MAP.md`

---

## Priority FAQ inventory (answer angles — not final sourced text)

| ID | Question | Answer angle (planning) |
|---|---|---|
| FAQ-01 | What is *Citizens United*? | Case identification + link to hub; holdings reserved to sourced modules |
| FAQ-02 | What did the Court decide? | Point to CU-02 module; no slogan substitution |
| FAQ-03 | What did the ruling not do? | Pair with CU-04; list common overreads |
| FAQ-04 | Can Arkansas overturn *Citizens United* with a state law or state constitutional amendment alone? | **No.** Teach hard boundary; link legal-limits; distinguish federal pathways |
| FAQ-05 | What can Arkansas lawmakers still consider? | Qualified legislative options; not nullification |
| FAQ-06 | What are initiatives and referenda in Arkansas? | Process education; verification-dependent details |
| FAQ-07 | Why feature Hawaii and Montana? | Case studies/lessons; not proof of overturn power |
| FAQ-08 | Is this legal advice? | Education/organizing; seek independent counsel for personal legal decisions |
| FAQ-09 | What am I pledging? | Pledge scope honesty; no ballot guarantee |
| FAQ-10 | Do you use paid canvassers? | Point to no-paid-canvasser commitment planning |
| FAQ-11 | How do you handle my information? | Point to privacy planning/page |
| FAQ-12 | How can I verify your claims? | Research library / citations |
| FAQ-13 | What is the 60,000-person goal? | Organizing aspiration; not a legal magic number |
| FAQ-14 | What happens after I volunteer or apply to lead? | Launch intake/review expectations; deferred tooling honesty |

## Glossary term inventory (definitions pending research/writing)

*Citizens United*; majority opinion; dissent; independent expenditure; contribution; disclosure; federal constitutional amendment; Article V convention; initiative; referendum; state constitutional amendment; petition review; ballot certification; legal limits (meta-entry pointing to hard boundary).

### Glossary status rule

A glossary definition may be marked publication-eligible only when its underlying claim_ids meet research completion rules. Until then, terms may appear in planning inventories only.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
