#Requires -Version 5.1
<#
.SYNOPSIS
  Validate that Citizens tooling paths resolve under H:\citizens.
#>

$ErrorActionPreference = "Stop"

$ProjectRoot = "H:\citizens"
$EnvScript   = Join-Path $ProjectRoot "scripts\h-drive-env.ps1"
. $EnvScript

$failures = @()

function Assert-HDrivePath {
  param(
    [string]$Name,
    [string]$PathValue
  )
  if ([string]::IsNullOrWhiteSpace($PathValue)) {
    $script:failures += "$Name is empty"
    return
  }
  if ($PathValue -notmatch '^[Hh]:\\') {
    $script:failures += "$Name is outside H:\ ($PathValue)"
    return
  }
  if ($PathValue -notlike "$ProjectRoot*") {
    $script:failures += "$Name is not under project root ($PathValue)"
  }
}

Assert-HDrivePath -Name "TEMP" -PathValue $env:TEMP
Assert-HDrivePath -Name "TMP" -PathValue $env:TMP
Assert-HDrivePath -Name "TMPDIR" -PathValue $env:TMPDIR
Assert-HDrivePath -Name "npm_config_cache" -PathValue $env:npm_config_cache
Assert-HDrivePath -Name "PNPM_STORE_PATH" -PathValue $env:PNPM_STORE_PATH
Assert-HDrivePath -Name "YARN_CACHE_FOLDER" -PathValue $env:YARN_CACHE_FOLDER
Assert-HDrivePath -Name "NETLIFY_HOME" -PathValue $env:NETLIFY_HOME
Assert-HDrivePath -Name "PLAYWRIGHT_BROWSERS_PATH" -PathValue $env:PLAYWRIGHT_BROWSERS_PATH
Assert-HDrivePath -Name "NEXT_CACHE_DIR" -PathValue $env:NEXT_CACHE_DIR
Assert-HDrivePath -Name "TURBO_CACHE_DIR" -PathValue $env:TURBO_CACHE_DIR

$cwd = (Get-Location).Path
if ($cwd -notlike "$ProjectRoot*") {
  $failures += "Current directory is outside project root ($cwd)"
}

$reportPath = Join-Path $ProjectRoot "reports\h-drive-compliance.md"
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss K"

if ($failures.Count -eq 0) {
  $status = "PASS"
  $body = @"
# H-Drive Compliance Report

- **Status:** PASS
- **Checked:** $timestamp
- **Project root:** $ProjectRoot
- **Working directory:** $cwd

## Environment paths

| Variable | Value |
|---|---|
| TEMP | $($env:TEMP) |
| TMP | $($env:TMP) |
| TMPDIR | $($env:TMPDIR) |
| npm_config_cache | $($env:npm_config_cache) |
| PNPM_STORE_PATH | $($env:PNPM_STORE_PATH) |
| YARN_CACHE_FOLDER | $($env:YARN_CACHE_FOLDER) |
| NETLIFY_HOME | $($env:NETLIFY_HOME) |
| PLAYWRIGHT_BROWSERS_PATH | $($env:PLAYWRIGHT_BROWSERS_PATH) |
| NEXT_CACHE_DIR | $($env:NEXT_CACHE_DIR) |
| TURBO_CACHE_DIR | $($env:TURBO_CACHE_DIR) |

All checked paths resolve under ``H:\citizens``.
"@
  Set-Content -Path $reportPath -Value $body -Encoding UTF8
  Write-Host "H-DRIVE COMPLIANCE: PASS"
  Write-Host "Report written: $reportPath"
  exit 0
}

$status = "FAIL"
$failureList = ($failures | ForEach-Object { "- $_" }) -join "`n"
$body = @"
# H-Drive Compliance Report

- **Status:** FAIL
- **Checked:** $timestamp
- **Project root:** $ProjectRoot
- **Working directory:** $cwd

## Failures

$failureList

Burt must remediate before continuing ordinary project operations.
"@
Set-Content -Path $reportPath -Value $body -Encoding UTF8
Write-Host "H-DRIVE COMPLIANCE: FAIL"
Write-Host $failureList
exit 1
