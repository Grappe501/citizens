# CITIZENS UNITED ARKANSAS INITIATIVE

## Master Build Plan and Documentation Architecture

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

| Field | Value |
|---|---|
| **Working title** | Citizens United Arkansas Initiative |
| **Project codename** | Citizens |
| **Canonical local root** | `H:\citizens` |
| **Primary repository branch** | `main` |
| **Deployment target** | Netlify through GitHub |
| **Document role** | Governing outline for documentation, research, architecture, launch, and deferred expansion |
| **First authorized slice** | `CITIZENS-PHASE-NEGATIVE-1-GOVERNANCE-AND-H-DRIVE-CONTROL-1.0` |
| **Next authorized slice** | `CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0` |

This file is the master outline retained in-repository. Binding day-to-day protocols live under `docs/00-governance/`. Live progress is tracked in `PROJECT_STATUS.md`. Material choices are recorded under `docs/17-decisions/`. Implementation code does not become authority until the documentation gate returns PASS and Steve authorizes application work.

---

# 1. Project Purpose and Partners

## 1.1 Public purpose

Educate Arkansas citizens about *Citizens United v. Federal Election Commission*, explain lawful state-level and federal responses, build a statewide citizen network, and recruit supporters, volunteers, and local leaders—without false claims about what state action can or cannot achieve.

The public website will eventually cover:

- *Citizens United v. Federal Election Commission*
- History and consequences of the ruling
- State and federal reform options
- Arkansas initiative and referendum powers
- Legislative options
- Relevant Hawaii and Montana efforts
- Citizen pledges
- Volunteer recruitment
- County and city leadership recruitment
- Future town halls
- A potential statewide citizen accountability network

None of that public functionality is authorized until the documentation gate passes and Steve authorizes implementation.

## 1.2 Educational purpose

Enable a resident to understand what *Citizens United* held, what it did and did not do, documented consequences commonly attributed to the post-ruling campaign-finance environment (carefully sourced and qualified), distinctions among opposition, state responses, federal reform, Arkansas legislation, and Arkansas direct-democracy powers, and how to verify claims through a citation and legal-review system.

## 1.3 Organizing purpose

Build a durable statewide network capable of education, legislative advocacy, petition support where lawfully available, county leadership development, town halls, and rapid-response readiness—while keeping launch software limited to intake-and-review capabilities and preserving data architecture for a future volunteer-management platform that remains deferred.

## 1.4 Build partners

| Partner | Identity | Role |
|---|---|---|
| **Ernie** | ChatGPT | Planning, architecture, research direction, auditing, and Cursor instruction design; scope and sequencing guardian |
| **Burt** | Cursor | File creation, implementation (only after authorization), validation, Git operations, and deployment verification; performs ordinary work without transferring it to Steve |
| **Steve** | Project owner | Final authority on scope, public claims, credentials, gate authorization, and launch go/no-go; copies messages between Ernie and Burt; supplies unavoidable account-level connections |

### Workflow

```text
Steve explains the vision.
Ernie designs the architecture and next comprehensive instruction.
Steve transfers Ernie’s instruction to Burt.
Burt reads the governing files before acting.
Burt performs the work directly.
Burt validates the work.
Burt commits and pushes approved work.
Burt reports results in the canonical return format.
Steve transfers Burt’s report to Ernie.
Ernie audits the report and designs the next slice.
```

Detail: `docs/00-governance/ERNIE_BURT_STEVE_PROTOCOL.md`.

## 1.5 Hard legal boundary (nonnegotiable)

**Arkansas cannot directly overturn a United States Supreme Court decision via state legislation or a state constitutional amendment alone.**

The site must never claim that Arkansas can directly “overturn,” “nullify,” or erase *Citizens United* through state statute or state constitutional amendment by itself. Public messaging may oppose effects of the ruling, advocate lawful state responses, support federal constitutional reform pathways, and organize Arkansans—while keeping those strategies distinct and accurately qualified.

---

# 2. Nonnegotiable Operating Rules

## 2.1 H-Drive-Only Rule

Every project artifact must remain under:

```text
H:\citizens
```

This includes source code, documentation, temporary files, node modules, package caches, build artifacts, framework caches, Netlify local state, test output, browser automation files, logs, database files, generated reports, downloaded research, Git metadata, and Cursor scratch files created for the project.

Nothing associated with this project may intentionally write to:

```text
C:\
```

Burt configures project-local locations for `TEMP`, `TMP`, `TMPDIR`, npm/pnpm/yarn caches, Netlify state, Playwright browsers, framework build caches, test caches, and generated reports.

Repeatable wrappers: `scripts/enter-citizens-workspace.ps1`, `scripts/verify-h-drive-only.ps1`.
Protocol: `docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md`.
Decision: ADR-001 (Accepted).

```text
No script may delete, move, or alter unrelated C-drive files.
The protocol prevents new project writes; it does not authorize system cleanup.
```

## 2.2 No Manual Command Burden for Steve

Steve is not instructed to run ordinary terminal, Git, package, test, or Netlify commands; create or edit project files manually; click routine run buttons; or resolve ordinary package errors.

Steve’s role is limited to:

1. Creating or connecting the GitHub repository when requested.
2. Creating or connecting the Netlify site when requested.
3. Providing credentials or environment values that cannot lawfully or securely be generated.
4. Copying messages between Ernie and Burt.
5. Reviewing visible results and making decisions.

Burt performs all ordinary project operations through the terminal and filesystem.

## 2.3 Documentation Before Implementation

No production implementation may begin until the documentation set has a complete route map, component map, content outline, legal research and citation plan, data model, form definitions, privacy rules, security rules, deployment architecture, testing requirements, accessibility requirements, launch acceptance criteria, and future-expansion boundaries.

Gate: `docs/00-governance/DOCUMENTATION_GATE.md`.

Until Steve, acting on an Ernie recommendation after a documented audit, authorizes implementation:

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

Burt may not self-authorize implementation.

## 2.4 GitHub After Every Interaction

At the end of every successful Burt interaction:

1. Review changed files.
2. Run required validation.
3. Update project status documentation.
4. Commit all approved project changes.
5. Push the commit to GitHub when a remote exists.
6. Confirm the remote branch is current when pushed.
7. Confirm that the push triggered the connected Netlify deployment when connected.
8. Report the commit hash and deployment status truthfully.

No interaction should end with undocumented or uncommitted approved work.

If validation fails: Burt attempts remediation, does not push knowingly broken production work, reports the specific blocker, and may make documentation-only recovery commits when appropriate.

Commit message pattern:

```text
citizens(<phase>): <concise description>
```

## 2.5 Automatic Netlify Deployment

GitHub is the deployment authority.

```text
H:\citizens
      ↓
Git commit
      ↓
GitHub repository
      ↓
Netlify automatic deploy
      ↓
Public or preview deployment
```

Normal deployment must not depend on local manual Netlify deployment commands. Decision: ADR-002 (Accepted at high level; repository and site identifiers pending Steve).

## 2.6 Legal and Factual Integrity

The site must never claim that Arkansas can directly overturn a United States Supreme Court decision through state legislation or a state constitutional amendment alone.

The site must accurately distinguish among:

- Asking Congress to propose a federal constitutional amendment
- Calling for an Article V convention
- State campaign-finance disclosure measures
- State regulation of entities under state authority
- Public financing approaches
- State constitutional provisions
- Ballot initiatives
- Referenda against state legislation
- Nonbinding resolutions or legislative instructions
- Organizing pressure on state and federal officeholders

All legal claims must be supported by current primary or authoritative sources. Unverified Arkansas procedural statements must not be published as settled fact.

## 2.7 Launch-Scope Discipline

The first release will not include a complete volunteer-management platform.

Launch may collect and classify people as supporter, pledge signer, volunteer, leadership applicant, town-hall host, and legislative action participant, with intake forms, county assignments, status flags, notes, exports, and basic administrative review.

Launch will **not** provide volunteer shift scheduling, full relational organizing tools, turf assignment, canvassing routes, phone banking, peer-to-peer texting, advanced training management, internal team messaging, volunteer hour tracking, complex permissions, automated campaign sequences, or full constituent relationship management.

Those capabilities belong to a future expansion layer. Silence is not permission to expand scope during the 24-hour sprint.

---

# 3. Project Success Definition

## 3.1 Resident success

The launch is successful when an Arkansas resident can:

1. Understand the basic meaning of *Citizens United*.
2. Understand why the case occurred.
3. Understand what the ruling did and did not do.
4. See documented consequences since the ruling.
5. Explore detailed source-backed educational pages.
6. Understand lawful options available to Arkansas citizens.
7. Learn about legislative approaches used or proposed elsewhere.
8. Learn about Arkansas initiative and referendum procedures.
9. Take a pledge to support or sign a future qualified measure.
10. Volunteer for the effort.
11. Apply to lead in a county or major city.
12. Commit to contact legislators.
13. Express interest in hosting or attending a town hall.
14. Receive a clear confirmation and next step.
15. Trust that personal information is being handled responsibly.

## 3.2 Organizing-team success

The organizing team must be able to:

1. Review signups.
2. Distinguish supporters, pledges, volunteers, and leaders.
3. View county coverage.
4. Export records securely.
5. Identify gaps in county leadership.
6. Track consent for email and text communications.
7. Preserve data for a future volunteer-management platform.
8. Add educational pages later without rebuilding the site.

---

# 4. Documentation-First Directory Architecture

Before application implementation, the repository uses this documentation-governed structure:

```text
H:\citizens
│
├── README.md
├── START_HERE.md
├── MASTER_BUILD_PLAN.md
├── PROJECT_STATUS.md
├── CHANGELOG.md
├── .gitignore
├── .gitattributes
├── .editorconfig
│
├── docs
│   ├── README.md
│   ├── 00-governance
│   ├── 01-vision
│   ├── 02-research
│   ├── 03-content
│   ├── 04-information-architecture
│   ├── 05-user-experience
│   ├── 06-design-system
│   ├── 07-data
│   ├── 08-forms
│   ├── 09-admin
│   ├── 10-technical-architecture
│   ├── 11-security-privacy
│   ├── 12-accessibility
│   ├── 13-testing
│   ├── 14-deployment
│   ├── 15-launch
│   ├── 16-future-expansion
│   ├── 17-decisions
│   ├── 18-audits
│   └── 19-handoffs
│
├── research
│   ├── README.md
│   ├── primary-sources
│   ├── secondary-sources
│   ├── federal
│   ├── arkansas
│   ├── hawaii
│   ├── montana
│   └── citation-ledger
│
├── scripts
├── reports
├── temp
├── cache
│   ├── npm
│   ├── pnpm
│   ├── yarn
│   ├── netlify
│   ├── playwright
│   └── test
├── logs
└── .project
    ├── PROJECT_MANIFEST.json
    ├── BUILD_STATE.json
    ├── DOCUMENTATION_GATE.json
    └── WORKSPACE_ENVIRONMENT.json
```

### Folder purpose map

| Path | Purpose |
|---|---|
| `docs/00-governance` … `docs/19-handoffs` | Authoritative planning and governance set by domain |
| `research/` | Staging for primary and secondary sources; citation ledger |
| `scripts/` | H-drive workspace, verification, governance validation, status |
| `reports/` | Phase audits and completion evidence |
| `temp/` | Project-local temporary files (`TEMP`/`TMP`/`TMPDIR`) |
| `cache/` | Project-local package, Netlify, Playwright, and test caches |
| `logs/` | Project-local logs |
| `.project/` | Machine-readable manifest, build state, gate, workspace paths |

No application source directories (`src`, `app`, `pages`, `components`, `public`, `api`, `database`, `prisma`, `netlify/functions`, `node_modules`, `.next`, `dist`, `build`) are authorized until the documentation gate passes.

---

# 5. Governance Documentation Map

| Document | Defines |
|---|---|
| `docs/00-governance/PROJECT_CHARTER.md` | Mission, audiences, authority, accuracy/privacy/accessibility commitments, no-paid-canvasser and no-out-of-state-money positions, launch exclusions, required public distinctions |
| `docs/00-governance/ERNIE_BURT_STEVE_PROTOCOL.md` | Partner roles, workflow, anti-drift rules |
| `docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md` | Canonical root, forbidden locations, environment strategy, failure behavior |
| `docs/00-governance/GIT_AND_DEPLOYMENT_PROTOCOL.md` | Branch strategy, commit/push rules, Netlify model, rollback, secrets |
| `docs/00-governance/DOCUMENTATION_GATE.md` | Exact conditions before coding; closed by default |
| `docs/00-governance/SCOPE_BOUNDARIES.md` | Launch scope, deferred scope, Phase -1 prohibitions |
| `docs/00-governance/DEFINITION_OF_DONE.md` | Completion criteria by phase type |
| `docs/00-governance/CHANGE_CONTROL_PROTOCOL.md` | Scope changes, ADRs, legal corrections, emergency fixes, deferred-feature recording |
| `docs/00-governance/CURSOR_RETURN_PROTOCOL.md` | Canonical BUILD RETURN structure for every Burt response |
| `docs/00-governance/SOURCE_OF_TRUTH_HIERARCHY.md` | Authority order among instructions, plans, ADRs, and code |
| `docs/00-governance/FAILURE_AND_RECOVERY_PROTOCOL.md` | Responses for H-drive, Git, Netlify, validation, and partial-change failures |

### Source-of-truth order

```text
1. Explicit current instruction from Steve
2. Current comprehensive Ernie build instruction
3. START_HERE.md
4. MASTER_BUILD_PLAN.md
5. PROJECT_STATUS.md
6. Governance documents
7. Approved ADRs
8. Current thread handoff
9. Phase-specific plans
10. Implementation code after authorization
```

Rules: a newer explicit decision overrides an older plan; conflicts must be documented; silence is not permission to expand scope; implementation does not override governance; generated reports do not override approved source documents; no single AI response becomes permanent authority until written into the repository.

---

# 6. Vision and Messaging

## 6.1 Why / How / What (`docs/01-vision/WHY_HOW_WHAT.md`)

### Why

Arkansas citizens should have meaningful power to hold government accountable and prevent concentrated political money from overwhelming representative government.

### How

Public education; statewide organizing; legislative advocacy; constitutional and statutory tools; initiative and referendum rights; county and city leadership; citizen-funded grassroots action.

### What

Educational website; research library; pledge network; legislative action network; volunteer intake; leadership recruitment; town-hall program; future rapid-response referendum network.

## 6.2 Movement narrative (`docs/01-vision/MOVEMENT_NARRATIVE.md`)

```text
Money gained extraordinary political power.
        ↓
Citizens still possess constitutional tools.
        ↓
Arkansans can organize before a crisis.
        ↓
A statewide network can advocate, petition, and respond.
        ↓
The people can create durable accountability.
```

## 6.3 Audience profiles (`docs/01-vision/AUDIENCE_PROFILES.md`)

Curious resident; concerned voter; constitutional conservative; progressive reform advocate; independent voter; rural Arkansan; community leader; county organizer; student; retiree; lawyer or policy researcher; skeptical visitor; potential donor; news reporter.

Messaging must remain intelligible to non-lawyers while staying legally careful.

## 6.4 Message guardrails (`docs/01-vision/MESSAGE_GUARDRAILS.md`)

Defines words to use and avoid; claims requiring legal qualification; neutral educational language versus advocacy language; accurate discussion of corporations, unions, nonprofits, and independent expenditures; avoidance of guaranteed legal outcomes; and how to explain goals such as “defeat the effects of *Citizens United*” without claiming Arkansas can overturn the decision by state act alone.

### Required public distinctions

1. Opposition to the effects of *Citizens United*
2. Lawful state-level responses
3. Federal constitutional reform
4. Arkansas legislative advocacy
5. Arkansas ballot initiative and referendum powers

---

# 7. Legal and Research Plan

## 7.1 Master research categories (`docs/02-research/MASTER_RESEARCH_PLAN.md`)

1. *Citizens United v. FEC*
2. Pre-case legal history
3. Majority opinion
4. Dissents
5. Immediate legal effect
6. Independent expenditures
7. Super PAC development
8. Disclosure and dark-money issues
9. Campaign-spending trends
10. Congressional amendment proposals
11. State-level responses
12. Hawaii legislative approach
13. Montana ballot and legislative history
14. Arkansas Constitution
15. Arkansas initiative procedure
16. Arkansas referendum procedure
17. Signature requirements
18. Geographic distribution requirements
19. Signature-collection windows
20. Election restrictions
21. Recent Arkansas statutory changes
22. Relevant litigation
23. Secretary of State rules and manuals
24. Legislative referral options
25. Federal constitutional limits on state action

**Explicit research conclusion required before public copy:** Arkansas cannot, by state legislation or state constitutional amendment alone, overturn a United States Supreme Court decision. Content must teach that federal constitutional pathways and lawful state tools are distinct.

## 7.2 Source hierarchy tiers (`docs/02-research/SOURCE_HIERARCHY.md`)

### Tier 1 — Primary authority

U.S. Supreme Court opinions; U.S. Constitution; Arkansas Constitution; Arkansas Code; session laws; official ballot measures; official legislative records; court opinions; Secretary of State manuals; Federal Election Commission records; state ethics or election agencies.

### Tier 2 — Authoritative analysis

Congressional Research Service; Government Accountability Office; reputable university research; established nonpartisan legal research organizations; peer-reviewed scholarship.

### Tier 3 — Supporting explanation

Major news organizations; recognized advocacy organizations; think tanks; historical summaries.

Advocacy sources may explain positions but cannot be the only authority for disputed legal claims.

Research staging also distinguishes: Primary source; Authoritative analysis; Secondary explanation; Advocacy source; Unverified lead; Archived source.

## 7.3 Legal claims register (`docs/02-research/LEGAL_CLAIMS_REGISTER.md`)

Every material legal claim receives: Claim ID; draft language; topic; primary source; supporting source; date verified; reviewer status; risk level; page where used; qualification required; final approved wording.

## 7.4 Citation standard (`docs/02-research/CITATION_STANDARD.md`)

Defines inline citation style; footnote behavior; source cards; “Read the source” links; last-verified dates; archived-source rules; broken-link checking; source-update workflow.

## 7.5 Arkansas law verification (`docs/02-research/ARKANSAS_LAW_VERIFICATION_CHECKLIST.md`)

No Arkansas procedure appears publicly until verified against current law and official guidance. Statements about signature-collection windows, geographic distribution, and related procedure must be precisely researched, dated, sourced, and qualified before publication.

## 7.6 Hawaii case study (`docs/02-research/HAWAII_CASE_STUDY.md`)

Documents exact legislative proposal(s); bill numbers; sessions; sponsors; text; legal mechanism; status; arguments for and against; whether binding; whether seeking a federal amendment; what Arkansas could legally emulate; what Arkansas could not directly copy.

## 7.7 Montana case study (`docs/02-research/MONTANA_CASE_STUDY.md`)

Documents exact initiative, referendum, resolution, or proposed measure; ballot status; legal theory; text; signature effort; litigation; outcome; differences between Montana and Arkansas law; lessons for an Arkansas effort.

## 7.8 Research folder posture

During Phase -1 and until research slices authorize downloads: do not scrape websites, save PDFs as settled findings, invent legal conclusions, or draft final public claims from unverified leads. `research/` is a staging architecture first; population follows Phase 1.

---

# 8. Content Architecture and Public Route Tree

## 8.1 Content matrix (`docs/03-content/MASTER_CONTENT_MATRIX.md`)

Every page receives: Page ID; route; audience; user question; primary message; supporting facts; required citations; main CTA; secondary CTA; related pages; content owner; draft status; legal-review status; accessibility-review status; publication status.

## 8.2 Full proposed public route tree

```text
/
├── /citizens-united
│   ├── /why-the-case-happened
│   ├── /what-the-court-decided
│   ├── /what-the-ruling-allows
│   ├── /what-the-ruling-did-not-do
│   ├── /what-happened-afterward
│   ├── /majority-opinion
│   ├── /dissent
│   └── /frequently-asked-questions
│
├── /arkansas-options
│   ├── /overview
│   ├── /legislative-path
│   ├── /federal-amendment-path
│   ├── /state-constitutional-options
│   ├── /initiative
│   ├── /referendum
│   ├── /article-v
│   └── /legal-limits
│
├── /states
│   ├── /hawaii
│   ├── /montana
│   └── /lessons-for-arkansas
│
├── /arkansas-process
│   ├── /initiative-overview
│   ├── /constitutional-amendment
│   ├── /statutory-initiative
│   ├── /referendum
│   ├── /signature-rules
│   ├── /timeline
│   ├── /county-distribution
│   ├── /petition-review
│   ├── /ballot-certification
│   └── /recent-law-changes
│
├── /take-action
│   ├── /pledge
│   ├── /contact-legislators
│   ├── /volunteer
│   ├── /lead
│   ├── /host-a-town-hall
│   └── /county-network
│
├── /counties
│   └── /[county-slug]
│
├── /research
│   ├── /source-library
│   ├── /legal-documents
│   ├── /legislation
│   ├── /court-decisions
│   └── /data
│
├── /about
│   ├── /our-commitment
│   ├── /arkansas-citizens-initiative
│   ├── /no-paid-canvassers
│   ├── /funding-principles
│   └── /contact
│
├── /privacy
├── /terms
└── /accessibility
```

The `/arkansas-options/legal-limits` page must explicitly teach that state legislation or a state constitutional amendment alone cannot overturn a U.S. Supreme Court decision.

## 8.3 CTA library (`docs/03-content/CTA_LIBRARY.md`)

Canonical calls to action: Learn What Happened; See What the Court Decided; Explore Arkansas Options; Ask Your Legislator to Act; Take the Pledge; Join the Citizen Network; Volunteer in Your County; Apply to Lead; Host a Town Hall; Read the Source; See the Full Legal Explanation; Find Your County; Help Build the 60,000.

## 8.4 Plain-language standard (`docs/03-content/PLAIN_LANGUAGE_STANDARD.md`)

Content generally targets a middle-school to early high-school reading level while preserving legal accuracy. Every complex page begins with “What this means in plain English,” then offers “Go deeper,” “Read the law,” “Read the court decision,” and “See the complete timeline.”

---

# 9. Landing Page Blueprint Sequence (25 Sections)

Document: `docs/03-content/LANDING_PAGE_BLUEPRINT.md`.

Landing-page sequence:

1. Hero
2. Central promise
3. Plain-language explanation
4. What changed
5. What did not change
6. Why it matters in Arkansas
7. Arkansas citizens’ options
8. Hawaii example
9. Montana example
10. Legislative path
11. Citizen initiative path
12. Referendum network vision
13. 60,000-person network goal
14. No-paid-canvasser commitment
15. No-out-of-state-money commitment
16. Choose-your-role section
17. Pledge form
18. Volunteer form entry
19. Leadership recruitment
20. County coverage
21. Town-hall announcement
22. Research and source library
23. Frequently asked questions
24. Closing call to action
25. Footer legal and privacy links

Section 5 (“What did not change”) and related FAQ content must reinforce that a state cannot unilaterally overturn a U.S. Supreme Court holding by ordinary state legislation or a state constitutional amendment alone.

---

# 10. Information Architecture and Navigation

## 10.1 Site map (`docs/04-information-architecture/SITE_MAP.md`)

Complete route tree plus future route reservations (deferred volunteer platform surfaces remain undocumented as public routes until authorized).

## 10.2 Navigation model (`docs/04-information-architecture/NAVIGATION_MODEL.md`)

Primary navigation:

```text
What Happened
Why It Matters
Arkansas Options
Take Action
Research
About
```

Persistent action:

```text
Join the Network
```

## 10.3 Drill-down pattern (`docs/04-information-architecture/DRILLDOWN_PATTERN.md`)

```text
Broad explanation
      ↓
Why this matters
      ↓
Key facts
      ↓
Read more
      ↓
Detailed page
      ↓
Primary sources
      ↓
Action step
```

## 10.4 URL standard (`docs/04-information-architecture/URL_STANDARD.md`)

Human-readable slugs; canonical URLs; redirect policy; no date-dependent URLs unless required; no unstable internal identifiers in public routes; search-engine metadata.

---

# 11. UX Journeys A–F and Mobile-First

## 11.1 User journeys (`docs/05-user-experience/USER_JOURNEYS.md`)

### Journey A — Learn

```text
Landing page
→ Citizens United overview
→ Detailed explanation
→ Arkansas options
→ Join network
```

### Journey B — Pledge

```text
Landing page
→ Pledge prompt
→ Short form
→ Consent
→ Confirmation
→ County next step
```

### Journey C — Contact a legislator

```text
Arkansas options
→ Legislative path
→ Contact action
→ Legislator guidance
→ Report action taken
```

### Journey D — Volunteer

```text
Join prompt
→ Volunteer interests
→ Availability
→ County assignment
→ Confirmation
```

### Journey E — Lead

```text
Leadership explanation
→ Role expectations
→ Application
→ Review notice
→ Follow-up status
```

### Journey F — Research

```text
Claim
→ Citation
→ Source summary
→ Primary document
→ Related legal explanation
```

## 11.2 Mobile-first requirements (`docs/05-user-experience/MOBILE_FIRST_REQUIREMENTS.md`)

Primary design target is a phone: thumb-friendly controls; persistent action bar; short form steps; no horizontal scrolling; readable legal citations; expandable detail; clear progress indicators; saved form state when practical; fast page loads; limited animation; low-bandwidth resilience.

## 11.3 Form experience (`docs/05-user-experience/FORM_EXPERIENCE.md`)

Forms are progressive rather than overwhelming. A supporter may begin with name, email, and ZIP code; deeper roles collect more. Address collection must be justified and protected. The system distinguishes mailing address, residential address, county, city, ZIP code, and legislative district when later derived.

---

# 12. Visual Design System, Component Inventory, and Trust Patterns

## 12.1 Visual direction (`docs/06-design-system/VISUAL_DIRECTION.md`)

Communicate citizen power; Arkansas identity; serious constitutional education; grassroots independence; trust; transparency; urgency without panic; patriotism without partisan branding.

## 12.2 Design tokens (`docs/06-design-system/DESIGN_TOKENS.md`)

Color roles; typography; spacing; borders; radius; shadows; container widths; button sizes; form sizes; breakpoints; focus states; data-display styles.

## 12.3 Component inventory (`docs/06-design-system/COMPONENT_INVENTORY.md`)

Header; mobile menu; hero; persistent action bar; fact card; legal clarification box; citation marker; source card; expandable explanation; timeline; process diagram; comparison table; state case-study card; Arkansas county map; county status card; progress meter; pledge form; volunteer form; leadership form; town-hall form; consent field; confirmation panel; FAQ accordion; footer; admin summary cards.

## 12.4 Trust pattern library (`docs/06-design-system/TRUST_PATTERN_LIBRARY.md`)

Last verified date; source type; direct source link; legal disclaimer; corrections policy; funding statement; no-paid-canvasser statement; no-out-of-state-money statement; privacy summary; contact information; explicit legal-limits clarification that state action alone cannot overturn a U.S. Supreme Court decision.

---

# 13. Data Architecture

## 13.1 Strategy (`docs/07-data/DATA_STRATEGY.md`)

Core principle:

```text
One person record
      ↓
Many roles, pledges, interests, actions, and consent records
```

Do not create separate disconnected databases for pledges, volunteers, and leaders.

## 13.2 Initial conceptual entities

### Person

ID; first name; last name; preferred name; email; phone; address fields; city; county; ZIP code; state; created date; updated date; record source; duplicate status.

### Roles (classification flags / relations)

Supporter; pledge signer; volunteer; leadership applicant; town-hall host or interest; legislative action participant—attached to one Person, not separate people silos.

### Consent

Person ID; email consent; text consent; phone consent; consent language version; timestamp; source page; IP or technical audit information where legally appropriate; revocation timestamp.

### Pledge

Person ID; pledge type; pledge language version; status; date pledged; county; future petition interest; legislative-action interest; referendum-network interest.

### Volunteer Interest

Person ID; interest areas; availability; skills; travel willingness; county preference; city preference; notes.

### Leadership Application

Person ID; role interests; county; city; experience; availability; why they want to lead; review status; internal notes.

### Legislative Action

Person ID; legislator-contact pledge; action type; date; reported result; follow-up permission.

### Town Hall Interest

Person ID; attend; host; speak; provide venue; county; city; estimated capacity; notes.

### County

Official county name; slug; region; supporter count; pledge count; volunteer count; leadership status; town-hall status.

## 13.3 Future compatibility (`docs/07-data/FUTURE_COMPATIBILITY.md`)

Launch model must permit later additions: teams; organizers; assignments; training; shifts; events; attendance; volunteer hours; contact history; relationship strength; petition signature tracking; petition circulators; turf; legislative districts; action campaigns; communications history; permissions; audit logs.

These future capabilities are reserved but not implemented in the initial launch.

## 13.4 Retention and deletion (`docs/07-data/DATA_RETENTION_AND_DELETION.md`)

Retention periods; user deletion requests; consent withdrawal; duplicate resolution; data exports; backup policy; sensitive notes; access limitations.

---

# 14. Forms 1–6 and Consent

## 14.1 Form master specification (`docs/08-forms/FORM_MASTER_SPECIFICATION.md`)

Each form receives: Form ID; purpose; fields; required fields; optional fields; validation; consent language; privacy notice; success behavior; error behavior; spam protection; database mapping; notification behavior; analytics event; accessibility requirements.

## 14.2 Launch forms

### Form 1 — Join the Network

Minimal entry form (name, email, ZIP, basic role interest).

### Form 2 — Take the Pledge

Supports future constitutional-amendment petition interest; legislative-action pledge; referendum-network pledge; communication consent.

### Form 3 — Volunteer

Collects county; city; interests; skills; availability; event participation; signature-gathering interest; town-hall interest.

### Form 4 — Leadership Application

Collects county or city leadership interest; relevant experience; public speaking; team management; community relationships; availability; motivation; references only if later approved.

### Form 5 — Host a Town Hall

Collects host information; county; city; venue; capacity; preferred dates; accessibility information; local partners; notes.

### Form 6 — Report Legislative Contact

Allows supporters to report that they contacted a legislator without requiring public disclosure.

## 14.3 Consent (`docs/08-forms/CONSENT_LANGUAGE.md`)

Separate consent must be designed for email updates; text messages; phone calls; volunteer coordination; public listing where ever applicable; leadership follow-up.

**No consent box should be preselected.**

---

# 15. Admin Launch Scope and Future Volunteer Platform Boundary

## 15.1 Launch admin scope (`docs/09-admin/LAUNCH_ADMIN_SCOPE.md`)

Secure login; dashboard totals; recent signups; pledge records; volunteer records; leadership applications; town-hall interest; county coverage; search; filters; status updates; notes; CSV export; duplicate warning; consent review.

## 15.2 Future volunteer platform boundary (`docs/09-admin/FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md`)

The initial admin is an **intake-and-review console**, not a complete volunteer-management platform. Scheduling, turf, canvassing, phone/text banking, advanced permissions, training systems, and CRM automation remain deferred.

## 15.3 Role model (`docs/09-admin/ROLE_MODEL.md`)

Potential launch roles: Owner; Administrator; Data reviewer; Leadership reviewer; Read-only analyst.

Public users do not receive accounts at launch unless later approved.

---

# 16. Technical Architecture (Recommended Direction; ADRs Pending)

## 16.1 Stack decision (`docs/10-technical-architecture/STACK_DECISION.md`)

The documentation phase will select and record: web framework; language; styling method; database; authentication; forms; validation; email provider; texting posture; analytics; error monitoring; testing; hosting; deployment.

**Recommended launch direction (not self-authorizing):**

```text
Next.js
TypeScript
PostgreSQL
Prisma or an equivalent typed data layer
Netlify
GitHub
Server-side form handling
Schema-based validation
Secure admin authentication
```

Exact database provider must be decided before implementation. The design must not tightly couple the project to a temporary provider-specific feature that prevents future migration. Final selections require ADRs (see Section 23).

## 16.2 Environment model (`docs/10-technical-architecture/ENVIRONMENT_MODEL.md`)

Local; deploy preview; production; required and optional environment variables; secret-handling rules; H-drive local environment storage; no secret commits; Netlify environment configuration.

## 16.3 Error handling (`docs/10-technical-architecture/ERROR_HANDLING.md`)

User-safe messages; server logging; form retry behavior; duplicate submissions; database outages; email failures; partial success; admin visibility.

## 16.4 Analytics plan (`docs/10-technical-architecture/ANALYTICS_PLAN.md`)

Track useful actions without invasive surveillance: page views; drill-down openings; source-link clicks; pledge starts and completions; volunteer form completions; leadership applications; legislative action commitments; county-page visits; form abandonment by stage.

---

# 17. Security and Privacy

## 17.1 Threat model (`docs/11-security-privacy/THREAT_MODEL.md`)

Threats include: spam; bot submissions; duplicate records; malicious form payloads; admin account compromise; public exposure of addresses; unauthorized exports; scraping; denial of service; data tampering; citation manipulation; secret leakage; accidental public logs.

## 17.2 Privacy model (`docs/11-security-privacy/PRIVACY_MODEL.md`)

Never publicly display private supporter information. Do not expose home addresses. Collect only information needed for organizing. State why information is collected. Separate consent types. Provide an unsubscribe mechanism. Provide a data-removal contact. Limit administrative access. Maintain an audit trail for sensitive changes where practical.

## 17.3 Public/private data boundary (`docs/11-security-privacy/PUBLIC_PRIVATE_DATA_BOUNDARY.md`)

Public county totals must be aggregated and must not expose identities.

---

# 18. Accessibility — WCAG 2.2 AA

## 18.1 Standard (`docs/12-accessibility/ACCESSIBILITY_STANDARD.md`)

Target:

```text
WCAG 2.2 AA
```

Requirements: keyboard navigation; visible focus; semantic headings; form labels; useful error messages; screen-reader status announcements; sufficient contrast; reduced motion; accessible accordions; accessible map alternative; text alternative for charts; large touch targets; clear link purpose; no color-only meaning.

Accessibility is a planning and launch acceptance requirement, not optional polish.

---

# 19. Testing Layers and UAT

## 19.1 Master test plan (`docs/13-testing/MASTER_TEST_PLAN.md`)

Testing layers: type checking; linting; unit tests; component tests; form validation tests; database tests; integration tests; end-to-end tests; accessibility tests; mobile viewport tests; link tests; citation-link tests; security checks; build validation; Netlify deploy validation.

## 19.2 User acceptance tests (`docs/13-testing/USER_ACCEPTANCE_TESTS.md`)

Representative tests:

- A first-time visitor understands the primary issue.
- A skeptical visitor can verify a claim.
- A user can pledge from a phone.
- A user can decline text consent and still submit.
- A leader can apply successfully.
- A county assignment is stored correctly.
- A duplicate email is handled safely.
- An administrator can filter leadership applications.
- No private information appears publicly.
- The site works with JavaScript limitations where practical.
- Every public claim links to a source.
- Legal-limits content correctly states that Arkansas cannot overturn a U.S. Supreme Court decision by state legislation or state constitutional amendment alone.

## 19.3 H-drive compliance test (`docs/13-testing/H_DRIVE_COMPLIANCE_TEST.md`)

Burt must verify project tooling is not intentionally using C-drive cache or temporary directories for project-controlled work.

---

# 20. Deployment — GitHub → Netlify and Return Format

## 20.1 GitHub setup (`docs/14-deployment/GITHUB_SETUP.md`)

Repository name; default branch; branch protections; commit format; secret exclusions; automatic checks; Netlify connection.

## 20.2 Netlify setup (`docs/14-deployment/NETLIFY_SETUP.md`)

Site name; build command; publish configuration; framework adapter; environment variables; deploy previews; production branch; custom domain process; form and function limits; rollback procedure.

## 20.3 Normal deployment path

```text
Burt changes files
→ Burt validates
→ Burt commits
→ Burt pushes to GitHub
→ GitHub triggers Netlify
→ Burt verifies deployment
```

## 20.4 Deployment return format (`docs/14-deployment/DEPLOYMENT_RETURN_FORMAT.md`)

Every Burt return must include (see also `CURSOR_RETURN_PROTOCOL.md`):

```text
Interaction status:
Files created:
Files modified:
Files deleted:
Validation commands:
Validation result:
H-drive compliance:
Commit message:
Commit hash:
GitHub push:
Netlify deploy:
Deployment URL:
Known issues:
Documentation updated:
Next recommended slice:
```

Canonical BUILD RETURN also requires documentation-gate status, blockers, progress bars, and Steve action required (None unless an unavoidable account-level action exists).

Do not falsely report Netlify success before Netlify is connected. Do not invent a GitHub remote.

---

# 21. Launch Checklist and 24-Hour Sprint Hour Blocks

## 21.1 Launch checklist (`docs/15-launch/LAUNCH_CHECKLIST.md`)

Launch gates: legal claims verified; citations functional; forms functional; database functional; consent captured; privacy page published; accessibility reviewed; mobile reviewed; admin secured; analytics reviewed; no private data exposed; GitHub current; Netlify production deploy healthy; rollback tested; contact method working; corrections method working; legal-limits statement present and accurate.

## 21.2 Twenty-four-hour sprint plan (`docs/15-launch/24_HOUR_SPRINT_PLAN.md`)

### Hour 0–2: Governance and Documentation Foundation

Create repository structure; create protocols; create status system; configure H-drive environment rules; define launch and deferred scope.

### Hour 2–5: Research and Legal Architecture

Build source hierarchy; build legal claims register; identify primary authorities; define Arkansas verification requirements; define Hawaii and Montana case-study research.

### Hour 5–8: Content and Information Architecture

Finalize route map; finalize landing-page blueprint; finalize page content matrix; finalize CTA and citation patterns.

### Hour 8–11: UX, Forms, and Data Design

User journeys; mobile behavior; forms; consent; database model; admin scope.

### Hour 11–13: Technical, Security, and Deployment Design

Stack decision; environment model; GitHub model; Netlify model; security and privacy plan; test plan.

### Documentation Gate

No implementation begins until the documentation audit passes.

### Hour 13–17: Core Implementation

Project foundation; design system; global layout; landing page; educational drill-down framework; citation system; responsive navigation.

### Hour 17–20: Forms, Data, and Admin Intake

Database; pledge form; volunteer form; leadership form; town-hall form; basic admin review.

### Hour 20–22: Content Population and Legal Verification

Core content; Arkansas process pages; Hawaii page; Montana page; source library; legal qualifications.

### Hour 22–24: Launch Hardening

Testing; accessibility; mobile; security; link checking; deployment checks; final content review; production launch.

The schedule is an operational target, not permission to publish unverified legal statements or to expand into deferred volunteer-platform features.

---

# 22. Future Volunteer-Management Roadmap (Phases 1–6)

Document: `docs/16-future-expansion/VOLUNTEER_MANAGEMENT_ROADMAP.md`.

### Future Phase 1 — Volunteer Profiles

Login; preferences; county affiliation; skills; availability; training status.

### Future Phase 2 — Team Structure

State leadership; regional leadership; county leadership; city leadership; team assignments; role permissions.

### Future Phase 3 — Events and Training

Town halls; training sessions; attendance; materials; certifications; volunteer hours.

### Future Phase 4 — Field Organizing

Petition circulators; turf; locations; signature goals; quality review; geographic progress.

### Future Phase 5 — Legislative Action Network

Legislator targets; action alerts; call reporting; meeting tracking; district coordination; rapid response.

### Future Phase 6 — Referendum Readiness

Network activation; county goals; petition logistics; volunteer deployment; legal deadlines; signature verification workflow.

These phases are documented for compatibility but not built during the initial launch.

---

# 23. ADR List 001–015

All material choices receive an Architecture Decision Record under `docs/17-decisions/`. Status vocabulary: Proposed; Under Review; Accepted; Superseded; Rejected; Deferred.

| ID | Title | Phase -1 posture |
|---|---|---|
| ADR-001 | H-drive-only workspace | Accepted — Steve directed |
| ADR-002 | GitHub and Netlify deployment model | Accepted (high-level) — repository and site identifiers pending Steve |
| ADR-003 | Application framework | Proposed (recommended direction: Next.js / TypeScript) |
| ADR-004 | Database provider | Proposed (PostgreSQL family; exact provider undecided) |
| ADR-005 | Data-access layer | Proposed (Prisma or equivalent typed layer) |
| ADR-006 | Authentication provider | Proposed |
| ADR-007 | Form architecture | Proposed |
| ADR-008 | Email provider | Deferred until required for launch notifications |
| ADR-009 | Text-message posture | Deferred / Proposed — consent-first; provider undecided |
| ADR-010 | Analytics provider | Proposed — privacy-preserving posture |
| ADR-011 | Citation model | Proposed |
| ADR-012 | Administrative scope | Proposed — intake-and-review console |
| ADR-013 | Public county data | Proposed — aggregated only |
| ADR-014 | Privacy and consent model | Proposed |
| ADR-015 | Future volunteer compatibility | Proposed — reserved schema space; not built at launch |

ADR template fields include: ID; title; status; date; decision owner; context; decision; alternatives; consequences; risks; security implications; privacy implications; accessibility implications; migration implications; reversal plan; related documents.

---

# 24. Required Pre-Code Audits

Reserved under `docs/18-audits/`:

| Audit | Purpose |
|---|---|
| Documentation completeness | Full Markdown blueprint present and coherent |
| Legal research readiness | Claims register, source tiers, Arkansas/Hawaii/Montana readiness |
| Content coverage | Matrix coverage for all launch routes and landing sections |
| Route and navigation | Site map and nav model match content |
| Form and consent | Forms 1–6 and non-preselected consent complete |
| Data model | Person-centric model and future compatibility |
| Security and privacy | Threat model and public/private boundary |
| Accessibility planning | WCAG 2.2 AA plan complete |
| Deployment readiness | GitHub→Netlify path documented |
| H-drive compliance | Project paths remain under `H:\citizens` |
| Scope control | Deferred features not sneaking into launch |
| Launch readiness | Final go/no-go evidence |

The final documentation audit must return:

```text
DOCUMENTATION GATE: PASS
IMPLEMENTATION: AUTHORIZED
```

Until then:

```text
DOCUMENTATION GATE: CLOSED
IMPLEMENTATION: NOT AUTHORIZED
```

---

# 25. Project Status System

## 25.1 `PROJECT_STATUS.md`

Must contain: current phase; current slice; documentation completion; research completion; content completion; design completion; implementation completion; testing completion; deployment readiness; legal-review status; blockers; last commit; last deploy; next action; GitHub and Netlify status reported truthfully.

## 25.2 Required progress bars

```text
Governance               [----------]   0%
Research                 [----------]   0%
Legal verification       [----------]   0%
Content architecture     [----------]   0%
UX architecture          [----------]   0%
Visual design            [----------]   0%
Data architecture        [----------]   0%
Forms                    [----------]   0%
Admin planning           [----------]   0%
Technical architecture   [----------]   0%
Security and privacy     [----------]   0%
Accessibility            [----------]   0%
Testing                  [----------]   0%
Deployment               [----------]   0%
Implementation           [----------]   0%
Launch readiness         [----------]   0%
```

Burt updates these after every interaction using evidence. Do not inflate percentages.

## 25.3 Machine-readable companions

`.project/BUILD_STATE.json`, `.project/DOCUMENTATION_GATE.json`, and `.project/PROJECT_MANIFEST.json` mirror gate and phase status for scripts and audits.

---

# 26. Controlled Phases −1 Through 13

| Phase | Name | Intent |
|---|---|---|
| **−1** | Governance and Workspace Control | H-drive-only rules, Ernie–Burt–Steve protocol, Git/deployment protocols, documentation gate, scope boundaries |
| **0** | Master Documentation Foundation | Entire Markdown structure, indexes, status system, decision register, audit framework, master plan depth |
| **1** | Research and Legal Foundation | Source system, claims register, *Citizens United*, Arkansas, Hawaii, Montana |
| **2** | Content and Messaging Architecture | Every page, section, message, citation requirement, action, legal qualification |
| **3** | UX and Design Architecture | Mobile-first journeys, wireframes, components, design system, accessibility behavior, trust patterns |
| **4** | Data, Forms, Privacy, and Admin Architecture | Database, forms, consent, administrative intake, security, future volunteer compatibility |
| **5** | Technical and Deployment Architecture | Framework, dependencies, environments, GitHub, Netlify, testing, deployment controls |
| **6** | Documentation Gate Audit | Audit full Markdown blueprint; implementation remains prohibited until PASS |
| **7** | Application Foundation | Create technical project only after authorization |
| **8** | Public Experience | Landing page, educational pages, state case studies, Arkansas process, research library, county network |
| **9** | Organizing Intake | Pledge, volunteer, leadership, town-hall, legislative-action forms |
| **10** | Administrative Intake | Secure basic record review, filtering, county coverage, exports |
| **11** | Verification and Hardening | Content, legal, accessibility, security, mobile, performance, deployment testing |
| **12** | Production Launch | Deploy, verify, document, freeze launch baseline |
| **13** | Post-Launch Observation | Errors, feedback, form completion, future priorities—without immediately expanding into the full volunteer platform |

---

# 27. Documentation Gate Banners

Every governing document, handoff, and status surface must carry a visible gate banner until PASS.

### Closed state (current)

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

### Pass state (only after documented audit and Steve authorization)

```text
DOCUMENTATION GATE: PASS
IMPLEMENTATION: AUTHORIZED
```

### Placement rules

- Top of `MASTER_BUILD_PLAN.md`, `START_HERE.md`, `README.md`, and `PROJECT_STATUS.md`
- Top or footer of binding governance documents under `docs/00-governance/`
- Section READMEs under `docs/` until the gate opens
- Machine-readable mirror in `.project/DOCUMENTATION_GATE.json` (`closed` until PASS)

Burt must not flip banners to PASS without the audit package and Steve’s authorization recorded in-repository.

---

# 28. First Authorized Action and Next Slice

## 28.1 First authorized action

The first Cursor instruction authorized for this repository was:

```text
CITIZENS-PHASE-NEGATIVE-1-GOVERNANCE-AND-H-DRIVE-CONTROL-1.0
```

That slice establishes `H:\citizens`; H-drive-only runtime and cache rules; governance documents; Ernie–Burt–Steve protocol; Git and deployment protocols; documentation gate; scope boundaries; Cursor return format; project status and progress bars; Git initialization or safe recognition under `H:\citizens`; preparation for GitHub connection; avoidance of all site implementation; commit and push when remote available; truthful report of Steve account-level setup items.

## 28.2 Next slice

```text
CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0
```

Phase 0 deepens the documentation foundation (vision, research plans, content architecture indexes, UX/design placeholders as substantive plans, data/forms/admin outlines, technical/security/accessibility/testing/deployment plans, launch planning, future expansion, ADRs, audits, handoffs) without authorizing application code.

## 28.3 Standing prohibition

```text
No application code is authorized before the documentation gate passes.
```

This master plan provides a controlled path from idea to launch without allowing a 24-hour sprint to become an unstructured rush. Documentation precedes components, routes, schemas, and configuration files for the production site.

---

## Document control

| Item | Value |
|---|---|
| Document | `MASTER_BUILD_PLAN.md` |
| Role | Governing outline |
| Binding protocols | `docs/00-governance/` |
| Live status | `PROJECT_STATUS.md` |
| Decisions | `docs/17-decisions/` |
| Audits | `docs/18-audits/` |
| Handoffs | `docs/19-handoffs/` |

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

```text
NEXT: CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0
```
