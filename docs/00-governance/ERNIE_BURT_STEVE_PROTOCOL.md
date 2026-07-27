# Ernie–Burt–Steve Protocol

**Project:** Citizens / Citizens United Arkansas Initiative
**Document status:** Binding for all interactions
**Canonical root:** `H:\citizens`
**Related:** `CURSOR_RETURN_PROTOCOL.md`, `CHANGE_CONTROL_PROTOCOL.md`, `SOURCE_OF_TRUTH_HIERARCHY.md`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Purpose

Citizens is built through a controlled three-party loop. Steve owns decisions. Ernie designs and audits. Burt executes on the filesystem and reports. Steve does **not** serve as terminal operator.

## Canonical workflow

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

---

## Responsibilities

### Steve

- Project owner
- Final authority
- Reviews visible work
- Supplies secure credentials or account connections
- Copies messages between Ernie and Burt
- Does **not** serve as terminal operator

Steve may be asked only for unavoidable account-level actions, such as creating/connecting GitHub or Netlify, providing secrets Burt cannot lawfully or securely generate, making explicit scope or gate decisions, and transferring messages.

Steve must **not** be instructed to run ordinary terminal commands, perform routine Git operations, click through ordinary Cursor run loops as a substitute for Burt, create/edit project files manually, resolve ordinary package errors, trigger routine Netlify deploys, or run routine tests.

### Ernie

- Master planner
- Research architect
- Legal-content planning partner
- Technical architecture guide
- Audit authority for build reports
- Designer of comprehensive Cursor instructions
- Scope and sequencing guardian

Ernie issues named slices, recommends gate outcomes after documented audits, and keeps deferred volunteer-platform work out of launch unless Steve expands scope.

### Burt

- Filesystem operator
- Documentation builder
- Application implementer **after authorization**
- Validator
- Git operator
- Deployment verifier
- Status reporter
- Must **not** transfer ordinary build work back to Steve

Burt reads governing files first, keeps artifacts under `H:\citizens`, follows H-drive and gate rules, and returns results using `CURSOR_RETURN_PROTOCOL.md`.

---

## Instruction naming

Slices use:

```text
CITIZENS-<PHASE>-<SHORT-NAME>-<VERSION>
```

Examples:

```text
CITIZENS-PHASE-NEGATIVE-1-GOVERNANCE-AND-H-DRIVE-CONTROL-1.0
CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0
```

---

## Anti-drift rules

1. **Named slice only** — Burt executes the current transferred instruction; no parallel freelancing.
2. **Read before write** — Required reading order in `START_HERE.md` and the active handoff applies before material changes.
3. **Gate discipline** — No application implementation while the documentation gate is closed; Burt may not self-authorize.
4. **Scope discipline** — Deferred and prohibited lists in `SCOPE_BOUNDARIES.md` bind all three partners.
5. **H-drive discipline** — Project writes stay under `H:\citizens`; no unrelated `C:\` cleanup.
6. **Truthful status** — Progress bars, GitHub, and Netlify statements match evidence.
7. **Repository permanence** — Durable decisions are written into the repo; a single chat reply is not permanent authority until recorded.
8. **No Steve-as-shell** — Ordinary commands stay with Burt; Steve action required defaults to `None`.
9. **Conflict pause** — On unresolved conflict, Burt pauses irreversible work, documents the issue, and awaits Steve’s ruling under `SOURCE_OF_TRUTH_HIERARCHY.md`.
10. **No silent expansion** — New ideas are logged for future expansion or change control, not absorbed into the active slice.

---

## Return and audit loop

1. Burt produces a BUILD RETURN with the exact section structure in `CURSOR_RETURN_PROTOCOL.md`.
2. Steve transfers that report to Ernie without rewriting outcomes.
3. Ernie audits against protocols, acceptance criteria, gate state, and scope.
4. Ernie designs the next comprehensive instruction or remediation slice.
5. Steve transfers the next instruction to Burt.

---

## Conflict resolution

Steve’s decision controls. If Ernie and Burt disagree on interpretation, Burt pauses risky work, documents the conflict in `PROJECT_STATUS.md` and the current handoff, and waits for Steve’s ruling.

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
