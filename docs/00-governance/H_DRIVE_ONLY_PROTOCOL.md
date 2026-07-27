# H-Drive-Only Protocol

**Project:** Citizens / Citizens United Arkansas Initiative
**Document status:** Binding and enforceable
**Canonical root:** `H:\citizens`
**Related ADR:** `docs/17-decisions/` (H-drive-only workspace)
**Related scripts:** `scripts\enter-citizens-workspace.ps1`, `scripts\verify-h-drive-only.ps1`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Purpose

Keep every intentional Citizens artifact under one controllable root so temp files, caches, dependencies, logs, research, and build outputs do not scatter onto `C:\`. This protocol prevents **new project writes** outside the canonical root. It does **not** authorize system cleanup.

## Hard statements

```text
No script may delete, move, or alter unrelated C-drive files.
The protocol prevents new project writes; it does not authorize system cleanup.
```

---

## Canonical root

```text
H:\citizens
```

All intentional project artifacts belong under this root, including documentation, scripts, reports, research staging, Git metadata for this repo, caches, temp, logs, and—only after authorization—application sources and build outputs.

## Forbidden locations for project work

Burt must not intentionally place Citizens project artifacts in:

- `C:\` (any path) as a project root or cache/temp target
- User profile project folders (for example under `C:\Users\<user>\` project copies)
- `AppData` project caches configured by Burt for this work
- Desktop
- Downloads
- System temp directories for project work (`C:\Windows\Temp`, user temp when used as the project TEMP without override)

Host/IDE/OS processes may still write outside H: beyond Burt’s control. Those cases are **exceptions to document**, not permission to relocate the project.

---

## Environment-variable strategy

Before ordinary project tooling commands, Burt activates process-scoped overrides so child processes inherit project-local paths.

**Entry script:**

```text
H:\citizens\scripts\enter-citizens-workspace.ps1
```

Expected process-scoped concerns and project-local destinations:

| Concern | Project-local path |
|---|---|
| Working directory | `H:\citizens` |
| TEMP | `H:\citizens\temp` |
| TMP | `H:\citizens\temp` |
| TMPDIR | `H:\citizens\temp` |
| npm cache | `H:\citizens\cache\npm` |
| pnpm store | `H:\citizens\cache\pnpm` |
| yarn cache | `H:\citizens\cache\yarn` |
| Playwright browsers / cache | `H:\citizens\cache\playwright` |
| Netlify local state (where configurable) | `H:\citizens\cache\netlify` |
| Test caches | `H:\citizens\cache\test` |
| Framework caches (when used later) | under `H:\citizens\cache\` |
| Logs | `H:\citizens\logs` |
| Reports | `H:\citizens\reports` |

Overrides are **process-scoped** via the entry script (and wrappers that call it). They are not a license to permanently reconfigure the entire machine or to purge unrelated user caches on `C:\`.

---

## Project-local path expectations

### Temp

```text
H:\citizens\temp
```

Use for transient files created by project scripts and tooling during Citizens work.

### Caches

```text
H:\citizens\cache\npm
H:\citizens\cache\pnpm
H:\citizens\cache\yarn
H:\citizens\cache\netlify
H:\citizens\cache\playwright
H:\citizens\cache\test
```

### Logs

```text
H:\citizens\logs
```

### Build outputs (when implementation is authorized)

Build, dist, and framework output directories must live under `H:\citizens` (for example project-local `dist`, `.next`, or agreed build folders inside the repo). Creating those application trees remains **unauthorized** while the documentation gate is closed.

---

## Audit via `verify-h-drive-only.ps1`

Burt runs:

```text
H:\citizens\scripts\verify-h-drive-only.ps1
```

The verifier confirms workspace entry expectations and records compliance evidence under `H:\citizens\reports\` (including Phase -1 compliance reports and ongoing H-drive compliance reports).

Every BUILD RETURN must include an H-drive compliance result (PASS/FAIL and exceptions).

Minimum compliance evidence fields:

- Status (PASS / FAIL)
- Timestamp
- Project root
- Working directory
- Key environment path values (TEMP/TMP/caches as applicable)
- Failures list (if any)
- Documented unavoidable host/IDE exceptions (if any)

---

## Failure behavior

If H-drive verification fails or accidental `C:\` project paths are detected:

1. Stop nonessential commands that depend on the broken environment.
2. Re-enter via `enter-citizens-workspace.ps1`.
3. Correct project-local path configuration.
4. Re-run `verify-h-drive-only.ps1`.
5. Do **not** delete, move, or alter unrelated `C:\` files to “clean up.”
6. Do not push knowingly broken production work.
7. Report the blocker truthfully per `FAILURE_AND_RECOVERY_PROTOCOL.md` and `CURSOR_RETURN_PROTOCOL.md`.

If `H:\` itself is unavailable, stop and report; do not relocate the project root to `C:\`.

---

## Allowed vs forbidden remediation

| Allowed | Forbidden |
|---|---|
| Point Citizens tooling at `H:\citizens\...` | Deleting unrelated `C:\` caches or profile folders |
| Creating missing project folders under H: | Moving foreign projects without Steve’s decision |
| Documenting unavoidable IDE/OS writes | Treating cleanup of the PC as in-scope |
| Fixing scripts that wrongly set TEMP to system paths | Silent continuation after FAIL |

---

## Relationship to Phase -1

During Phase -1, H-drive controls and compliance reporting are required. Application directories remain unauthorized. Success means governance and workspace controls live on H:; it does not mean scrubbing the rest of the machine.

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
