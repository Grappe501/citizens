# Source of Truth Hierarchy

**Project:** Citizens / Citizens United Arkansas Initiative
**Document status:** Binding
**Canonical root:** `H:\citizens`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Purpose

When documents, chat messages, code, or reports disagree, Burt, Ernie, and Steve resolve conflict by this ranked authority order—not by convenience, recency of an AI reply alone, or local code drift.

## Authority order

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

Higher numbers yield to lower numbers when conflict cannot be reconciled by reading both in good faith.

---

## How to apply each level

### 1. Explicit current instruction from Steve

Steve’s explicit current decision controls scope, gate authorization, credentials, and disputed calls. Prefer instructions Steve transfers into the active Burt thread and that are then recorded in the repository when durable.

### 2. Current comprehensive Ernie build instruction

The named slice currently in force (for example `CITIZENS-PHASE-NEGATIVE-1-GOVERNANCE-AND-H-DRIVE-CONTROL-1.0`) defines authorized work for that interaction. Burt must not freelance beyond it.

### 3. `START_HERE.md`

Canonical orientation for humans and AIs: phase, root, gate, reading order, prohibited actions, next slice.

### 4. `MASTER_BUILD_PLAN.md`

Governing blueprint for phases, documentation architecture, launch intent, and deferred roadmap.

### 5. `PROJECT_STATUS.md`

Live dashboard for phase, blockers, remotes, and progress bars. Status must track reality; it does not invent new product authority.

### 6. Governance documents

Everything under `docs/00-governance/`, including this hierarchy, the documentation gate, H-drive rules, Git/deploy protocol, scope boundaries, and definition of done.

### 7. Approved ADRs

Accepted decisions under `docs/17-decisions/`. Proposed or Deferred ADRs do not authorize implementation by themselves.

### 8. Current thread handoff

`docs/19-handoffs/CURRENT_THREAD_HANDOFF.md` carries continuity between interactions. It must not contradict higher sources without documenting the conflict and awaiting resolution.

### 9. Phase-specific plans

Plans under phase folders and specialized docs (content, UX, data, deployment planning). Useful detail; subordinate to charter, gate, and current instruction.

### 10. Implementation code after authorization

Only after the documentation gate passes and Steve authorizes implementation. Code never overrides governance. If code and docs disagree, fix the unauthorized drift or update docs through change control—do not treat code as silent policy.

---

## Binding rules

1. **Newer explicit decision overrides older plan.** Steve’s newer written decision beats an older master-plan paragraph; Burt must update repository docs to match.
2. **Conflicts must be documented.** Record conflicts in `PROJECT_STATUS.md` and the current handoff; pause irreversible work when unsafe.
3. **Silence is not permission to expand scope.** No reply, no objection, or “seems useful” is not authorization.
4. **Implementation does not override governance.** Shipping code cannot redefine the gate, H-drive rule, or launch exclusions.
5. **Generated reports do not override approved source documents.** Files under `reports/` are evidence and audit artifacts; they do not replace charter, scope, or ADRs.
6. **No single AI response becomes permanent authority until written into the repository.** Chat guidance becomes durable only when captured in approved project documents or an authorized commit that updates those documents.

---

## Practical conflict examples

| Situation | Resolution |
|---|---|
| Ernie slice conflicts with older master-plan detail | Follow current Ernie instruction if Steve transferred it; document; update plan in a later authorized edit |
| Burt finds code that expands deferred scope | Do not extend it; report; await Steve decision |
| Report says gate PASS but gate docs say CLOSED | Treat gate as CLOSED until Steve authorizes after Ernie audit |
| Handoff omits a blocker known in `PROJECT_STATUS.md` | Prefer `PROJECT_STATUS.md`; fix handoff |

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
