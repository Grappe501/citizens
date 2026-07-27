```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# Audience Profiles

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

Audience profiles are planning hypotheses for content and IA. They are not survey-validated personas and do not authorize implementation.

## Purpose

Identify the primary and secondary audiences the site must serve so education depth, reading level, CTAs, and navigation paths match real visitor jobs—without assuming every visitor wants the same legal depth or the same action.

## Scope

- Primary Arkansas resident audiences and their entry questions.
- Secondary audiences (organizers, journalists, educators, out-of-state readers) and how the site should treat them.
- Reading-level and depth expectations tied to the plain-language standard.
- Mapping of audiences to journeys and provisional route clusters.
- Constraints each audience places on claims and qualifications.

## Out of scope

- Demographic marketing segments, ad targeting plans, or fundraising donor personas.
- Final UX wireframes or A/B test plans.
- Claims about Arkansas law presented as settled for any audience.
- Application personalization engines or account systems.

## Dependencies

- `WHY_HOW_WHAT.md`, `MOVEMENT_NARRATIVE.md`, `MESSAGE_GUARDRAILS.md`, `SUCCESS_METRICS.md`.
- `docs/03-content/PLAIN_LANGUAGE_STANDARD.md`.
- `docs/04-information-architecture/NAVIGATION_MODEL.md`.
- `MASTER_BUILD_PLAN.md` §3 (resident and organizing-team success).

## Decisions already made

- Primary audience is Arkansas residents seeking understanding and lawful participation options.
- Content generally targets middle-school to early high-school reading level while preserving legal accuracy (plain-language standard).
- Every complex topic needs a plain-English entry and a deeper path; audiences must not be trapped in jargon or in oversimplification that becomes inaccurate.
- Organizing-team success (admin review of signups) is a stakeholder need but not a public-audience persona for marketing copy.
- All audiences receive the same hard legal boundary: **Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone.**

### Legal accuracy risks

Different audiences ask for shorter answers; short answers are where unlawful “overturn” shortcuts appear. Profiles must require that brevity never deletes the legal-limits qualification.

### Privacy implications

Action-oriented audiences will submit personal data. Profiles should assume clear purpose statements per form type and no secondary use without consent planning.

### Accessibility implications

Audiences include people using assistive technology, people with limited broadband, and people with varying literacy. Profiles reinforce structured content, plain language, and non-essential motion.

### Future compatibility implications

Profiles should remain usable when deferred volunteer-platform features arrive; do not invent launch audiences that only make sense with full CRM tooling.

### Public trust implications

Treating skeptical or opposed readers as audiences for accurate education (not straw targets) strengthens trust. Profiles must not authorize deceptive framing.

## Open questions

- Whether major-city leadership applicants need a distinct profile from county leadership applicants at launch.
- How much Spanish-language or other language planning belongs in Phase 0 versus a later expansion slice (not decided; English-first planning assumed for launch docs).
- Depth of “curious student / educator” support on research library pages at launch.
- Whether journalists receive a dedicated media kit page at launch or only About/Contact pathways.

## Required outputs

- Named audience profiles with jobs-to-be-done, risks, and primary CTAs.
- Audience → journey → provisional route mapping.
- Guidance for content matrix “audience” fields.

## Acceptance criteria

- At least five substantive public-audience profiles plus organizing-team stakeholder note.
- Each profile includes a legal-accuracy caution related to the hard boundary.
- No research-complete or implementation-authorized language.
- Gate CLOSED banner present.

## Documentation-gate impact

Audience clarity supports content-outline completeness but does not by itself open the gate. Gate remains CLOSED pending the full pre-code domain set, audit PASS, and Steve authorization.

## Related documents

- `docs/01-vision/WHY_HOW_WHAT.md`
- `docs/01-vision/MESSAGE_GUARDRAILS.md`
- `docs/03-content/MASTER_CONTENT_MATRIX_SPEC.md`
- `docs/03-content/PLAIN_LANGUAGE_STANDARD.md`
- `docs/05-user-experience/README.md` (future journeys doc)
- `MASTER_BUILD_PLAN.md` §3, §11

---

## Profile A — Curious Arkansas resident (Learn-first)

- **Job:** Understand what *Citizens United* decided and why people argue about it.
- **Entry questions:** “What did the Court do?” “Did it allow unlimited donations from anyone?” “Can Arkansas fix this?”
- **Primary paths:** Landing → `/citizens-united` cluster → FAQ → optional `/arkansas-options/legal-limits`.
- **Primary CTAs:** Learn What Happened; See What the Court Decided; Read the Source.
- **Risk:** Accepting viral summaries that omit limits; content must pair change with non-change.

## Profile B — Concerned voter seeking options (Options-first)

- **Job:** Find lawful Arkansas and federal response pathways without being misled.
- **Entry questions:** “What can my legislature do?” “What about an initiative?” “What about a federal amendment?”
- **Primary paths:** `/arkansas-options` and `/arkansas-process` with mandatory legal-limits exposure.
- **Primary CTAs:** Explore Arkansas Options; Ask Your Legislator to Act; Take the Pledge.
- **Risk:** Collapsing all pathways into “overturn the ruling”; guardrails require pathway labels.

## Profile C — Ready-to-act supporter (Action-first)

- **Job:** Pledge, volunteer, or lead with minimal friction after a trust check.
- **Entry questions:** “How do I join?” “What am I committing to?” “How is my info used?”
- **Primary paths:** `/take-action/*`, county finders, confirmation/next-step planning.
- **Primary CTAs:** Take the Pledge; Join the Citizen Network; Volunteer in Your County; Apply to Lead.
- **Risk:** Skipping education entirely and repeating inaccurate slogans; action pages still need short accurate limit lines and links to legal-limits.

## Profile D — County or city leadership candidate

- **Job:** Understand expectations for local leadership and apply.
- **Entry questions:** “What does a county lead do at launch?” “Is this paid canvassing?” “What support exists?”
- **Primary paths:** `/take-action/lead`, `/about/no-paid-canvassers`, `/counties`.
- **Primary CTAs:** Apply to Lead; Help Build the 60,000; Find Your County.
- **Risk:** Expecting full volunteer-management tooling at launch; messaging must set intake-and-review expectations.

## Profile E — Skeptical or opposed reader

- **Job:** Test whether the site is honest about law and motives.
- **Entry questions:** “Are you claiming Arkansas can overturn the Supreme Court?” “Where are your sources?” “Who funds this?”
- **Primary paths:** Legal-limits, research library, About commitments, citation patterns.
- **Primary CTAs:** Read the Source; See the Full Legal Explanation; Our Commitment.
- **Risk:** Site appearing propagandistic; answer with sources, distinctions, and funding principles—not with hostility.

## Profile F — Secondary: educator, student, or journalist

- **Job:** Extract accurate explanations and citations for teaching or reporting.
- **Entry questions:** “What is the holding?” “What are primary sources?” “What is still unverified?”
- **Primary paths:** `/citizens-united/*`, `/research/*`, citation standard.
- **Primary CTAs:** Read the Source; Research library.
- **Risk:** Republishing provisional process claims as settled; site must mark verification status clearly once research ledgers exist.

## Stakeholder note — Organizing team (not a public persona)

Needs admin review of signups, county coverage views, exports, consent flags, and gap identification. Public profiles must not promise those users a full CRM at launch.

## Audience → journey map (planning)

| Audience | Journey family (master plan) | Success signal (planning) |
|---|---|---|
| A | Journey A — Learn | Can state holding vs non-holding in plain English |
| B | Learn + options | Can name at least two lawful pathway types with limits |
| C | Pledge / Volunteer | Completes intake with informed consent |
| D | Lead | Submits leadership interest with role clarity |
| E | Trust / research | Finds limits and sources without dark patterns |
| F | Research library | Locates citations and qualifications |

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
