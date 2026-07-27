# Change Control Protocol

**Project:** Citizens / Citizens United Arkansas Initiative
**Document status:** Binding
**Canonical root:** `H:\citizens`
**Related:** `SCOPE_BOUNDARIES.md`, `SOURCE_OF_TRUTH_HIERARCHY.md`, `DOCUMENTATION_GATE.md`, `docs/17-decisions/`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Purpose

This protocol controls how work changes after a slice is authorized. It prevents silent expansion, keeps deferred features deferred, and ensures material decisions leave an auditable trail in the repository.

## Authority

| Role | Change-control duty |
|---|---|
| **Steve** | Final authority on scope, claims, launch decisions, credentials, and gate authorization |
| **Ernie** | Recommends scope changes, architecture choices, and gate outcomes; designs the next authorized slice |
| **Burt** | Implements **only** authorized changes; records ADRs when material; never self-authorizes scope or implementation |

Silence from Steve or Ernie is **not** permission to expand scope.

---

## Change categories

### 1. Scope-change requests

A scope-change request is any proposal to add, remove, or materially reshape launch or deferred work.

**Required steps:**

1. Burt or Ernie records the proposal in `PROJECT_STATUS.md` and, when material, under `docs/16-future-expansion/` or `docs/17-decisions/`.
2. Ernie recommends accept, defer, or reject with rationale.
3. Steve issues an explicit written decision (in-repo or via an instruction Steve transfers into the thread that Burt then writes into the repo).
4. Burt updates `SCOPE_BOUNDARIES.md`, `MASTER_BUILD_PLAN.md` (as needed), `PROJECT_STATUS.md`, and related ADRs before implementing the new scope.

**Not allowed:** Adding deferred volunteer-platform features “because there is time,” inventing new product surfaces mid-slice, or treating chat enthusiasm as approval.

### 2. Architecture decisions

Material technical or product architecture choices require an Architecture Decision Record (ADR) under `docs/17-decisions/`.

**Material** includes (non-exhaustive): workspace root policy; GitHub/Netlify model; application framework; database provider; data-access layer; authentication; form architecture; email/SMS posture; analytics; citation model; admin scope; public county data rules; privacy/consent model; future volunteer compatibility.

**Process:**

1. Create or update an ADR using `ADR_TEMPLATE.md`.
2. Set status (`Proposed`, `Under Review`, `Accepted`, `Superseded`, `Rejected`, or `Deferred`).
3. Update `ADR_INDEX.md`.
4. Implement only after the decision is Accepted (or explicitly authorized for documentation-only exploration while Proposed).

Burt records ADRs when material changes land; Ernie may draft ADR content in instructions; Steve remains final authority on acceptance when disputed.

### 3. Legal-content corrections

Corrections to legal claims, procedural descriptions, citations, or message guardrails are high priority and may interrupt ordinary sequencing.

**Required steps:**

1. Stop publishing or implementing the contested claim path if live or about to ship.
2. Record the issue in the legal claims register / research notes and `PROJECT_STATUS.md`.
3. Prefer primary or authoritative sources; qualify uncertain Arkansas procedure.
4. Ernie recommends corrected language; Steve approves material public claims before release.
5. Burt applies the correction to documentation (and later to authorized application content) and cites sources.

**Hard rule:** Do not state that Arkansas can directly nullify or overturn a U.S. Supreme Court decision.

### 4. Emergency fixes

Emergency fixes address safety, privacy exposure, security defects, broken production deploys, or corruption that blocks truthful status reporting.

**Allowed under emergency discipline:**

- Preserve work; do not destroy evidence.
- Remediate the narrow defect.
- Validate, commit, and push when remote exists.
- Report truthfully in the BUILD RETURN format.

**Still forbidden without Steve authorization:**

- Scope expansion disguised as a fix
- Force push or history rewrite
- Deleting unrelated `C:\` files
- Opening the documentation gate
- Shipping deferred features

### 5. Documentation updates

Documentation may be updated within an authorized slice when the slice calls for it, or when correcting factual/status drift.

**Expectations:**

- Keep gate banners accurate while the gate is closed.
- Update indexes, handoffs, and progress bars to match reality (never inflate).
- Prefer repository documents over chat memory.
- Generated reports do not override approved source documents.

---

## Approval expectations

| Change type | Ernie | Steve | Burt |
|---|---|---|---|
| In-slice work already named in current instruction | Designs / audits | Transfers instruction | Executes |
| New launch feature | Recommends | Must approve | Waits; then implements |
| Move deferred → launch | Recommends | Must approve in writing | Updates boundaries first |
| ADR accept/reject (material) | Recommends | Final if contested | Records and follows |
| Legal claim for public release | Recommends wording/sources | Approves material claims | Applies approved text |
| Documentation gate PASS | Recommends after audit | Alone may authorize | Must not self-authorize |
| Force push / history rewrite | May advise against | Explicit approval required | Never without approval |

---

## Recording deferred features

Deferred features are **not** forgotten and **not** built.

1. List them in `SCOPE_BOUNDARIES.md` under Deferred scope.
2. Capture architectural hooks in `docs/07-data/FUTURE_COMPATIBILITY.md` and `docs/16-future-expansion/` when those docs exist.
3. Prefer ADR status `Deferred` when a vendor/tool choice is intentionally postponed.
4. Log new ideas discovered mid-build in future-expansion notes or `PROJECT_STATUS.md`, not in implementation directories.

During the 24-hour launch sprint, Burt and Ernie must not implement deferred features without Steve’s explicit written scope change.

---

## Preventing silent expansion

Silent expansion is any unauthorized increase in product surface, technical stack, research claims, or operational scope.

**Controls:**

1. **Named slices only** — Burt executes the current comprehensive Ernie instruction (as transferred by Steve), not invents parallel workstreams.
2. **Source-of-truth hierarchy** — Newer explicit Steve decisions override older plans; silence does not.
3. **Gate closed** — Application implementation remains unauthorized until Steve authorizes after Ernie’s documented audit recommendation.
4. **Boundary documents** — Launch / deferred / prohibited lists in `SCOPE_BOUNDARIES.md` are binding.
5. **ADR trail** — Material choices leave records; chat alone is not permanent authority until written into the repository.
6. **BUILD RETURN honesty** — Burt reports blockers and scope pressure instead of absorbing them into the slice.
7. **No “while we’re here” builds** — Extra polish that creates new routes, forms, integrations, or platforms requires authorization.

---

## Conflict and pause rule

If instructions conflict:

1. Burt pauses risky or irreversible work.
2. Documents the conflict in `PROJECT_STATUS.md` and the current handoff.
3. Applies `SOURCE_OF_TRUTH_HIERARCHY.md`.
4. Waits for Steve’s explicit ruling when hierarchy does not resolve the conflict safely.

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
