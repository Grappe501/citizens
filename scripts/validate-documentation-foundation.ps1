#Requires -Version 5.1
<#
.SYNOPSIS
  Validate Citizens Phase 0 documentation foundation.
#>
$ErrorActionPreference = "Stop"
$Root = "H:\citizens"
Set-Location $Root
$failures = New-Object System.Collections.Generic.List[string]
function Fail([string]$m) { [void]$failures.Add($m) }

$requiredRoot = @(
  "PHASE_ROADMAP.md","DOCUMENTATION_REGISTRY.md","BUILD_QUEUE.md","DECISION_REGISTER.md",
  "DEPENDENCY_REGISTER.md","RISK_REGISTER.md","OPEN_QUESTIONS.md","CONTENT_STATUS.md",
  "RESEARCH_STATUS.md","LAUNCH_READINESS.md"
)
$requiredScripts = @(
  "scripts\validate-documentation-foundation.ps1",
  "scripts\sync-documentation-status.ps1",
  "scripts\documentation-inventory.ps1"
)
$requiredJson = @(
  ".project\PHASE_ROADMAP.json",".project\SLICE_QUEUE.json",".project\DOCUMENTATION_REGISTRY.json",
  ".project\DECISION_REGISTER.json",".project\DEPENDENCY_REGISTER.json",".project\RISK_REGISTER.json",
  ".project\OPEN_QUESTIONS.json",".project\PROGRESS_SNAPSHOT.json"
)
$requiredPlanning = @(
  "docs\01-vision\WHY_HOW_WHAT.md","docs\01-vision\MOVEMENT_NARRATIVE.md","docs\01-vision\AUDIENCE_PROFILES.md",
  "docs\01-vision\MESSAGE_GUARDRAILS.md","docs\01-vision\SUCCESS_METRICS.md","docs\01-vision\PUBLIC_TRUST_COMMITMENTS.md",
  "docs\02-research\MASTER_RESEARCH_PLAN.md","docs\02-research\SOURCE_HIERARCHY.md","docs\02-research\LEGAL_CLAIMS_REGISTER_SPEC.md",
  "docs\02-research\CITATION_STANDARD.md","docs\02-research\ARKANSAS_LAW_VERIFICATION_CHECKLIST.md",
  "docs\02-research\HAWAII_CASE_STUDY_RESEARCH_SPEC.md","docs\02-research\MONTANA_CASE_STUDY_RESEARCH_SPEC.md",
  "docs\02-research\CITIZENS_UNITED_RESEARCH_SPEC.md","docs\02-research\RESEARCH_COMPLETION_STANDARD.md",
  "docs\03-content\MASTER_CONTENT_MATRIX_SPEC.md","docs\03-content\LANDING_PAGE_BLUEPRINT.md","docs\03-content\DRILLDOWN_PAGE_TEMPLATE.md",
  "docs\03-content\CTA_LIBRARY_PLAN.md","docs\03-content\PLAIN_LANGUAGE_STANDARD.md","docs\03-content\FAQ_AND_GLOSSARY_PLAN.md",
  "docs\03-content\CONTENT_REVIEW_WORKFLOW.md",
  "docs\04-information-architecture\PROVISIONAL_SITE_MAP.md","docs\04-information-architecture\NAVIGATION_MODEL.md",
  "docs\04-information-architecture\DRILLDOWN_PATTERN.md","docs\04-information-architecture\URL_STANDARD.md",
  "docs\04-information-architecture\RELATED_CONTENT_MODEL.md","docs\04-information-architecture\SEARCH_AND_DISCOVERY_PLAN.md",
  "docs\05-user-experience\USER_JOURNEYS.md","docs\05-user-experience\MOBILE_FIRST_REQUIREMENTS.md",
  "docs\05-user-experience\FORM_EXPERIENCE.md","docs\05-user-experience\CONVERSION_WITHOUT_MANIPULATION.md",
  "docs\05-user-experience\ERROR_AND_CONFIRMATION_EXPERIENCE.md","docs\05-user-experience\COUNTY_NETWORK_EXPERIENCE.md",
  "docs\06-design-system\VISUAL_DIRECTION.md","docs\06-design-system\DESIGN_TOKEN_PLAN.md","docs\06-design-system\COMPONENT_INVENTORY.md",
  "docs\06-design-system\COMPONENT_STATE_MATRIX.md","docs\06-design-system\TRUST_PATTERN_LIBRARY.md","docs\06-design-system\RESPONSIVE_DESIGN_REQUIREMENTS.md",
  "docs\07-data\DATA_STRATEGY.md","docs\07-data\CONCEPTUAL_ENTITY_MODEL.md","docs\07-data\PERSON_IDENTITY_AND_DEDUPLICATION.md",
  "docs\07-data\COUNTY_AND_GEOGRAPHY_MODEL.md","docs\07-data\FUTURE_COMPATIBILITY.md","docs\07-data\DATA_RETENTION_AND_DELETION.md",
  "docs\07-data\PUBLIC_PRIVATE_DATA_BOUNDARY.md",
  "docs\08-forms\FORM_MASTER_SPECIFICATION.md","docs\08-forms\JOIN_NETWORK_FORM_SPEC.md","docs\08-forms\PLEDGE_FORM_SPEC.md",
  "docs\08-forms\VOLUNTEER_FORM_SPEC.md","docs\08-forms\LEADERSHIP_FORM_SPEC.md","docs\08-forms\TOWN_HALL_FORM_SPEC.md",
  "docs\08-forms\LEGISLATIVE_ACTION_REPORT_FORM_SPEC.md","docs\08-forms\CONSENT_LANGUAGE_PLAN.md","docs\08-forms\FORM_SECURITY_AND_SPAM_PLAN.md",
  "docs\09-admin\LAUNCH_ADMIN_SCOPE.md","docs\09-admin\ADMIN_USER_JOURNEYS.md","docs\09-admin\ROLE_MODEL_PLAN.md",
  "docs\09-admin\RECORD_REVIEW_WORKFLOW.md","docs\09-admin\EXPORT_AND_DELETION_WORKFLOW.md","docs\09-admin\FUTURE_VOLUNTEER_PLATFORM_BOUNDARY.md",
  "docs\10-technical-architecture\STACK_DECISION_FRAMEWORK.md","docs\10-technical-architecture\SYSTEM_CONTEXT.md",
  "docs\10-technical-architecture\ENVIRONMENT_MODEL.md","docs\10-technical-architecture\ERROR_HANDLING.md",
  "docs\10-technical-architecture\ANALYTICS_PLAN.md","docs\10-technical-architecture\CONTENT_STORAGE_PLAN.md",
  "docs\10-technical-architecture\INTEGRATION_BOUNDARIES.md",
  "docs\11-security-privacy\THREAT_MODEL.md","docs\11-security-privacy\PRIVACY_MODEL.md","docs\11-security-privacy\PUBLIC_PRIVATE_DATA_BOUNDARY.md",
  "docs\11-security-privacy\ADMIN_ACCESS_SECURITY.md","docs\11-security-privacy\CONSENT_AND_COMMUNICATION_RULES.md",
  "docs\11-security-privacy\INCIDENT_RESPONSE_PLAN.md",
  "docs\12-accessibility\ACCESSIBILITY_STANDARD.md","docs\12-accessibility\CONTENT_ACCESSIBILITY_RULES.md",
  "docs\12-accessibility\FORM_ACCESSIBILITY_RULES.md","docs\12-accessibility\MAP_AND_DATA_ALTERNATIVES.md",
  "docs\12-accessibility\ACCESSIBILITY_ACCEPTANCE_CHECKLIST.md",
  "docs\13-testing\MASTER_TEST_PLAN.md","docs\13-testing\USER_ACCEPTANCE_TESTS.md","docs\13-testing\CONTENT_AND_CITATION_TESTS.md",
  "docs\13-testing\FORM_AND_DATA_TESTS.md","docs\13-testing\ACCESSIBILITY_TESTS.md","docs\13-testing\SECURITY_TESTS.md",
  "docs\13-testing\H_DRIVE_COMPLIANCE_TEST.md",
  "docs\14-deployment\GITHUB_SETUP.md","docs\14-deployment\NETLIFY_SETUP.md","docs\14-deployment\ENVIRONMENT_VARIABLE_PLAN.md",
  "docs\14-deployment\DEPLOYMENT_RETURN_FORMAT.md","docs\14-deployment\ROLLBACK_PLAN.md","docs\14-deployment\DOMAIN_AND_DNS_PLAN.md",
  "docs\15-launch\LAUNCH_CHECKLIST.md","docs\15-launch\24_HOUR_SPRINT_PLAN.md","docs\15-launch\LAUNCH_CONTENT_FREEZE.md",
  "docs\15-launch\LEGAL_VERIFICATION_GATE.md","docs\15-launch\SOFT_LAUNCH_PLAN.md","docs\15-launch\POST_LAUNCH_OBSERVATION_PLAN.md",
  "docs\16-future-expansion\VOLUNTEER_MANAGEMENT_ROADMAP.md","docs\16-future-expansion\FIELD_ORGANIZING_ROADMAP.md",
  "docs\16-future-expansion\REFERENDUM_READINESS_ROADMAP.md","docs\16-future-expansion\LEGISLATIVE_ACTION_NETWORK_ROADMAP.md",
  "docs\16-future-expansion\TRAINING_AND_TOWN_HALL_ROADMAP.md","docs\16-future-expansion\FUTURE_FEATURE_REGISTER.md"
)

$requiredHeadings = @(
  "## Document status","## Purpose","## Scope","## Out of scope","## Dependencies",
  "## Decisions already made","## Open questions","## Required outputs","## Acceptance criteria",
  "## Documentation-gate impact","## Related documents"
)

foreach ($f in ($requiredRoot + $requiredScripts + $requiredJson + $requiredPlanning)) {
  $p = Join-Path $Root $f
  if (-not (Test-Path -LiteralPath $p)) { Fail "Missing required file: $f"; continue }
  if ((Get-Item -LiteralPath $p).Length -lt 40) { Fail "File too short: $f" }
}

foreach ($f in $requiredPlanning) {
  $text = Get-Content (Join-Path $Root $f) -Raw
  foreach ($h in $requiredHeadings) {
    if ($text -notmatch [regex]::Escape($h)) { Fail "Missing heading '$h' in $f" }
  }
}

foreach ($jf in $requiredJson + @(".project\BUILD_STATE.json",".project\DOCUMENTATION_GATE.json",".project\PROJECT_MANIFEST.json")) {
  try { $null = Get-Content (Join-Path $Root $jf) -Raw | ConvertFrom-Json }
  catch { Fail "Invalid JSON: $jf — $($_.Exception.Message)" }
}

$build = Get-Content (Join-Path $Root ".project\BUILD_STATE.json") -Raw | ConvertFrom-Json
$gate = Get-Content (Join-Path $Root ".project\DOCUMENTATION_GATE.json") -Raw | ConvertFrom-Json
$queue = Get-Content (Join-Path $Root ".project\SLICE_QUEUE.json") -Raw | ConvertFrom-Json
$progress = Get-Content (Join-Path $Root ".project\PROGRESS_SNAPSHOT.json") -Raw | ConvertFrom-Json

if ($gate.overallGate -ne "closed") { Fail "Documentation gate must remain closed" }
if ($gate.implementationAuthorized -ne $false) { Fail "Implementation must remain unauthorized" }
if ($queue.implementationAuthorized -eq $true) { Fail "SLICE_QUEUE implementationAuthorized must be false" }
if ($build.documentationGate -notmatch "(?i)closed") { Fail "BUILD_STATE documentationGate must be CLOSED" }
if ($build.implementationAuthority -notmatch "(?i)not.?authorized") { Fail "BUILD_STATE implementationAuthority invalid" }

# Phase statuses / queue progression
if ($queue.completedSlices -notcontains "CITIZENS-PHASE-NEGATIVE-1-GOVERNANCE-AND-H-DRIVE-CONTROL-1.0") {
  Fail "Phase -1 slice missing from completedSlices"
}
$active = [string]$queue.activeSlice
$next = [string]$queue.nextReadySlice
$completed = @($queue.completedSlices)

if ($completed -contains "CITIZENS-PHASE-1B-ARKANSAS-CONSTITUTIONAL-AND-STATUTORY-RESEARCH-1.0") {
  if ($next -ne "CITIZENS-PHASE-1C-HAWAII-LEGISLATIVE-CASE-STUDY-1.0") {
    Fail "After Phase 1B complete, nextReadySlice must be Phase 1C"
  }
} elseif ($completed -contains "CITIZENS-PHASE-1A-CITIZENS-UNITED-PRIMARY-RESEARCH-1.0") {
  if ($next -ne "CITIZENS-PHASE-1B-ARKANSAS-CONSTITUTIONAL-AND-STATUTORY-RESEARCH-1.0") {
    Fail "After Phase 1A complete, nextReadySlice must be Phase 1B"
  }
} elseif ($completed -contains "CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0") {
  if ($next -ne "CITIZENS-PHASE-1A-CITIZENS-UNITED-PRIMARY-RESEARCH-1.0") {
    Fail "After Phase 0 complete, nextReadySlice must be Phase 1A"
  }
} elseif ($build.currentPhase -match "Phase 0" -and $build.currentPhase -notmatch "complete") {
  if ($active -ne "CITIZENS-PHASE-0-MASTER-DOCUMENTATION-FOUNDATION-1.0") {
    Fail "Active slice must be Phase 0 while incomplete"
  }
}

$prohibited = @("src","app","pages","components","public","api","database","prisma","netlify\functions","node_modules",".next","dist","build","package.json")
foreach ($d in $prohibited) {
  if (Test-Path (Join-Path $Root $d)) { Fail "Prohibited path exists: $d" }
}

# Future expansion deferred language
Get-ChildItem (Join-Path $Root "docs\16-future-expansion") -Filter *.md | Where-Object Name -ne "README.md" | ForEach-Object {
  $t = Get-Content $_.FullName -Raw
  if ($t -notmatch "(?i)deferred|not authorized for launch") {
    Fail "Future-expansion doc missing deferred language: $($_.Name)"
  }
}

# Research docs must not claim current research completion (allow negation / criteria language)
Get-ChildItem (Join-Path $Root "docs\02-research") -Filter *.md | Where-Object Name -ne "README.md" | ForEach-Object {
  $lines = Get-Content $_.FullName
  foreach ($line in $lines) {
    if ($line -match '(?i)(research is complete|research complete\b|all claims verified)') {
      if ($line -match '(?i)(does not|do not|not claim|no .+claim|not mean|not authorize|gate remains|future work|not yet|incomplete|unstarted)') {
        continue
      }
      if ($line -match '(?i)(when .+ is complete|defines when|completion standard|criteria)') {
        continue
      }
      Fail "Research doc improperly claims completion: $($_.Name) :: $($line.Trim())"
      break
    }
  }
}

$sitemap = Get-Content (Join-Path $Root "docs\04-information-architecture\PROVISIONAL_SITE_MAP.md") -Raw
if ($sitemap -notmatch "(?i)provisional") { Fail "Site map must be marked provisional" }

$contentStatus = Get-Content (Join-Path $Root "CONTENT_STATUS.md") -Raw
if ($contentStatus -match "(?i)\|\s*verified\s*\|" -or $contentStatus -match "(?i)legally verified") {
  # allow column headers mentioning Legal review but not verified status values for pages
  if ($contentStatus -match "(?i)Legal review\s*\|\s*[^\n]*verified") {
    Fail "CONTENT_STATUS appears to mark pages legally verified before research"
  }
}

# Registry agreement (lightweight): JSON count vs markdown presence of DOCUMENTATION_REGISTRY
$regJson = Get-Content (Join-Path $Root ".project\DOCUMENTATION_REGISTRY.json") -Raw | ConvertFrom-Json
$regMd = Get-Content (Join-Path $Root "DOCUMENTATION_REGISTRY.md") -Raw
if (-not $regJson.documents -or $regJson.documents.Count -lt 50) { Fail "DOCUMENTATION_REGISTRY.json too small" }
if ($regMd -notmatch "Document ID" -and $regMd -notmatch "DOC-") { Fail "DOCUMENTATION_REGISTRY.md missing registry structure" }

# Progress evidence bounds
if ($progress.domains.implementation -gt 0) { Fail "Implementation progress must be 0 in Phase 0" }
if ($progress.domains.governance -lt 100) { Fail "Governance progress should be 100" }
if ($progress.domains.launchReadiness -gt 25) { Fail "Launch readiness too high for Phase 0 evidence" }

# Handoff alignment
$handoff = Get-Content (Join-Path $Root "docs\19-handoffs\CURRENT_THREAD_HANDOFF.md") -Raw
if ($handoff -notmatch [regex]::Escape([string]$queue.nextReadySlice) -and $build.currentPhase -match "complete") {
  Fail "Handoff next slice does not match SLICE_QUEUE nextReadySlice"
}
if ($handoff -notmatch "(?i)CLOSED") { Fail "Handoff missing CLOSED gate" }
if ($handoff -notmatch "(?i)NOT AUTHORIZED") { Fail "Handoff missing NOT AUTHORIZED" }

# Accidental absolute C:\ project paths in .project JSON values
foreach ($jf in $requiredJson) {
  $raw = Get-Content (Join-Path $Root $jf) -Raw
  if ($raw -match '(?i)":\s*"C:\\') { Fail "C:\\ path value in $jf" }
}

$ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss K"
$status = if ($failures.Count -eq 0) { "PASS" } else { "FAIL" }
$failMd = if ($failures.Count) { ($failures | ForEach-Object { "- $_" }) -join "`n" } else { "- None" }
@"
# Phase 0 Documentation Foundation Validation

- **Status:** $status
- **Checked:** $ts
- **Canonical root:** $Root
- **Documentation gate:** CLOSED
- **Implementation:** NOT AUTHORIZED

## Failures

$failMd
"@ | Set-Content (Join-Path $Root "reports\PHASE_0_DOCUMENTATION_FOUNDATION_VALIDATION.md") -Encoding UTF8

Write-Host "DOCUMENTATION FOUNDATION VALIDATION: $status"
foreach ($f in $failures) { Write-Host "  FAIL: $f" }
if ($failures.Count -gt 0) { exit 1 }
exit 0
