# Phase 1A H-Drive Compliance Report

- **Status:** PASS
- **Checked:** 2026-07-27 16:40:25 -05:00
- **Canonical root:** H:\citizens
- **Working directory:** H:\citizens
- **Audit scope:** Project-controlled files, scripts, configuration, and explicitly configured caches.

## Environment paths (process)

| Variable | Value |
|---|---|
| TEMP | H:\citizens\temp |
| TMP | H:\citizens\temp |
| TMPDIR | H:\citizens\temp |
| npm_config_cache | H:\citizens\cache\npm |
| PNPM_STORE_PATH | H:\citizens\cache\pnpm |
| YARN_CACHE_FOLDER | H:\citizens\cache\yarn |
| NETLIFY_HOME | H:\citizens\cache\netlify |
| PLAYWRIGHT_BROWSERS_PATH | H:\citizens\cache\playwright |
| CITIZENS_TEST_CACHE | H:\citizens\cache\test |

## Failures

- None

## Warnings

- Possible C:\\ configuration references in project files (review): 3

## Limitation statement

This report does **not** claim that Windows, Cursor, Git, or unrelated installed software never touch `C:\`.
It verifies project-controlled configuration only.

