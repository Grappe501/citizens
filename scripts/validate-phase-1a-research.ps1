#Requires -Version 5.1
<#
.SYNOPSIS
  Validate Phase 1A Citizens United primary research foundation.
#>
$ErrorActionPreference = "Stop"
$Root = "H:\citizens"
Set-Location $Root
$failures = New-Object System.Collections.Generic.List[string]
function Fail([string]$m) { [void]$failures.Add($m) }

$required = @(
  "research\citizens-united\CITIZENS_UNITED_MASTER_CASE_FILE.md",
  "research\citizens-united\CITIZENS_UNITED_MAJORITY_ANALYSIS.md",
  "research\citizens-united\CITIZENS_UNITED_CONCURRENCES_ANALYSIS.md",
  "research\citizens-united\CITIZENS_UNITED_DISSENT_ANALYSIS.md",
  "research\citizens-united\CITIZENS_UNITED_DISCLOSURE_ANALYSIS.md",
  "research\citizens-united\CITIZENS_UNITED_STARE_DECISIS_ANALYSIS.md",
  "research\citizens-united\CITIZENS_UNITED_STATUTORY_FRAMEWORK.md",
  "research\citizens-united\SUPER_PAC_DEVELOPMENT_AND_SPEECHNOW.md",
  "research\citizens-united\DARK_MONEY_RELATIONSHIP_BRIEF.md",
  "research\citizens-united\CITIZENS_UNITED_PUBLIC_CONTENT_READINESS.md",
  "research\citizens-united\CITIZENS_UNITED_TIMELINE.md",
  "research\citizens-united\CITIZENS_UNITED_MISCONCEPTION_MATRIX.md",
  "research\citizens-united\CITIZENS_UNITED_ARGUMENTS_MATRIX.md",
  "research\citizens-united\POST_CITIZENS_UNITED_SPENDING_DATA_PLAN.md",
  "research\citizens-united\POST_CITIZENS_UNITED_SPENDING_FINDINGS.md",
  "research\citizens-united\CITIZENS_UNITED_SOURCE_MANIFEST.md",
  "research\citizens-united\CITIZENS_UNITED_SOURCE_MANIFEST.json",
  "research\citation-ledger\CITIZENS_UNITED_LEGAL_CLAIMS_REGISTER.md",
  "research\citation-ledger\CITIZENS_UNITED_LEGAL_CLAIMS_REGISTER.json",
  "research\citation-ledger\CITIZENS_UNITED_QUOTE_LEDGER.md"
)

$briefs = @(
  "buckley-v-valeo.md","first-national-bank-of-boston-v-bellotti.md","austin-v-michigan-chamber-of-commerce.md",
  "mcconnell-v-fec.md","fec-v-wisconsin-right-to-life.md","citizens-united-v-fec.md","speechnow-org-v-fec.md",
  "arizona-free-enterprise-club-v-bennett.md","american-tradition-partnership-v-bullock.md","mccutcheon-v-fec.md"
)

$briefHeadings = @(
  "## Case name","## Citation","## Court","## Date","## Procedural posture","## Facts","## Question presented",
  "## Holding","## Vote","## Controlling reasoning","## Concurring reasoning","## Dissenting reasoning",
  "## Campaign-finance significance","## Relationship to Citizens United","## What the case did not decide",
  "## Primary source","## Secondary verification","## Public-explanation cautions","## Research status"
)

$masterSections = @("Case Identification","Historical Background","Factual Background","Procedural History","Questions Presented","Holding","Majority Reasoning","Concurrences","Dissent","What the Decision Changed","What the Decision Did Not Change","Immediate Consequences","Long-Term Consequences","Common Misconceptions","Public Communication Warnings","Open Research Questions")

foreach ($f in $required) {
  $p = Join-Path $Root $f
  if (-not (Test-Path $p)) { Fail "Missing: $f"; continue }
  if ((Get-Item $p).Length -lt 80) { Fail "Too short: $f" }
}

foreach ($b in $briefs) {
  $p = Join-Path $Root "research\citizens-united\case-law\$b"
  if (-not (Test-Path $p)) { Fail "Missing brief: $b"; continue }
  $t = Get-Content $p -Raw
  foreach ($h in $briefHeadings) {
    if ($t -notmatch [regex]::Escape($h)) { Fail "Brief $b missing $h" }
  }
}

$master = Get-Content (Join-Path $Root "research\citizens-united\CITIZENS_UNITED_MASTER_CASE_FILE.md") -Raw
foreach ($s in $masterSections) {
  if ($master -notmatch [regex]::Escape($s)) { Fail "Master case file missing section: $s" }
}

try { $manifest = Get-Content (Join-Path $Root "research\citizens-united\CITIZENS_UNITED_SOURCE_MANIFEST.json") -Raw | ConvertFrom-Json } catch { Fail "Source manifest JSON invalid"; $manifest = $null }
try { $claimsObj = Get-Content (Join-Path $Root "research\citation-ledger\CITIZENS_UNITED_LEGAL_CLAIMS_REGISTER.json") -Raw | ConvertFrom-Json } catch { Fail "Claims JSON invalid"; $claimsObj = $null }

if ($manifest -and (-not $manifest.sources -or $manifest.sources.Count -lt 15)) { Fail "Source manifest too small" }
if ($claimsObj -and (-not $claimsObj.claims -or $claimsObj.claims.Count -lt 50)) { Fail "Need at least 50 claims; found $($claimsObj.claims.Count)" }

if ($claimsObj) {
  foreach ($c in $claimsObj.claims) {
    $hasSource = -not [string]::IsNullOrWhiteSpace([string]$c.primaryAuthority) -or -not [string]::IsNullOrWhiteSpace([string]$c.supportingAuthority)
    $unresolved = ([string]$c.status -match 'draft|requires_follow_up|unresolved') -or ([string]$c.notes -match '(?i)unresolved|requires.?follow.?up|source needed')
    if (-not $hasSource -and -not $unresolved) { Fail "Claim $($c.claimId) lacks source and is not marked unresolved" }
    if ([string]$c.status -eq 'verified' -and [string]::IsNullOrWhiteSpace([string]$c.primaryAuthority)) {
      Fail "Verified claim $($c.claimId) lacks primary authority"
    }
    if ([string]$c.claimType -match 'interpretive|contested|common misconception' -and [string]$c.disputedOrUncontested -eq 'uncontested' -and [string]$c.status -eq 'verified') {
      Fail "Interpretive/contested claim $($c.claimId) marked uncontested verified"
    }
  }
}

$mis = Get-Content (Join-Path $Root "research\citizens-united\CITIZENS_UNITED_MISCONCEPTION_MATRIX.md") -Raw
# count table rows roughly
$rowCount = ([regex]::Matches($mis, '(?m)^\|[^|]+\|[^|]+\|')).Count
if ($rowCount -lt 16) { Fail "Misconception matrix appears to have fewer than 15 entries (rows~$rowCount)" }

$timeline = Get-Content (Join-Path $Root "research\citizens-united\CITIZENS_UNITED_TIMELINE.md") -Raw
if ($timeline -notmatch '(?i)source') { Fail "Timeline lacks source references" }

$spend = Get-Content (Join-Path $Root "research\citizens-united\POST_CITIZENS_UNITED_SPENDING_FINDINGS.md") -Raw
if ($spend -match '(?i)because of Citizens United,? spending' -and $spend -notmatch '(?i)(followed|coincided|enabled in part|several decisions)') {
  Fail "Spending findings may overclaim causation"
}
if ($spend -notmatch '(?i)limitation|methodology|scope') { Fail "Spending findings missing methodology/limitations language" }

# No final public content approved
$pub = Get-Content (Join-Path $Root "research\citizens-united\CITIZENS_UNITED_PUBLIC_CONTENT_READINESS.md") -Raw
if ($pub -match '(?i)final public copy approved|public copy:\s*approved|APPROVED FOR PUBLICATION') {
  Fail "Public content marked approved"
}

# Scope: no Hawaii/Montana completion claims in this slice outputs
$cuRootFiles = Get-ChildItem (Join-Path $Root "research\citizens-united") -Recurse -Filter *.md | Get-Content -Raw
$joined = $cuRootFiles -join "`n"
if ($joined -match '(?i)Hawaii case study is complete|Montana case study is complete|Arkansas initiative research complete') {
  Fail "Phase 1B/Hawaii/Montana improperly marked complete inside Phase 1A corpus"
}

$gate = Get-Content (Join-Path $Root ".project\DOCUMENTATION_GATE.json") -Raw | ConvertFrom-Json
if ($gate.overallGate -ne "closed") { Fail "Gate must remain closed" }
if ($gate.implementationAuthorized -ne $false) { Fail "Implementation must remain unauthorized" }

$queue = Get-Content (Join-Path $Root ".project\SLICE_QUEUE.json") -Raw | ConvertFrom-Json
$build = Get-Content (Join-Path $Root ".project\BUILD_STATE.json") -Raw | ConvertFrom-Json
$progress = Get-Content (Join-Path $Root ".project\PROGRESS_SNAPSHOT.json") -Raw | ConvertFrom-Json
$handoff = Get-Content (Join-Path $Root "docs\19-handoffs\CURRENT_THREAD_HANDOFF.md") -Raw

if ($queue.completedSlices -contains 'CITIZENS-PHASE-1B-ARKANSAS-CONSTITUTIONAL-AND-STATUTORY-RESEARCH-1.0') {
  # Phase 1A remains historically complete; queue may now point to Phase 1C.
} elseif ($queue.completedSlices -contains 'CITIZENS-PHASE-1A-CITIZENS-UNITED-PRIMARY-RESEARCH-1.0') {
  if ($queue.nextReadySlice -ne 'CITIZENS-PHASE-1B-ARKANSAS-CONSTITUTIONAL-AND-STATUTORY-RESEARCH-1.0') {
    Fail "After 1A complete (and before 1B), nextReady must be Phase 1B"
  }
  if ($handoff -notmatch 'CITIZENS-PHASE-1B-ARKANSAS-CONSTITUTIONAL-AND-STATUTORY-RESEARCH-1.0') {
    Fail "Handoff next slice mismatch"
  }
}

if ($progress.domains.implementation -gt 0) { Fail "Implementation progress must stay 0" }
if ($queue.completedSlices -notcontains 'CITIZENS-PHASE-1B-ARKANSAS-CONSTITUTIONAL-AND-STATUTORY-RESEARCH-1.0') {
  if ($progress.domains.legalVerification -gt 40) { Fail "Legal verification progress inflated beyond Phase 1A evidence" }
  if ($progress.domains.research -gt 45) { Fail "Research progress inflated beyond Phase 1A evidence" }
} else {
  if ($progress.domains.legalVerification -gt 55) { Fail "Legal verification progress inflated beyond Phase 1B evidence" }
  if ($progress.domains.research -gt 60) { Fail "Research progress inflated beyond Phase 1B evidence" }
}

$prohibited = @("package.json","node_modules","src","app","pages","components","public","api","prisma",".next","dist","build")
foreach ($d in $prohibited) { if (Test-Path (Join-Path $Root $d)) { Fail "Prohibited path: $d" } }

# H-drive verify
& (Join-Path $Root "scripts\verify-h-drive-only.ps1") | Out-Null
if ($LASTEXITCODE -ne 0) { Fail "H-drive verification failed" }

$ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss K"
$status = if ($failures.Count -eq 0) { "PASS" } else { "FAIL" }
$failMd = if ($failures.Count) { ($failures | ForEach-Object { "- $_" }) -join "`n" } else { "- None" }
@"
# Phase 1A Research Validation

- **Status:** $status
- **Checked:** $ts
- **Claims count:** $(if ($claimsObj) { $claimsObj.claims.Count } else { 0 })
- **Sources count:** $(if ($manifest) { $manifest.sources.Count } else { 0 })
- **Documentation gate:** CLOSED
- **Implementation:** NOT AUTHORIZED

## Failures

$failMd
"@ | Set-Content (Join-Path $Root "reports\PHASE_1A_RESEARCH_VALIDATION.md") -Encoding UTF8

Write-Host "PHASE 1A RESEARCH VALIDATION: $status"
foreach ($f in $failures) { Write-Host "  FAIL: $f" }
if ($failures.Count -gt 0) { exit 1 }
exit 0
