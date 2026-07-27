# Git and Deployment Protocol

**Project:** Citizens / Citizens United Arkansas Initiative
**Document status:** Binding
**Canonical root:** `H:\citizens`
**Related:** `CURSOR_RETURN_PROTOCOL.md`, `FAILURE_AND_RECOVERY_PROTOCOL.md`, `docs/14-deployment/`

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Purpose

GitHub is the canonical remote. Netlify deploys from GitHub. Burt validates, commits, and pushes after every successful interaction. Steve is not asked to run routine Git or deploy commands.

## Canonical deployment path

```text
Burt changes
  → validates
  → commits
  → pushes to GitHub
  → Netlify triggers (when connected)
  → Burt verifies deploy evidence
```

```text
H:\citizens
      ↓
Git commit
      ↓
GitHub repository (canonical remote)
      ↓
Netlify automatic deploy
      ↓
Preview or production deployment
```

Normal deployment must **not** depend on local manual Netlify deploy commands as the primary path.

---

## Branch rules

| Branch | Role |
|---|---|
| `main` | Production branch unless later amended by approved change control |
| Feature / fix branches | Optional for larger slices; early documentation phases may commit to `main` when that matches the active instruction |

---

## Commit and push cadence

After every **successful** Burt interaction:

1. Review changed files under `H:\citizens`.
2. Run required validations for the slice.
3. Update `PROJECT_STATUS.md` / `CHANGELOG.md` when material work landed.
4. Commit all approved project changes.
5. Push to GitHub when the remote exists.
6. Confirm remote branch state.
7. Confirm Netlify trigger/result **only when Netlify is connected**.
8. Report commit hash and deployment status in BUILD RETURN.

No successful interaction should end with undocumented or uncommitted approved work.

---

## Commit message pattern

```text
citizens(<phase>): <concise description>
```

Examples:

```text
citizens(phase--1): establish governance and H-drive controls
citizens(phase-0): create documentation foundation
```

Messages focus on why the change exists and stay concise.

---

## Required validations before commit

Before committing material work, Burt runs the validations required by the active slice and standing protocols. For Phase -1 governance work, that includes governance validation and H-drive verification scripts when present:

- `scripts\validate-governance.ps1`
- `scripts\verify-h-drive-only.ps1`

Later phases add lint, unit/integration/e2e, accessibility, and deploy checks as those requirements are documented and authorized.

### Failed tests / failed validation

1. Attempt remediation within scope.
2. Do **not** push knowingly broken production work.
3. Documentation-only recovery commits may restore truthful status.
4. Report the failure with evidence.

### Failed deploys

1. Capture deploy failure evidence (log summary, commit hash, site identity when known).
2. Remediate in the repository.
3. Re-validate.
4. Commit and push the fix.
5. Verify the new deploy.
6. Report status honestly.

---

## Preview versus production

| Context | Behavior |
|---|---|
| Pull request / non-production branch | Netlify Deploy Preview (when configured) |
| `main` (production branch) | Production deploy (when configured) |

Exact site settings are documented under `docs/14-deployment/` as that planning lands.

---

## Rollback

1. Prefer revert commits on GitHub so Netlify redeploys a known-good state.
2. Document rollback reason in `CHANGELOG.md` and `PROJECT_STATUS.md`.
3. Do not rely on undocumented local-only fixes as the production recovery path.

---

## Secrets and history safety

- **No secrets in Git** (`.env` values, tokens, private keys, credential files).
- **No force push** without Steve’s explicit approval.
- **No destructive history rewrite** without Steve’s explicit approval.
- Do not amend commits except where Steve explicitly authorizes and Git safety rules allow.

---

## Honesty rules for remotes

- If GitHub is not connected, say remote missing / not connected. Keep local commits.
- If Netlify is not connected, say Netlify not connected.
- **Do not falsely report Netlify success before Netlify is connected.**
- Absence of Netlify during early governance slices is reported accurately and is not disguised as deploy success.

---

## Steve account-level actions

Burt prepares the repository and documentation. Steve may be asked to:

1. Create or connect the GitHub repository.
2. Create or connect the Netlify site.
3. Provide account tokens that cannot be generated locally.

Until connected, Burt initializes/uses local Git, commits, and reports remote/deploy status truthfully. Steve is not asked to run routine `git` or Netlify CLI commands.

---

## Footer

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
