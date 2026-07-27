#Requires -Version 5.1
$ErrorActionPreference = "Stop"
$Root = "H:\citizens"
Set-Location $Root
$failures = New-Object System.Collections.Generic.List[string]
function Fail([string]$m) { [void]$failures.Add($m) }

$required = @(
  "research\arkansas-law\ARKANSAS_CONSTITUTIONAL_FRAMEWORK.md",
  "research\arkansas-law\ARKANSAS_CONSTITUTION_CROSSWALK.md",
  "research\arkansas-law\ARKANSAS_INITIATIVE_AND_REFERENDUM_MASTER_FILE.md",
  "research\arkansas-law\ARKANSAS_LEGISLATIVE_REFERRAL_FRAMEWORK.md",
  "research\arkansas-law\ARKANSAS_BALLOT_TITLE_AND_POPULAR_NAME_STANDARD.md",
  "research\arkansas-law\ARKANSAS_CANVASSER_LAW_MASTER_FILE.md",
  "research\arkansas-law\ARKANSAS_SIGNATURE_COLLECTION_TIMING_ANALYSIS.md",
  "research\arkansas-law\ARKANSAS_SIGNATURE_AND_DISTRIBUTION_REQUIREMENTS.md",
  "research\arkansas-law\ARKANSAS_FILING_VERIFICATION_AND_CURE_PROCESS.md",
  "research\arkansas-law\ARKANSAS_SECRETARY_OF_STATE_PROCESS.md",
  "research\arkansas-law\ARKANSAS_CITIZENS_UNITED_RESPONSE_PATHWAYS.md",
  "research\arkansas-law\PLEDGE_VERSUS_LEGAL_PETITION_SIGNATURE.md",
  "research\arkansas-law\ARKANSAS_PROCESS_PUBLIC_CONTENT_READINESS.md",
  "research\arkansas-law\ARKANSAS_BALLOT_PROCESS_TIMELINE_SOURCE_FILE.md",
  "research\arkansas-law\ARKANSAS_BALLOT_LAW_TIMELINE.md",
  "research\arkansas-law\ARKANSAS_BALLOT_PROCESS_MISCONCEPTION_MATRIX.md",
  "research\arkansas-law\ARKANSAS_LAW_SOURCE_MANIFEST.md",
  "research\arkansas-law\ARKANSAS_LAW_SOURCE_MANIFEST.json",
  "research\arkansas-law\ARKANSAS_BALLOT_CASE_INDEX.md",
  "research\arkansas-law\ARKANSAS_BALLOT_CASE_INDEX.json",
  "research\citation-ledger\ARKANSAS_BALLOT_LAW_CLAIMS_REGISTER.md",
  "research\citation-ledger\ARKANSAS_BALLOT_LAW_CLAIMS_REGISTER.json",
  "research\citation-ledger\ARKANSAS_BALLOT_LAW_QUOTE_LEDGER.md"
)

$masterSections = @("Reserved Powers","Types of Statewide","Who May Sponsor","Drafting","Petition Circulation","Canvasser","Signature Requirements","Filing Deadline","Facial Sufficiency","Verification","Cure","Ballot Certification","Effective Date","Referendum-Specific","Local Initiative","Practical Process Timeline","Public Communication Warnings","Unresolved")

foreach ($f in $required) {
  $p = Join-Path $Root $f
  if (-not (Test-Path $p)) { Fail "Missing: $f"; continue }
  if ((Get-Item $p).Length -lt 100) { Fail "Too short: $f" }
}

$master = Get-Content (Join-Path $Root "research\arkansas-law\ARKANSAS_INITIATIVE_AND_REFERENDUM_MASTER_FILE.md") -Raw
foreach ($s in $masterSections) {
  if ($master -notmatch [regex]::Escape($s)) { Fail "Master I&R file missing section topic: $s" }
}

$timing = Get-Content (Join-Path $Root "research\arkansas-law\ARKANSAS_SIGNATURE_COLLECTION_TIMING_ANALYSIS.md") -Raw
if ($timing -notmatch '(?i)Safe public wording' -or $timing -notmatch '(?i)Unsafe public wording') {
  Fail "Timing analysis missing safe/unsafe wording sections"
}
if ($timing -match '(?i)signatures can be collected only between elections' -and $timing -match '(?i)verified_current|current rule:\s*signatures may only') {
  Fail "Timing analysis appears to assert 'only between elections' as verified current without qualification"
}

$sig = Get-Content (Join-Path $Root "research\arkansas-law\ARKANSAS_SIGNATURE_AND_DISTRIBUTION_REQUIREMENTS.md") -Raw
if ($sig -match '(?i)\b\d{2,3},\d{3}\b' -and $sig -notmatch '(?i)(SOS|Secretary of State|handbook|cycle|pending official|calculation)') {
  Fail "Numeric signature totals appear without SOS/cycle labeling"
}

$paths = Get-Content (Join-Path $Root "research\arkansas-law\ARKANSAS_CITIZENS_UNITED_RESPONSE_PATHWAYS.md") -Raw
if ($paths -notmatch '(?i)cannot directly nullify or overturn') {
  Fail "Response pathways missing federal-supremacy limitation sentence"
}

$pledge = Get-Content (Join-Path $Root "research\arkansas-law\PLEDGE_VERSUS_LEGAL_PETITION_SIGNATURE.md") -Raw
if ($pledge -match '(?i)a pledge (is|counts as) (an? )?(official )?petition signature' -and $pledge -notmatch '(?i)(not|never|do not)') {
  Fail "Pledge document may equate pledge with petition signature"
}

$pub = Get-Content (Join-Path $Root "research\arkansas-law\ARKANSAS_PROCESS_PUBLIC_CONTENT_READINESS.md") -Raw
if ($pub -match '(?i)APPROVED FOR PUBLICATION|final public copy approved') { Fail "Public content marked approved" }

$mis = Get-Content (Join-Path $Root "research\arkansas-law\ARKANSAS_BALLOT_PROCESS_MISCONCEPTION_MATRIX.md") -Raw
$rows = ([regex]::Matches($mis, '(?m)^\|[^|]+\|[^|]+\|')).Count
if ($rows -lt 21) { Fail "Misconception matrix appears <20 entries (rows~$rows)" }

$tl = Get-Content (Join-Path $Root "research\arkansas-law\ARKANSAS_BALLOT_LAW_TIMELINE.md") -Raw
if ($tl -notmatch '(?i)source') { Fail "Timeline lacks sources" }

try { $claimsObj = Get-Content (Join-Path $Root "research\citation-ledger\ARKANSAS_BALLOT_LAW_CLAIMS_REGISTER.json") -Raw -Encoding UTF8 | ConvertFrom-Json } catch { Fail "Claims JSON invalid: $($_.Exception.Message)"; $claimsObj = $null }
try { $manifest = Get-Content (Join-Path $Root "research\arkansas-law\ARKANSAS_LAW_SOURCE_MANIFEST.json") -Raw -Encoding UTF8 | ConvertFrom-Json } catch { Fail "Source manifest JSON invalid: $($_.Exception.Message)"; $manifest = $null }
try { $null = Get-Content (Join-Path $Root "research\arkansas-law\ARKANSAS_BALLOT_CASE_INDEX.json") -Raw -Encoding UTF8 | ConvertFrom-Json } catch { Fail "Case index JSON invalid: $($_.Exception.Message)" }

$claimList = @()
if ($claimsObj -and $claimsObj.claims) { $claimList = @($claimsObj.claims) }
$sourceList = @()
if ($manifest -and $manifest.sources) { $sourceList = @($manifest.sources) }

if ($claimList.Count -lt 75) { Fail "Need ≥75 claims; found $($claimList.Count)" }
if ($sourceList.Count -lt 15) { Fail "Source manifest too small ($($sourceList.Count))" }

foreach ($c in $claimList) {
  $status = [string]$c.status
  if ($status -eq 'verified_current') {
    $auth = @([string]$c.constitutionalAuthority,[string]$c.statutoryAuthority,[string]$c.administrativeAuthority,[string]$c.caseAuthority) -join ''
    if ([string]::IsNullOrWhiteSpace($auth)) { Fail "verified_current claim $($c.claimId) lacks primary authority fields" }
  }
  $stmt = [string]$c.proposedFactualStatement
  if ($stmt -match '(?i)arkansas can (directly )?(overturn|nullify).*citizens united' -and $status -notin @('rejected','contested','requires_qualification')) {
    Fail "Claim $($c.claimId) asserts AR can overturn CU without rejected/qualified status"
  }
  if ($stmt -match '(?i)pledge.*(is|equals|counts as).*petition signature' -and $stmt -notmatch '(?i)(is not|does not|never|not a|≠|not an?)' -and $status -notin @('rejected','contested','requires_qualification')) {
    Fail "Claim $($c.claimId) equates pledge with petition signature"
  }
}

# Hawaii/Montana incomplete
$joined = (Get-ChildItem (Join-Path $Root "research\arkansas-law") -Recurse -Filter *.md | Get-Content -Raw) -join "`n"
if ($joined -match '(?i)Hawaii case study is complete|Montana case study is complete') {
  Fail "Hawaii/Montana improperly marked complete"
}

$gate = Get-Content (Join-Path $Root ".project\DOCUMENTATION_GATE.json") -Raw | ConvertFrom-Json
if ($gate.overallGate -ne 'closed') { Fail "Gate must remain closed" }
if ($gate.implementationAuthorized -ne $false) { Fail "Implementation must remain unauthorized" }

$queue = Get-Content (Join-Path $Root ".project\SLICE_QUEUE.json") -Raw | ConvertFrom-Json
$build = Get-Content (Join-Path $Root ".project\BUILD_STATE.json") -Raw | ConvertFrom-Json
$progress = Get-Content (Join-Path $Root ".project\PROGRESS_SNAPSHOT.json") -Raw | ConvertFrom-Json
$handoff = Get-Content (Join-Path $Root "docs\19-handoffs\CURRENT_THREAD_HANDOFF.md") -Raw

if ($queue.completedSlices -contains 'CITIZENS-PHASE-1B-ARKANSAS-CONSTITUTIONAL-AND-STATUTORY-RESEARCH-1.0') {
  if ($queue.nextReadySlice -ne 'CITIZENS-PHASE-1C-HAWAII-LEGISLATIVE-CASE-STUDY-1.0') {
    Fail "After 1B complete, nextReady must be Phase 1C"
  }
  if ($handoff -notmatch 'CITIZENS-PHASE-1C-HAWAII-LEGISLATIVE-CASE-STUDY-1.0') {
    Fail "Handoff next slice mismatch"
  }
}

if ($progress.domains.implementation -gt 0) { Fail "Implementation progress must be 0" }
if ($progress.domains.legalVerification -gt 55) { Fail "Legal verification progress inflated" }
if ($progress.domains.research -gt 60) { Fail "Research progress inflated" }

foreach ($d in @("package.json","node_modules","src","app","pages","components","prisma",".next")) {
  if (Test-Path (Join-Path $Root $d)) { Fail "Prohibited path: $d" }
}

& (Join-Path $Root "scripts\verify-h-drive-only.ps1") | Out-Null
if ($LASTEXITCODE -ne 0) { Fail "H-drive verification failed" }

$ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss K"
$status = if ($failures.Count -eq 0) { "PASS" } else { "FAIL" }
$failMd = if ($failures.Count) { ($failures | ForEach-Object { "- $_" }) -join "`n" } else { "- None" }
@"
# Phase 1B Arkansas Law Validation

- **Status:** $status
- **Checked:** $ts
- **Claims:** $($claimList.Count)
- **Sources:** $($sourceList.Count)
- **Documentation gate:** CLOSED
- **Implementation:** NOT AUTHORIZED

## Failures

$failMd
"@ | Set-Content (Join-Path $Root "reports\PHASE_1B_RESEARCH_VALIDATION.md") -Encoding UTF8

Write-Host "PHASE 1B RESEARCH VALIDATION: $status"
foreach ($f in $failures) { Write-Host "  FAIL: $f" }
if ($failures.Count -gt 0) { exit 1 }
exit 0
