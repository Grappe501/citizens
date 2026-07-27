#Requires -Version 5.1
<#
.SYNOPSIS
  Enter the Citizens H-drive-only workspace (process-scoped).

.DESCRIPTION
  Sets TEMP/TMP/cache paths under H:\citizens for this process only.
  Does not modify machine-wide or user-wide environment variables.
  Does not require administrative permissions.
  Does not delete existing files.
  Does not install package managers.
#>

$ErrorActionPreference = "Stop"

$CanonicalRoot = "H:\citizens"

if (-not (Test-Path -LiteralPath "H:\")) {
  throw "H drive unavailable. Citizens requires H:\citizens."
}

if (-not (Test-Path -LiteralPath $CanonicalRoot)) {
  throw "Project root unavailable: $CanonicalRoot"
}

$resolved = (Resolve-Path -LiteralPath $CanonicalRoot).Path
if ($resolved -notmatch '^[Hh]:\\') {
  throw "Canonical root resolves outside H:\ ($resolved)"
}

$paths = @{
  temp              = Join-Path $CanonicalRoot "temp"
  logs              = Join-Path $CanonicalRoot "logs"
  cacheRoot         = Join-Path $CanonicalRoot "cache"
  npmCache          = Join-Path $CanonicalRoot "cache\npm"
  pnpmStore         = Join-Path $CanonicalRoot "cache\pnpm"
  yarnCache         = Join-Path $CanonicalRoot "cache\yarn"
  netlifyCache      = Join-Path $CanonicalRoot "cache\netlify"
  playwrightBrowsers= Join-Path $CanonicalRoot "cache\playwright"
  testCache         = Join-Path $CanonicalRoot "cache\test"
}

foreach ($p in $paths.Values) {
  if (-not (Test-Path -LiteralPath $p)) {
    New-Item -ItemType Directory -Path $p -Force | Out-Null
  }
}

# Process-scoped only
$env:TEMP = $paths.temp
$env:TMP = $paths.temp
$env:TMPDIR = $paths.temp
$env:npm_config_cache = $paths.npmCache
$env:NPM_CONFIG_CACHE = $paths.npmCache
$env:PNPM_STORE_PATH = $paths.pnpmStore
$env:PNPM_HOME = Join-Path $paths.cacheRoot "pnpm-home"
$env:YARN_CACHE_FOLDER = $paths.yarnCache
$env:NETLIFY_HOME = $paths.netlifyCache
$env:PLAYWRIGHT_BROWSERS_PATH = $paths.playwrightBrowsers
$env:CITIZENS_TEST_CACHE = $paths.testCache
$env:CITIZENS_LOG_DIR = $paths.logs
$env:CITIZENS_PROJECT_ROOT = $CanonicalRoot
$env:CITIZENS_H_DRIVE_ONLY = "1"

Set-Location -LiteralPath $CanonicalRoot

Write-Host "Citizens workspace active (process-scoped)."
Write-Host "  Root:       $CanonicalRoot"
Write-Host "  TEMP/TMP:   $($env:TEMP)"
Write-Host "  npm cache:  $($env:npm_config_cache)"
Write-Host "  pnpm store: $($env:PNPM_STORE_PATH)"
Write-Host "  yarn cache: $($env:YARN_CACHE_FOLDER)"
Write-Host "  Netlify:    $($env:NETLIFY_HOME)"
Write-Host "  Playwright: $($env:PLAYWRIGHT_BROWSERS_PATH)"
Write-Host "  Test cache: $($env:CITIZENS_TEST_CACHE)"
Write-Host "  Logs:       $($env:CITIZENS_LOG_DIR)"
