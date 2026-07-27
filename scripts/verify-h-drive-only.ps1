#Requires -Version 5.1
<#
.SYNOPSIS
  Verify project-controlled H-drive-only configuration for Citizens.
#>

$ErrorActionPreference = "Stop"

$CanonicalRoot = "H:\citizens"
$failures = New-Object System.Collections.Generic.List[string]
$warnings = New-Object System.Collections.Generic.List[string]

function Add-Fail([string]$Message) { $failures.Add($Message) | Out-Null }
function Add-Warn([string]$Message) { $warnings.Add($Message) | Out-Null }

if (-not (Test-Path -LiteralPath $CanonicalRoot)) {
  Write-Host "FAIL: canonical root missing: $CanonicalRoot"
  exit 1
}

$resolved = (Resolve-Path -LiteralPath $CanonicalRoot).Path
if ($resolved -notmatch '^[Hh]:\\') {
  Add-Fail "Canonical root outside H: ($resolved)"
}

$requiredDirs = @(
  "docs\00-governance",
  "scripts",
  "reports",
  "temp",
  "logs",
  "cache\npm",
  "cache\pnpm",
  "cache\yarn",
  "cache\netlify",
  "cache\playwright",
  "cache\test",
  ".project",
  "research",
  "docs\17-decisions",
  "docs\18-audits",
  "docs\19-handoffs"
)

foreach ($rel in $requiredDirs) {
  $full = Join-Path $CanonicalRoot $rel
  if (-not (Test-Path -LiteralPath $full)) {
    Add-Fail "Missing required directory: $rel"
  }
}

function Assert-ProjectPath([string]$Name, [string]$Value, [switch]$Required) {
  if ([string]::IsNullOrWhiteSpace($Value)) {
    if ($Required) { Add-Fail "$Name is empty" } else { Add-Warn "$Name is empty" }
    return
  }
  if ($Value -match '^[Cc]:\\') {
    Add-Fail "$Name points to C:\ ($Value)"
    return
  }
  if ($Value -notmatch '^[Hh]:\\') {
    Add-Fail "$Name is not on H:\ ($Value)"
    return
  }
  if ($Value -notlike "$CanonicalRoot*") {
    Add-Fail "$Name is outside project root ($Value)"
  }
}

Assert-ProjectPath -Name "TEMP" -Value $env:TEMP -Required
Assert-ProjectPath -Name "TMP" -Value $env:TMP -Required
Assert-ProjectPath -Name "TMPDIR" -Value $env:TMPDIR
Assert-ProjectPath -Name "npm_config_cache" -Value $env:npm_config_cache -Required
Assert-ProjectPath -Name "PNPM_STORE_PATH" -Value $env:PNPM_STORE_PATH
Assert-ProjectPath -Name "YARN_CACHE_FOLDER" -Value $env:YARN_CACHE_FOLDER
Assert-ProjectPath -Name "NETLIFY_HOME" -Value $env:NETLIFY_HOME
Assert-ProjectPath -Name "PLAYWRIGHT_BROWSERS_PATH" -Value $env:PLAYWRIGHT_BROWSERS_PATH
Assert-ProjectPath -Name "CITIZENS_TEST_CACHE" -Value $env:CITIZENS_TEST_CACHE

$cwd = (Get-Location).Path
if ($cwd -notlike "$CanonicalRoot*") {
  Add-Fail "Current directory outside project root ($cwd)"
}

# Scan project-controlled config files for absolute C:\ paths (exclude .git)
$configPatterns = @("*.ps1", "*.json", "*.md", "*.toml", "*.yml", "*.yaml", "*.env*", ".gitignore", ".gitattributes", ".editorconfig")
$scanRoots = @("scripts", ".project", "docs\00-governance", "docs\14-deployment")
$cPathHits = @()
foreach ($rootRel in $scanRoots) {
  $rootFull = Join-Path $CanonicalRoot $rootRel
  if (-not (Test-Path $rootFull)) { continue }
  Get-ChildItem -Path $rootFull -Recurse -File -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch '\\\.git\\' } |
    ForEach-Object {
      $text = Get-Content -LiteralPath $_.FullName -Raw -ErrorAction SilentlyContinue
      if ($null -eq $text) { return }
      # Allow explicit prohibition language mentioning C:\
      $lines = $text -split "`n"
      foreach ($line in $lines) {
        if ($line -match '(?i)C:\\' -and $line -notmatch '(?i)must not|forbidden|unavailable|do not|never|prohibition|intentionally write|outside|treat|AppData|USERPROFILE|LOCALAPPDATA|host') {
          # Still allow instructional contrasts that say "Nothing ... may intentionally write to C:\"
          if ($line -match '(?i)(write to|points to|resolve|cache|TEMP|TMP).{0,40}C:\\' -and $line -match '(?i)(set|use|default|install|store)') {
            $cPathHits += "$($_.FullName): $($line.Trim())"
          }
        }
      }
    }
}

# Stricter: flag WORKSPACE_ENVIRONMENT or scripts assigning C: caches
$envJson = Join-Path $CanonicalRoot ".project\WORKSPACE_ENVIRONMENT.json"
if (Test-Path $envJson) {
  $raw = Get-Content -LiteralPath $envJson -Raw
  if ($raw -match '(?i)"[^"]+"\s*:\s*"[Cc]:\\') {
    Add-Fail "WORKSPACE_ENVIRONMENT.json contains a C:\\ path value"
  }
}

if ($cPathHits.Count -gt 0) {
  Add-Warn ("Possible C:\\ configuration references in project files (review): " + ($cPathHits.Count))
}

Write-Host "H-DRIVE VERIFICATION SUMMARY"
Write-Host "  Root: $resolved"
Write-Host "  Failures: $($failures.Count)"
Write-Host "  Warnings: $($warnings.Count)"
foreach ($f in $failures) { Write-Host "  FAIL: $f" }
foreach ($w in $warnings) { Write-Host "  WARN: $w" }

$report = Join-Path $CanonicalRoot "reports\PHASE_NEGATIVE_1_H_DRIVE_COMPLIANCE.md"
$ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss K"
$status = if ($failures.Count -eq 0) { "PASS" } else { "FAIL" }
$failMd = if ($failures.Count) { ($failures | ForEach-Object { "- $_" }) -join "`n" } else { "- None" }
$warnMd = if ($warnings.Count) { ($warnings | ForEach-Object { "- $_" }) -join "`n" } else { "- None" }

@"
# Phase -1 H-Drive Compliance Report

- **Status:** $status
- **Checked:** $ts
- **Canonical root:** $CanonicalRoot
- **Working directory:** $cwd
- **Audit scope:** Project-controlled files, scripts, configuration, and explicitly configured caches.

## Environment paths (process)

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
| CITIZENS_TEST_CACHE | $($env:CITIZENS_TEST_CACHE) |

## Failures

$failMd

## Warnings

$warnMd

## Limitation statement

This report does **not** claim that Windows, Cursor, Git, or unrelated installed software never touch ``C:\``.
It verifies project-controlled configuration only.
"@ | Set-Content -Path $report -Encoding UTF8

Write-Host "Report: $report"
if ($failures.Count -gt 0) { exit 1 }
Write-Host "H-DRIVE COMPLIANCE: PASS"
exit 0
