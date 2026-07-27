# Git and Deployment Protocol

**Project:** Citizens  
**Document status:** Binding  
**Related ADR:** `docs/17-decisions/ADR-013-git-and-netlify-deployment.md` (placeholder until Phase 5 detail)  

---

## Deployment authority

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

Normal deployment must **not** depend on local manual Netlify deploy commands.

## Branch strategy (launch baseline)

| Branch | Purpose |
|---|---|
| `main` | Production candidate / production |
| Feature or fix branches | Optional for larger slices; default launch workflow may commit to `main` while documentation gate is closed and early foundation work is underway |

Branch protections and PR requirements will be finalized in Phase 5 / `docs/14-deployment/GITHUB_SETUP.md`. Until then, Burt must still commit cleanly and push only validated work.

## Commit standards

- Commit only approved project changes under `H:\citizens`.
- Never commit secrets (`.env`, credentials, private keys).
- Prefer concise messages focused on why the change exists.
- Update `PROJECT_STATUS.md` and `CHANGELOG.md` in the same interaction when material work lands.
- Do not amend commits unless Steve explicitly authorizes and Git safety rules allow it.

## Push-after-every-interaction rule

At the end of every **successful** Burt interaction:

1. Review changed files.
2. Run required validation.
3. Update project status documentation.
4. Commit all approved project changes.
5. Push the commit to GitHub (when remote is connected).
6. Confirm the remote branch is current.
7. Confirm that the push triggered the connected Netlify deployment (when Netlify is connected).
8. Report the commit hash and deployment status.

No interaction should end with undocumented or uncommitted approved work.

## If validation fails

- Burt must attempt remediation.
- Burt must not push knowingly broken production work.
- Burt must report the specific blocker.
- Documentation-only recovery commits may be made when appropriate.

## Preview versus production

| Context | Behavior |
|---|---|
| Pull request / non-production branch | Netlify Deploy Preview (when configured) |
| `main` (or designated production branch) | Production deploy (when configured) |

Exact Netlify site settings are defined in `docs/14-deployment/NETLIFY_SETUP.md` (Phase 0/5).

## Rollback rules

1. Prefer revert commits on GitHub so Netlify redeploys a known-good state.
2. Document the rollback reason in `CHANGELOG.md` and `PROJECT_STATUS.md`.
3. Do not rely on undocumented local-only fixes as the production recovery path.

## Failed-deploy response

1. Capture deploy failure evidence (build log summary, commit hash, site name).
2. Remediate in the repository.
3. Re-validate.
4. Commit and push the fix.
5. Confirm the new deploy.
6. Report status in the structured return.

## Deployment evidence required in every return

See `docs/14-deployment/DEPLOYMENT_RETURN_FORMAT.md`.

Minimum deploy-related fields:

- Commit message
- Commit hash
- GitHub push status
- Netlify deploy status
- Deployment URL (if available)
- Known issues

## Steve actions required for GitHub / Netlify

Burt prepares the repository and documentation. Steve must:

1. Create or connect the GitHub repository when requested.
2. Create or connect the Netlify site when requested.
3. Provide any account tokens that cannot be generated locally.

Until those connections exist, Burt initializes Git locally, commits, and reports “remote not connected” / “Netlify not connected” clearly.
