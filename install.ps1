<#
.SYNOPSIS
    Installs inkos-k-overlay skill into supported AI agent harnesses on Windows.

.EXAMPLE
    .\install.ps1

.EXAMPLE
    .\install.ps1 -All -Copy
#>
[CmdletBinding()]
param(
    [string[]]$Targets = @('antigravity', 'deepseek-harness', 'opencode', 'claude', 'codex'),
    [switch]$Copy,
    [switch]$All
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$skillRoot = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }
$skillName = 'inkos-k-overlay'

$targetMap = @{
    'antigravity'      = Join-Path $env:USERPROFILE '.gemini\config\skills'
    'deepseek-harness' = Join-Path $env:USERPROFILE '.dsh\skills'
    'opencode'         = Join-Path $env:USERPROFILE '.config\opencode\skills'
    'claude'           = Join-Path $env:USERPROFILE '.claude\skills'
    'codex'            = Join-Path $env:USERPROFILE '.codex\skills'
}

$installed = New-Object System.Collections.Generic.List[string]
$skipped = New-Object System.Collections.Generic.List[string]

foreach ($t in $Targets) {
    if (-not $targetMap.ContainsKey($t)) {
        Write-Warning "Unknown target: $t (skipped)"
        $skipped.Add("$t (unknown)")
        continue
    }

    $skillsParent = $targetMap[$t]
    $harnessRoot = Split-Path -Parent $skillsParent

    if (-not $All -and -not (Test-Path -LiteralPath $harnessRoot)) {
        $skipped.Add("$t ($harnessRoot not found)")
        continue
    }

    if (-not (Test-Path -LiteralPath $skillsParent)) {
        New-Item -ItemType Directory -Path $skillsParent -Force | Out-Null
    }

    $dest = Join-Path $skillsParent $skillName
    if (Test-Path -LiteralPath $dest) {
        Remove-Item -LiteralPath $dest -Recurse -Force
    }

    $linked = $false
    if (-not $Copy) {
        try {
            New-Item -ItemType Junction -Path $dest -Target $skillRoot | Out-Null
            $linked = $true
            $installed.Add("$t -> $dest (junction)")
        } catch {
            Write-Warning "Junction failed for $t ($($_.Exception.Message)); falling back to copy."
        }
    }

    if (-not $linked) {
        New-Item -ItemType Directory -Path $dest -Force | Out-Null
        foreach ($item in @('SKILL.md', 'README.md', 'references')) {
            $srcItem = Join-Path $skillRoot $item
            if (Test-Path -LiteralPath $srcItem) {
                Copy-Item -LiteralPath $srcItem -Destination $dest -Recurse -Force
            }
        }
        $installed.Add("$t -> $dest (copy)")
    }
}

Write-Host ''
Write-Host '== inkos-k-overlay install summary ==' -ForegroundColor Cyan
foreach ($line in $installed) { Write-Host "  [ok]   $line" -ForegroundColor Green }
foreach ($line in $skipped)   { Write-Host "  [skip] $line" -ForegroundColor DarkGray }
