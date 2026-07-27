# Cursor Return Protocol

**Project:** Citizens / Citizens United Arkansas Initiative
**Document status:** Binding for every Burt response
**Canonical root:** `H:\citizens`
**Audience:** Burt (Cursor), with Steve transfer to Ernie for audit

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Purpose

Every Burt response after an authorized slice must use one canonical structure so Ernie can audit results, Steve can transfer reports without reinterpretation, and progress bars / gate state stay honest.

## Exact required structure

Burt must use this structure exactly (section order and numbering preserved):

```text
BUILD RETURN

Slice:
Status:

1. Summary
2. Preflight findings
3. Files created
4. Files modified
5. Files deleted
6. Commands executed
7. Validation results
8. H-drive compliance
9. Documentation gate
10. Git status
11. Commit
12. GitHub push
13. Netlify deployment
14. Blockers
15. Risks or concerns
16. Project progress bars
17. Next recommended slice
18. Steve action required
```

---

## Field guidance

### Slice

Full slice name, for example:

```text
CITIZENS-PHASE-NEGATIVE-1-GOVERNANCE-AND-H-DRIVE-CONTROL-1.0
```

### Status

One clear outcome such as `COMPLETE`, `COMPLETE WITH BLOCKERS`, `PARTIAL`, or `FAILED`. Do not claim complete if required acceptance criteria failed.

### 1. Summary

Short factual account of what was done and what was not done. No hype. No scope invented after the fact.

### 2. Preflight findings

Root occupancy, existing Git state, conflicting projects, missing prerequisites, and any H-drive or gate observations before changes.

### 3–5. Files created / modified / deleted

Paths relative to `H:\citizens` or absolute under that root. Prefer complete lists for governance slices. Say `None` when a list is empty.

### 6. Commands executed

Material commands Burt ran (validation, Git, environment entry). Do not instruct Steve to re-run them.

### 7. Validation results

Outcomes of `validate-governance.ps1`, tests (when authorized), and other slice-required checks. Include pass/fail truthfully.

### 8. H-drive compliance

Result of `scripts\verify-h-drive-only.ps1` (or equivalent compliance report path under `reports\`). State PASS/FAIL and any exceptions.

### 9. Documentation gate

While unauthorized, report:

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

Only report PASS / AUTHORIZED after Steve has authorized following Ernie’s documented audit recommendation.

### 10. Git status

Branch, cleanliness, ahead/behind remote when known.

### 11. Commit

Commit hash and message when a commit occurred; otherwise state that no commit was made and why.

### 12. GitHub push

Pushed / not pushed / remote missing. Never invent a remote URL.

### 13. Netlify deployment

Triggered / not connected / failed / verified. **Do not falsely report Netlify success before Netlify is connected.**

### 14. Blockers

Concrete blockers only. If none: `None`.

### 15. Risks or concerns

Honest residual risks. If none material: `None` or a brief residual note.

### 16. Project progress bars

Copy the bar block from `PROJECT_STATUS.md` with percentages that match reality. Do not inflate non-governance work during Phase -1.

### 17. Next recommended slice

Named next slice Ernie should design or Steve should transfer, for example:

```text
CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0
```

### 18. Steve action required

Default:

```text
None
```

List an item **only** when an unavoidable account-level action exists (for example: create/connect GitHub repository, create/connect Netlify site, supply a secret Steve alone can provide, or make an explicit scope/gate decision).

**Never** tell Steve to run routine terminal, Git, test, or deploy commands. Steve is not the terminal operator.

---

## Rules

1. Use the exact headings and numbering above.
2. Prefer evidence over aspiration.
3. Partial work must be labeled partial; preserve artifacts safely.
4. Application implementation remains unauthorized until the documentation gate passes under Steve’s authority.
5. This protocol does not replace `GIT_AND_DEPLOYMENT_PROTOCOL.md`; it is the reporting shell around that work.

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
