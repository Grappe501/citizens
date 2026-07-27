#Requires -Version 5.1
<#
.SYNOPSIS
  Run a command under the Citizens H-drive-only environment.

.EXAMPLE
  .\scripts\run-with-h-drive.ps1 npm install
  .\scripts\run-with-h-drive.ps1 git status
#>

$ErrorActionPreference = "Stop"

$ProjectRoot = "H:\citizens"
$EnvScript   = Join-Path $ProjectRoot "scripts\h-drive-env.ps1"

if (-not (Test-Path -LiteralPath $EnvScript)) {
  throw "Missing H-drive env script: $EnvScript"
}

. $EnvScript

if ($args.Count -eq 0) {
  Write-Host "H-drive environment loaded. No command supplied."
  Write-Host "Usage: .\scripts\run-with-h-drive.ps1 <command> [args...]"
  exit 0
}

$commandLine = $args -join " "
Write-Host "Running under H-drive env: $commandLine"
& cmd.exe /c $commandLine
exit $LASTEXITCODE
