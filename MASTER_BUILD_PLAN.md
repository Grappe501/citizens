# CITIZENS UNITED ARKANSAS INITIATIVE

## Master Build Plan and Documentation Architecture

**Project codename:** Citizens  
**Local project root:** `H:\citizens`  
**Primary public purpose:** Educate Arkansas citizens about *Citizens United v. Federal Election Commission*, explain lawful state-level responses, build a statewide citizen network, and recruit supporters, volunteers, and local leaders.

**Build partners:**

- **Ernie:** ChatGPT — planning, architecture, research direction, auditing, and Cursor instruction design
- **Burt:** Cursor — file creation, implementation, validation, Git operations, and deployment verification
- **Steve:** Project owner and final authority

**Documentation posture:** Documentation-governed, launch-focused. Before Burt writes a component, route, schema, or configuration file for the production site, the complete site must exist in Markdown as an approved blueprint.

**24-hour launch scope (disciplined):**

- Educational landing page and drill-down library
- Pledge, volunteer, and leadership intake
- Arkansas county coverage
- Admin-ready data architecture
- GitHub-to-Netlify deployment
- Citation and legal-review system
- Mobile-first accessibility
- No full volunteer-management platform yet

The future volunteer-management system is anticipated in the architecture but explicitly deferred.

---

# 1. Nonnegotiable Operating Rules

## 1.1 H-Drive-Only Rule

Every project artifact must remain under `H:\citizens`. Nothing associated with this project may intentionally write to `C:\`.

Burt configures project-local locations for TEMP, TMP, TMPDIR, npm/pnpm/yarn caches, Netlify state, Playwright browsers, framework build caches, test caches, and generated reports.

Repeatable wrapper: `scripts/h-drive-env.ps1` and `scripts/run-with-h-drive.ps1`.  
Protocol: `docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md`.

## 1.2 No Manual Command Burden

Steve is not instructed to run ordinary terminal, Git, package, test, or Netlify commands. Steve’s role is limited to GitHub/Netlify account connection when requested, providing credentials that cannot be securely generated, copying messages between Ernie and Burt, and reviewing results / making decisions.

## 1.3 Documentation Before Implementation

No production implementation may begin until the documentation set has a complete route map, component map, content outline, legal research and citation plan, data model, form definitions, privacy rules, security rules, deployment architecture, testing requirements, accessibility requirements, launch acceptance criteria, and future-expansion boundaries.

Gate: `docs/00-governance/DOCUMENTATION_GATE.md`.

## 1.4 GitHub After Every Interaction

At the end of every successful Burt interaction: review changes, validate, update status docs, commit, push (when remote exists), confirm Netlify trigger (when connected), and report commit hash and deploy status.

## 1.5 Automatic Netlify Deployment

GitHub is the deployment authority. Normal deployment must not depend on local manual Netlify deployment commands.

## 1.6 Legal and Factual Integrity

The site must never claim that Arkansas can directly “overturn” a United States Supreme Court decision through state legislation or a state constitutional amendment.

The site must accurately distinguish among congressional amendment proposals, Article V convention calls, state campaign-finance disclosure measures, state regulation of entities under state authority, public financing approaches, state constitutional provisions, ballot initiatives, referenda against state legislation, nonbinding resolutions or legislative instructions, and organizing pressure on officeholders.

All legal claims must be supported by current primary or authoritative sources.

## 1.7 Launch-Scope Discipline

Launch may collect and classify supporters, pledge signers, volunteers, leadership applicants, town-hall hosts, and legislative action participants, with intake forms, county assignments, status flags, notes, exports, and basic administrative review.

Launch will **not** include volunteer shift scheduling, full relational organizing tools, turf assignment, canvassing routes, phone banking, peer-to-peer texting, advanced training management, internal team messaging, volunteer hour tracking, complex permissions, automated campaign sequences, or full CRM.

---

# 2. Project Success Definition

An Arkansas resident can understand *Citizens United* (meaning, history, holding, non-holdings, consequences), explore source-backed pages, understand lawful Arkansas options and comparative state approaches, learn initiative/referendum procedures, take a pledge, volunteer, apply to lead, commit to contact legislators, express town-hall interest, receive confirmation, and trust privacy handling.

The organizing team can review signups by role, view county coverage, export securely, identify leadership gaps, track consent, preserve data for a future volunteer platform, and add educational pages later without rebuilding the site.

---

# 3. Documentation-First Directory

```text
H:\citizens
├── README.md
├── START_HERE.md
├── MASTER_BUILD_PLAN.md
├── PROJECT_STATUS.md
├── CHANGELOG.md
├── docs/ (00-governance … 19-handoffs)
├── research/
├── scripts/
├── reports/
├── temp/
├── cache/
├── logs/
└── .project/
```

No source-code application directories until the documentation gate authorizes implementation.

---

# 4–23. Detailed documentation map

Authoritative detail for each area lives under `docs/`:

| Area | Location |
|---|---|
| Governance | `docs/00-governance/` |
| Vision and messaging | `docs/01-vision/` |
| Legal and research | `docs/02-research/` + `research/` |
| Content architecture | `docs/03-content/` |
| Information architecture | `docs/04-information-architecture/` |
| User experience | `docs/05-user-experience/` |
| Visual design system | `docs/06-design-system/` |
| Data architecture | `docs/07-data/` |
| Forms | `docs/08-forms/` |
| Admin planning | `docs/09-admin/` |
| Technical architecture | `docs/10-technical-architecture/` |
| Security and privacy | `docs/11-security-privacy/` |
| Accessibility | `docs/12-accessibility/` |
| Testing | `docs/13-testing/` |
| Deployment | `docs/14-deployment/` |
| Launch planning | `docs/15-launch/` |
| Future expansion | `docs/16-future-expansion/` |
| Decision records | `docs/17-decisions/` |
| Audits | `docs/18-audits/` |
| Handoffs | `docs/19-handoffs/` |

### Proposed public routes (launch blueprint)

```text
/
├── /citizens-united/…
├── /arkansas-options/…
├── /states/…
├── /arkansas-process/…
├── /take-action/…
├── /counties/[county-slug]
├── /research/…
├── /about/…
├── /privacy
├── /terms
└── /accessibility
```

### Recommended launch stack direction (decision pending ADRs)

Next.js, TypeScript, PostgreSQL, Prisma or equivalent typed data layer, Netlify, GitHub, server-side form handling, schema-based validation, secure admin authentication. Exact database provider must be decided before implementation without locking to a non-migratable temporary feature.

### Required pre-code audits

Documentation completeness, legal research readiness, content coverage, route/navigation, form/consent, data model, security/privacy, accessibility plan, deployment readiness, H-drive compliance, scope control.

Final audit must return:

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

# 24. Controlled phases

| Phase | Name |
|---|---|
| -1 | Governance and workspace control |
| 0 | Master documentation foundation |
| 1 | Research and legal foundation |
| 2 | Content and messaging architecture |
| 3 | UX and design architecture |
| 4 | Data, forms, privacy, and admin architecture |
| 5 | Technical and deployment architecture |
| 6 | Documentation gate audit |
| 7 | Application foundation (only after gate PASS) |
| 8 | Public experience |
| 9 | Organizing intake |
| 10 | Administrative intake |
| 11 | Verification and hardening |
| 12 | Production launch |
| 13 | Post-launch observation |

---

# 25. First authorized action

Slice: `CITIZENS-PHASE-NEGATIVE-1-GOVERNANCE-AND-H-DRIVE-CONTROL-1.0`

Next slice after Phase -1:

```text
CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0
```

No application code is authorized before the documentation gate passes.

---

## Document control

- This file is the master outline retained in-repo.
- Binding protocols in `docs/00-governance/` control day-to-day operations.
- Live progress is tracked in `PROJECT_STATUS.md`.
- Material choices are recorded under `docs/17-decisions/`.
