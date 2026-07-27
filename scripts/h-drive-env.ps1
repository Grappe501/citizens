#Requires -Version 5.1
<#
.SYNOPSIS
  H-drive-only environment wrapper for the Citizens project.

.DESCRIPTION
  Sets TEMP, TMP, TMPDIR, and tool caches under H:\citizens so ordinary
  project commands do not intentionally write to C:\.
  Dot-source this script, or invoke via scripts\run-with-h-drive.ps1.

.NOTES
  Project root: H:\citizens
  Protocol: docs/00-governance/H_DRIVE_ONLY_PROTOCOL.md
#>

$ErrorActionPreference = "Stop"

$ProjectRoot = "H:\citizens"

if (-not (Test-Path -LiteralPath $ProjectRoot)) {
  throw "Project root missing: $ProjectRoot"
}

$resolved = (Resolve-Path -LiteralPath $ProjectRoot).Path
if ($resolved -notmatch '^[Hh]:\\') {
  throw "H-drive-only violation: project root resolves outside H:\ ($resolved)"
}

$TempDir   = Join-Path $ProjectRoot "temp"
$CacheRoot = Join-Path $ProjectRoot "cache"
$LogsDir   = Join-Path $ProjectRoot "logs"

$requiredDirs = @(
  $TempDir,
  $LogsDir,
  (Join-Path $CacheRoot "npm"),
  (Join-Path $CacheRoot "pnpm"),
  (Join-Path $CacheRoot "yarn"),
  (Join-Path $CacheRoot "netlify"),
  (Join-Path $CacheRoot "playwright"),
  (Join-Path $CacheRoot "next"),
  (Join-Path $CacheRoot "node-gyp"),
  (Join-Path $CacheRoot "turbo")
)

foreach ($dir in $requiredDirs) {
  if (-not (Test-Path -LiteralPath $dir)) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
  }
}

# OS / shell temporary paths
$env:TEMP   = $TempDir
$env:TMP    = $TempDir
$env:TMPDIR = $TempDir

# npm / node
$env:npm_config_cache = Join-Path $CacheRoot "npm"
$env:NPM_CONFIG_CACHE = Join-Path $CacheRoot "npm"
$env:npm_config_prefer_offline = "false"

# pnpm
$env:PNPM_STORE_PATH = Join-Path $CacheRoot "pnpm"
$env:PNPM_HOME       = Join-Path $CacheRoot "pnpm-home"

# yarn
$env:YARN_CACHE_FOLDER = Join-Path $CacheRoot "yarn"

# Netlify CLI local state
$env:NETLIFY_HOME = Join-Path $CacheRoot "netlify"

# Playwright browsers
$env:PLAYWRIGHT_BROWSERS_PATH = Join-Path $CacheRoot "playwright"

# Next.js / node-gyp / turbo
$env:NEXT_CACHE_DIR   = Join-Path $CacheRoot "next"
$env:npm_config_node_gyp_cache = Join-Path $CacheRoot "node-gyp"
$env:TURBO_CACHE_DIR  = Join-Path $CacheRoot "turbo"

# Project markers
$env:CITIZENS_PROJECT_ROOT = $ProjectRoot
$env:CITIZENS_H_DRIVE_ONLY = "1"

Set-Location -LiteralPath $ProjectRoot

Write-Host "H-drive environment active."
Write-Host "  Project root: $ProjectRoot"
Write-Host "  TEMP:         $($env:TEMP)"
Write-Host "  npm cache:    $($env:npm_config_cache)"
Write-Host "  pnpm store:   $($env:PNPM_STORE_PATH)"
Write-Host "  yarn cache:   $($env:YARN_CACHE_FOLDER)"
Write-Host "  Netlify home: $($env:NETLIFY_HOME)"
Write-Host "  Playwright:   $($env:PLAYWRIGHT_BROWSERS_PATH)"
