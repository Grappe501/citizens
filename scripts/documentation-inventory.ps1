#Requires -Version 5.1
<#
.SYNOPSIS
  Inventory Citizens documentation foundation and write a Phase 0 report.
#>
$ErrorActionPreference = "Stop"
$Root = "H:\citizens"
Set-Location $Root

$md = Get-ChildItem -Recurse -Filter *.md | Where-Object { $_.FullName -notmatch '\\\.git\\' }
$json = Get-ChildItem .project -Filter *.json -File
$empty = $md | Where-Object { $_.Length -lt 20 }

$byDomain = $md | ForEach-Object {
  $rel = $_.FullName.Substring($Root.Length).TrimStart('\')
  if ($rel -match '^docs\\(\d{2}-[^\\]+)\\') { $matches[1] }
  elseif ($rel -match '^reports\\') { "reports" }
  elseif ($rel -match '^research\\') { "research" }
  elseif ($rel -match '^scripts\\') { "scripts" }
  else { "root-or-other" }
} | Group-Object | Sort-Object Name

$requiredPlanning = @(
  "PHASE_ROADMAP.md","DOCUMENTATION_REGISTRY.md","BUILD_QUEUE.md","DECISION_REGISTER.md",
  "DEPENDENCY_REGISTER.md","RISK_REGISTER.md","OPEN_QUESTIONS.md","CONTENT_STATUS.md",
  "RESEARCH_STATUS.md","LAUNCH_READINESS.md"
)
$missing = @()
foreach ($r in $requiredPlanning) {
  if (-not (Test-Path (Join-Path $Root $r))) { $missing += $r }
}

$regPath = Join-Path $Root ".project\DOCUMENTATION_REGISTRY.json"
$statuses = @{}
$beforeCode = 0
$legal = 0
$steve = 0
$accepted = 0
$notStarted = 0
$blocked = 0
if (Test-Path $regPath) {
  $reg = Get-Content $regPath -Raw | ConvertFrom-Json
  foreach ($d in $reg.documents) {
    $s = [string]$d.status
    if (-not $statuses.ContainsKey($s)) { $statuses[$s] = 0 }
    $statuses[$s]++
    if ($d.requiredBeforeCode) { $beforeCode++ }
    if ($d.legalReviewRequired) { $legal++ }
    if ($d.steveDecisionRequired) { $steve++ }
    if ($s -eq "accepted") { $accepted++ }
    if ($s -eq "not_started") { $notStarted++ }
    if ($s -eq "blocked") { $blocked++ }
  }
}

$domainMd = ($byDomain | ForEach-Object { "- $($_.Name): $($_.Count)" }) -join "`n"
$statusMd = ($statuses.Keys | Sort-Object | ForEach-Object { "- ${_}: $($statuses[$_])" }) -join "`n"
if (-not $statusMd) { $statusMd = "- Registry JSON not available" }
$missingMd = if ($missing.Count) { ($missing | ForEach-Object { "- $_" }) -join "`n" } else { "- None" }
$emptyMd = if ($empty) { ($empty | ForEach-Object { "- $($_.FullName.Substring($Root.Length).TrimStart('\'))" }) -join "`n" } else { "- None" }

$report = @"
# Phase 0 Documentation Inventory

- **Generated:** $(Get-Date -Format "yyyy-MM-dd HH:mm:ss K")
- **Canonical root:** $Root
- **Total Markdown files:** $($md.Count)
- **Total JSON project files:** $($json.Count)

## Files by documentation domain

$domainMd

## Empty or near-empty Markdown files

$emptyMd

## Missing required Phase 0 root planning files

$missingMd

## Documents by status (from DOCUMENTATION_REGISTRY.json)

$statusMd

## Counts

- Required before code: $beforeCode
- Accepted: $accepted
- Not started: $notStarted
- Blocked: $blocked
- Requiring legal review: $legal
- Requiring Steve decision: $steve

## Gate banner

DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
"@

Set-Content (Join-Path $Root "reports\PHASE_0_DOCUMENTATION_INVENTORY.md") -Value $report -Encoding UTF8
Write-Host $report
exit 0
