#Requires -Version 5.1
<#
.SYNOPSIS
  Print Citizens project status summary (no secrets).
#>

$ErrorActionPreference = "Continue"
$CanonicalRoot = "H:\citizens"

. (Join-Path $CanonicalRoot "scripts\enter-citizens-workspace.ps1")

$manifestPath = Join-Path $CanonicalRoot ".project\PROJECT_MANIFEST.json"
$buildPath = Join-Path $CanonicalRoot ".project\BUILD_STATE.json"
$manifest = Get-Content $manifestPath -Raw | ConvertFrom-Json
$build = Get-Content $buildPath -Raw | ConvertFrom-Json

$branch = "(no git)"
$remote = "none"
$latest = "(none)"
$dirty = "unknown"
if (Test-Path (Join-Path $CanonicalRoot ".git")) {
  $branch = (git -C $CanonicalRoot branch --show-current)
  $remotes = git -C $CanonicalRoot remote
  if ($remotes) { $remote = "present" } else { $remote = "none" }
  $latest = (git -C $CanonicalRoot log -1 --format="%h %s" 2>$null)
  if (-not $latest) { $latest = "(no commits)" }
  $porcelain = git -C $CanonicalRoot status --porcelain
  if ($porcelain) { $dirty = "dirty" } else { $dirty = "clean" }
}

Write-Host ""
Write-Host "=== Citizens project status ==="
Write-Host "Project name:            $($manifest.projectName)"
Write-Host "Canonical root:          $($manifest.canonicalRoot)"
Write-Host "Current phase:           $($build.currentPhase)"
Write-Host "Current slice:           $($build.currentSlice)"
Write-Host "Documentation gate:      $($build.documentationGate)"
Write-Host "Implementation authority:$($build.implementationAuthority)"
Write-Host "Git branch:              $branch"
Write-Host "Git working tree:        $dirty"
Write-Host "Git remote presence:     $remote"
Write-Host "Latest commit:           $latest"
Write-Host "Next slice:              $($build.nextSlice)"

Write-Host ""
Write-Host "Running H-drive verification..."
& (Join-Path $CanonicalRoot "scripts\verify-h-drive-only.ps1")
$hExit = $LASTEXITCODE
Write-Host "H-drive verification status: $(if ($hExit -eq 0) { 'PASS' } else { 'FAIL' })"

Write-Host ""
Write-Host "Running governance validation..."
& (Join-Path $CanonicalRoot "scripts\validate-governance.ps1")
$gExit = $LASTEXITCODE
Write-Host "Governance validation status: $(if ($gExit -eq 0) { 'PASS' } else { 'FAIL' })"

if ($hExit -ne 0 -or $gExit -ne 0) { exit 1 }
exit 0
