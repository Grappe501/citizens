#Requires -Version 5.1
<#
.SYNOPSIS
  Sync generated status sections from machine-readable project state.
#>
$ErrorActionPreference = "Stop"
$Root = "H:\citizens"
Set-Location $Root

function Read-Json([string]$Rel) {
  $path = Join-Path $Root $Rel
  if (-not (Test-Path $path)) { throw "Missing JSON: $Rel" }
  try { return (Get-Content $path -Raw | ConvertFrom-Json) }
  catch { throw "Invalid JSON: $Rel — $($_.Exception.Message)" }
}

$build = Read-Json ".project\BUILD_STATE.json"
$queue = Read-Json ".project\SLICE_QUEUE.json"
$progress = Read-Json ".project\PROGRESS_SNAPSHOT.json"
$gate = Read-Json ".project\DOCUMENTATION_GATE.json"

if ($gate.overallGate -ne "closed") { throw "Refusing sync: documentation gate is not closed" }
if ($gate.implementationAuthorized -ne $false) { throw "Refusing sync: implementationAuthorized is not false" }

function Format-Bar([int]$Pct) {
  $filled = [math]::Max(0, [math]::Min(10, [int][math]::Round($Pct / 10.0)))
  $empty = 10 - $filled
  return ("[" + ("#" * $filled) + ("-" * $empty) + "]")
}

$bars = @(
  "Governance               $(Format-Bar $progress.domains.governance) $($progress.domains.governance)%",
  "Research                 $(Format-Bar $progress.domains.research) $($progress.domains.research)%",
  "Legal verification       $(Format-Bar $progress.domains.legalVerification) $($progress.domains.legalVerification)%",
  "Content architecture     $(Format-Bar $progress.domains.contentArchitecture) $($progress.domains.contentArchitecture)%",
  "UX architecture          $(Format-Bar $progress.domains.uxArchitecture) $($progress.domains.uxArchitecture)%",
  "Visual design            $(Format-Bar $progress.domains.visualDesign) $($progress.domains.visualDesign)%",
  "Data architecture        $(Format-Bar $progress.domains.dataArchitecture) $($progress.domains.dataArchitecture)%",
  "Forms                    $(Format-Bar $progress.domains.forms) $($progress.domains.forms)%",
  "Admin planning           $(Format-Bar $progress.domains.adminPlanning) $($progress.domains.adminPlanning)%",
  "Technical architecture   $(Format-Bar $progress.domains.technicalArchitecture) $($progress.domains.technicalArchitecture)%",
  "Security and privacy     $(Format-Bar $progress.domains.securityAndPrivacy) $($progress.domains.securityAndPrivacy)%",
  "Accessibility            $(Format-Bar $progress.domains.accessibility) $($progress.domains.accessibility)%",
  "Testing                  $(Format-Bar $progress.domains.testing) $($progress.domains.testing)%",
  "Deployment               $(Format-Bar $progress.domains.deployment) $($progress.domains.deployment)%",
  "Implementation           $(Format-Bar $progress.domains.implementation) $($progress.domains.implementation)%",
  "Launch readiness         $(Format-Bar $progress.domains.launchReadiness) $($progress.domains.launchReadiness)%"
) -join "`n"

function Update-MarkedSection([string]$Path, [string]$Begin, [string]$End, [string]$Body) {
  $full = Join-Path $Root $Path
  if (-not (Test-Path $full)) { throw "Missing file for sync: $Path" }
  $text = Get-Content $full -Raw
  $pattern = "(?s)$([regex]::Escape($Begin)).*?$([regex]::Escape($End))"
  if ($text -notmatch $pattern) {
    Write-Host "WARN: markers not found in $Path — appending generated section"
    $text = $text.TrimEnd() + "`n`n$Begin`n$Body`n$End`n"
  } else {
    $replacement = "$Begin`n$Body`n$End"
    $text = [regex]::Replace($text, $pattern, [System.Text.RegularExpressions.MatchEvaluator]{ param($m) $replacement })
  }
  if ($text -match "(?i)IMPLEMENTATION:\s*AUTHORIZED" -and $text -notmatch "(?i)NOT AUTHORIZED") {
    throw "Refusing to write authorization language into $Path"
  }
  Set-Content -Path $full -Value $text -Encoding UTF8
}

$queueBody = @"
Active slice: $($queue.activeSlice)
Next ready slice: $($queue.nextReadySlice)
Completed count: $($queue.completedSlices.Count)
Queued count: $($queue.queuedSlices.Count)
Blocked count: $($queue.blockedSlices.Count)
Implementation authorized: false
Documentation gate: CLOSED
Synced from: .project/SLICE_QUEUE.json
"@

$launchBody = @"
Overall launch readiness (evidence-based): $($progress.domains.launchReadiness)%
Documentation gate: CLOSED
Implementation authorization: NOT AUTHORIZED
GitHub remote: $($build.remoteState.githubRemote)
Netlify: $($build.deploymentState.netlify)
Synced from: .project/PROGRESS_SNAPSHOT.json and BUILD_STATE.json

Progress bars:
$bars
"@

$statusBody = @"
Project: Citizens
Canonical root: H:\citizens
Current phase: $($build.currentPhase)
Current slice: $($build.currentSlice)
Documentation gate: CLOSED
Implementation authorization: NOT AUTHORIZED
Next recommended slice: $($queue.nextReadySlice)
Synced from machine-readable state on $(Get-Date -Format "yyyy-MM-dd HH:mm:ss K")

Progress bars:
$bars
"@

Update-MarkedSection "BUILD_QUEUE.md" "<!-- BEGIN GENERATED: BUILD_QUEUE -->" "<!-- END GENERATED: BUILD_QUEUE -->" $queueBody
Update-MarkedSection "LAUNCH_READINESS.md" "<!-- BEGIN GENERATED: LAUNCH_READINESS -->" "<!-- END GENERATED: LAUNCH_READINESS -->" $launchBody

# PROJECT_STATUS: replace or insert generated block
$psPath = Join-Path $Root "PROJECT_STATUS.md"
$ps = Get-Content $psPath -Raw
$begin = "<!-- BEGIN GENERATED: PROJECT_STATUS -->"
$end = "<!-- END GENERATED: PROJECT_STATUS -->"
if ($ps -notmatch [regex]::Escape($begin)) {
  $ps = $begin + "`n" + $statusBody + "`n" + $end + "`n`n" + $ps
  Set-Content $psPath -Value $ps -Encoding UTF8
} else {
  Update-MarkedSection "PROJECT_STATUS.md" $begin $end $statusBody
}

Write-Host "SYNC COMPLETE"
Write-Host "Gate remains CLOSED; implementation remains NOT AUTHORIZED"
exit 0
