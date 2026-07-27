# Failure and Recovery Protocol

**Project:** Citizens / Citizens United Arkansas Initiative
**Document status:** Binding
**Canonical root:** `H:\citizens`
**Related:** `H_DRIVE_ONLY_PROTOCOL.md`, `GIT_AND_DEPLOYMENT_PROTOCOL.md`, `CURSOR_RETURN_PROTOCOL.md`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Purpose

When something goes wrong, Burt preserves work safely, remediates within authority, and reports truthfully in the BUILD RETURN format. Panic cleanup, silent scope changes, and unrelated `C:\` file surgery are forbidden.

## Universal recovery rules

1. **Preserve first.** Prefer copy, commit, or quarantine under `H:\citizens` over destructive repair.
2. **Tell the truth.** Partial, failed, or blocked work must be labeled accurately.
3. **No unrelated C-drive alteration.**

```text
No script may delete, move, or alter unrelated C-drive files.
The protocol prevents new project writes; it does not authorize system cleanup.
```

4. **Do not open the documentation gate** as a recovery shortcut.
5. **Do not force-push or rewrite history** without Steve’s explicit approval.
6. **Steve is not the terminal operator.** Ask Steve only for unavoidable account-level actions.

---

## Failure responses

### H drive unavailable

**Symptoms:** `H:\` missing, inaccessible, or `H:\citizens` cannot be created/read.

**Response:**

1. Stop project writes.
2. Do not fall back to `C:\Users\...`, Desktop, Downloads, or system temp as a new project root.
3. Report blocker: H drive unavailable.
4. Steve action may be required to restore the H: volume or remount—account/environment level only.

### Root occupied by unrelated project

**Symptoms:** `H:\citizens` contains another product’s application tree or conflicting identity.

**Response:**

1. Do not delete the unrelated project.
2. Record findings in the preflight audit / `PROJECT_STATUS.md`.
3. Pause destructive initialization.
4. Seek Steve’s explicit decision (relocate foreign content, choose alternate root—only if Steve directs—, or proceed with documented coexistence rules).
5. Never silently overwrite foreign work.

### Git conflict

**Symptoms:** merge conflicts, divergent branches, unexpected local changes.

**Response:**

1. Preserve local work (stash only if safe and understood; prefer committing to a clearly named recovery commit under protocol when appropriate).
2. Do not force-push to resolve conflict.
3. Resolve with non-destructive merges/reverts when possible.
4. If conflict requires product judgment, document and wait for Steve/Ernie direction.
5. Report conflict files and chosen resolution path.

### Git push failure

**Symptoms:** authentication failure, rejected non-fast-forward, network error, hook rejection.

**Response:**

1. Keep the local commit.
2. Diagnose without rewriting history.
3. Retry after remediation when safe.
4. If remote rejects because history diverged, do not force-push unless Steve explicitly approves.
5. Report exact error class and whether Steve must reconnect credentials.

### Remote missing

**Symptoms:** no `origin`, or GitHub not connected.

**Response:**

1. Continue local commits per protocol.
2. Report GitHub status accurately: remote missing / not connected.
3. Steve may be asked to create or connect the GitHub repository.
4. Do not invent a remote URL or claim a push succeeded.

### Netlify not connected

**Symptoms:** no site link, no deploy hooks, no dashboard evidence.

**Response:**

1. Do not claim deploy success.
2. Report `Netlify not connected`.
3. Continue GitHub-first workflow locally.
4. Steve may be asked to create or connect Netlify when the slice requires it.
5. Absence of Netlify during Phase -1 is not automatic slice failure if the instruction allows deferred connection.

### Validation failure

**Symptoms:** governance validation, H-drive verification, or later test suites fail.

**Response:**

1. Attempt remediation within slice scope.
2. Do not push knowingly broken production work.
3. Documentation-only recovery commits are allowed when they restore truthful status or fix docs/scripts.
4. Re-run validation.
5. If still failing, stop expansion and report blockers with evidence.

### Accidental C-drive path detection

**Symptoms:** tooling pointing at user profile, AppData, Desktop, Downloads, or system temp for project caches/temp.

**Response:**

1. Stop the offending command path.
2. Enter workspace via `scripts\enter-citizens-workspace.ps1` so process-scoped overrides apply.
3. Re-point caches/temp to project-local paths under `H:\citizens`.
4. Re-run `scripts\verify-h-drive-only.ps1`.
5. Document exceptions that are unavoidable host/IDE behavior—without “cleaning” unrelated `C:\` trees.

### Corrupt JSON

**Symptoms:** invalid `.project\*.json` or other machine-readable project files.

**Response:**

1. Preserve the corrupt file (copy to `temp\` or `reports\` with a timestamped name) before repair.
2. Restore from last known-good commit when available.
3. If repairing by hand, validate JSON syntax before commit.
4. Do not delete evidence of corruption until a good copy exists.
5. Report which file failed and how it was restored.

### Missing documentation

**Symptoms:** required governance or blueprint file absent for the current phase.

**Response:**

1. Do not invent application code to “make up for” missing docs.
2. Create or restore the missing documentation if the current slice authorizes it.
3. If missing docs are outside the slice, report blocker and recommend the correct next slice.
4. Keep the documentation gate closed until audits pass under proper authority.

### Interrupted interaction

**Symptoms:** session cut off mid-write, mid-commit, or mid-validation.

**Response:**

1. On resume, inventory filesystem and Git state before new edits.
2. Complete or safely reverse partial changes; prefer completing authorized work.
3. Validate and commit recovered state.
4. Report interruption and recovery in BUILD RETURN sections 2, 14, and 15.

### Partial changes

**Symptoms:** some files written, acceptance criteria incomplete.

**Response:**

1. Label status `PARTIAL` or `FAILED` as appropriate—never `COMPLETE`.
2. Preserve partial artifacts under `H:\citizens`.
3. Update `PROJECT_STATUS.md` and handoff to reflect incomplete work.
4. Commit recovery/documentation state when it improves auditability.
5. Recommend the next slice needed to finish cleanly.

---

## Reporting

Every failure or recovery path ends in a truthful BUILD RETURN (`CURSOR_RETURN_PROTOCOL.md`), including blockers, risks, Git/Netlify honesty, and Steve action only when account-level action is unavoidable.

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
