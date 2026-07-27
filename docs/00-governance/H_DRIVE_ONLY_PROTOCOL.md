# H-Drive-Only Protocol

**Project:** Citizens  
**Approved root:** `H:\citizens`  
**Document status:** Binding  
**Related ADR:** `docs/17-decisions/ADR-001-project-root-and-h-drive-only.md`  

---

## Rule

Every project artifact must remain under:

```text
H:\citizens
```

Nothing associated with this project may intentionally write to:

```text
C:\
```

## Covered artifact types

- Source code
- Documentation
- Temporary files
- Node modules
- Package caches
- Build artifacts
- Framework caches
- Netlify files
- Test output
- Browser automation files
- Logs
- Database files
- Generated reports
- Downloaded research
- Git metadata
- Cursor scratch files created for the project

## Environment-variable strategy

Burt must configure project-local or H-drive locations for:

| Concern | Project location |
|---|---|
| TEMP / TMP / TMPDIR | `H:\citizens\temp` |
| npm cache | `H:\citizens\cache\npm` |
| pnpm store | `H:\citizens\cache\pnpm` |
| yarn cache | `H:\citizens\cache\yarn` |
| Netlify state | `H:\citizens\cache\netlify` |
| Playwright browsers | `H:\citizens\cache\playwright` |
| Next.js / framework caches | `H:\citizens\cache\next` (and related under `cache\`) |
| Test caches / reports | `H:\citizens\cache\` / `H:\citizens\reports\` |
| Logs | `H:\citizens\logs` |

## Repeatable wrapper

Before ordinary project commands, Burt must activate:

```text
H:\citizens\scripts\h-drive-env.ps1
```

Or run commands through:

```text
H:\citizens\scripts\run-with-h-drive.ps1 <command>
```

## Validation

Burt must run:

```text
H:\citizens\scripts\validate-h-drive.ps1
```

The script writes:

```text
H:\citizens\reports\h-drive-compliance.md
```

Every interaction return must include an H-drive compliance result.

## Failure response

If validation fails:

1. Stop nonessential work that depends on the broken environment.
2. Remediate path configuration.
3. Re-run validation.
4. Do not push knowingly broken production work.
5. Report the specific blocker in the structured return.

## Known limitations

Some host tools (operating system, IDE, antivirus, or global runtimes installed outside this project) may write outside `H:\citizens` beyond Burt’s control. Burt must:

- Never intentionally configure project tooling to use `C:\` caches or temp paths.
- Prefer project-local configuration whenever a tool supports it.
- Document unavoidable host-level exceptions in the compliance report.

## Compliance report contents

Minimum fields:

- Status (PASS / FAIL)
- Timestamp
- Project root
- Working directory
- Key environment path values
- Failures list (if any)
