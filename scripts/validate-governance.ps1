#Requires -Version 5.1
<#
.SYNOPSIS
  Validate Citizens Phase -1 governance completeness.
#>

$ErrorActionPreference = "Stop"
$CanonicalRoot = "H:\citizens"
$failures = New-Object System.Collections.Generic.List[string]

function Fail([string]$m) { $failures.Add($m) | Out-Null }

if (-not (Test-Path $CanonicalRoot)) { Write-Host "FAIL: missing root"; exit 1 }
Set-Location $CanonicalRoot

$requiredFiles = @(
  "README.md","START_HERE.md","MASTER_BUILD_PLAN.md","PROJECT_STATUS.md","CHANGELOG.md",
  ".gitignore",".gitattributes",".editorconfig",
  "docs\00-governance\PROJECT_CHARTER.md",
  "docs\00-governance\ERNIE_BURT_STEVE_PROTOCOL.md",
  "docs\00-governance\H_DRIVE_ONLY_PROTOCOL.md",
  "docs\00-governance\GIT_AND_DEPLOYMENT_PROTOCOL.md",
  "docs\00-governance\DOCUMENTATION_GATE.md",
  "docs\00-governance\SCOPE_BOUNDARIES.md",
  "docs\00-governance\DEFINITION_OF_DONE.md",
  "docs\00-governance\CHANGE_CONTROL_PROTOCOL.md",
  "docs\00-governance\CURSOR_RETURN_PROTOCOL.md",
  "docs\00-governance\SOURCE_OF_TRUTH_HIERARCHY.md",
  "docs\00-governance\FAILURE_AND_RECOVERY_PROTOCOL.md",
  "docs\00-governance\README.md",
  "docs\17-decisions\ADR_INDEX.md",
  "docs\17-decisions\ADR_TEMPLATE.md",
  "docs\18-audits\AUDIT_INDEX.md",
  "docs\18-audits\AUDIT_TEMPLATE.md",
  "docs\19-handoffs\CURRENT_THREAD_HANDOFF.md",
  "docs\19-handoffs\HANDOFF_TEMPLATE.md",
  "scripts\enter-citizens-workspace.ps1",
  "scripts\verify-h-drive-only.ps1",
  "scripts\validate-governance.ps1",
  "scripts\project-status.ps1",
  ".project\PROJECT_MANIFEST.json",
  ".project\BUILD_STATE.json",
  ".project\DOCUMENTATION_GATE.json",
  ".project\WORKSPACE_ENVIRONMENT.json",
  "reports\PHASE_NEGATIVE_1_PREFLIGHT_AUDIT.md"
)

foreach ($f in $requiredFiles) {
  $p = Join-Path $CanonicalRoot $f
  if (-not (Test-Path -LiteralPath $p)) { Fail "Missing required file: $f"; continue }
  $len = (Get-Item -LiteralPath $p).Length
  if ($len -lt 20) { Fail "File too short / empty: $f" }
}

$prohibited = @("src","app","pages","components","public","api","database","prisma","netlify\functions","node_modules",".next","dist","build")
foreach ($d in $prohibited) {
  if (Test-Path (Join-Path $CanonicalRoot $d)) { Fail "Prohibited implementation path exists: $d" }
}

# JSON validity + gate values
$jsonFiles = @(
  ".project\PROJECT_MANIFEST.json",
  ".project\BUILD_STATE.json",
  ".project\DOCUMENTATION_GATE.json",
  ".project\WORKSPACE_ENVIRONMENT.json"
)
foreach ($jf in $jsonFiles) {
  $path = Join-Path $CanonicalRoot $jf
  try {
    $obj = Get-Content -LiteralPath $path -Raw | ConvertFrom-Json
  } catch {
    Fail "Invalid JSON: $jf — $($_.Exception.Message)"
    continue
  }
  if ($jf -like "*PROJECT_MANIFEST*") {
    if ($obj.canonicalRoot -ne "H:\citizens") { Fail "PROJECT_MANIFEST canonicalRoot mismatch" }
    if ($obj.implementationAuthorized -ne $false) { Fail "implementationAuthorized must be false" }
    if ($obj.documentationFirst -ne $true) { Fail "documentationFirst must be true" }
  }
  if ($jf -like "*DOCUMENTATION_GATE*") {
    if ($obj.overallGate -ne "closed") { Fail "DOCUMENTATION_GATE overallGate must be closed" }
  }
  if ($jf -like "*BUILD_STATE*") {
    if ($obj.implementationAuthority -notmatch "(?i)not.?authorized") { Fail "BUILD_STATE implementationAuthority invalid" }
    if ($obj.documentationGate -notmatch "(?i)closed") { Fail "BUILD_STATE documentationGate must be closed" }
  }
  if ($jf -like "*WORKSPACE_ENVIRONMENT*") {
    $raw = Get-Content -LiteralPath $path -Raw
    if ($raw -match '(?i)"[^"]+"\s*:\s*"C:\\') { Fail "WORKSPACE_ENVIRONMENT contains C:\\ path" }
  }
}

# Status fields and progress bars
$status = Get-Content (Join-Path $CanonicalRoot "PROJECT_STATUS.md") -Raw
foreach ($needle in @(
  "Documentation gate",
  "Implementation authorization",
  "Next recommended slice",
  "Governance",
  "Research",
  "Launch readiness"
)) {
  if ($status -notmatch [regex]::Escape($needle)) { Fail "PROJECT_STATUS.md missing field/section: $needle" }
}

# Forbidden placeholder tokens in governance (allow word 'pending' for remotes)
$scanForBad = @(
  "docs\00-governance",
  "START_HERE.md",
  "README.md",
  "docs\19-handoffs\CURRENT_THREAD_HANDOFF.md"
)
$badTokens = @("Lorem ipsum","TODO","TBD","fill this in")
foreach ($rel in $scanForBad) {
  $full = Join-Path $CanonicalRoot $rel
  $files = @()
  if (Test-Path $full -PathType Container) {
    $files = Get-ChildItem $full -Recurse -File -Filter *.md
  } elseif (Test-Path $full) {
    $files = @(Get-Item $full)
  }
  foreach ($file in $files) {
    $text = Get-Content $file.FullName -Raw
    foreach ($tok in $badTokens) {
      if ($text -match [regex]::Escape($tok)) {
        Fail "Placeholder token '$tok' found in $($file.FullName.Replace($CanonicalRoot + '\',''))"
      }
    }
  }
}

$ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss K"
$report = Join-Path $CanonicalRoot "reports\PHASE_NEGATIVE_1_GOVERNANCE_VALIDATION.md"
$statusText = if ($failures.Count -eq 0) { "PASS" } else { "FAIL" }
$failMd = if ($failures.Count) { ($failures | ForEach-Object { "- $_" }) -join "`n" } else { "- None" }

@"
# Phase -1 Governance Validation Report

- **Status:** $statusText
- **Checked:** $ts
- **Canonical root:** $CanonicalRoot
- **Documentation gate expected:** CLOSED
- **Implementation authorization expected:** NOT AUTHORIZED

## Failures

$failMd
"@ | Set-Content -Path $report -Encoding UTF8

Write-Host "GOVERNANCE VALIDATION: $statusText"
Write-Host "Failures: $($failures.Count)"
foreach ($f in $failures) { Write-Host "  FAIL: $f" }
Write-Host "Report: $report"
if ($failures.Count -gt 0) { exit 1 }
exit 0
