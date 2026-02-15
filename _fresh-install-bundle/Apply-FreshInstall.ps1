#Requires -Version 5.1
<#
.SYNOPSIS
  Restore Cursor + Comet MCP collaboration setup from fresh-install bundle.

.DESCRIPTION
  Copies rules and skills to %USERPROFILE%\.cursor\, backs up existing files,
  and generates mcp.json from template. Prompts for comet-mcp-enhanced path.

.PARAMETER WhatIf
  Dry run: show what would be copied without making changes.

.EXAMPLE
  .\Apply-FreshInstall.ps1
  .\Apply-FreshInstall.ps1 -WhatIf
#>
param([switch]$WhatIf)

$ErrorActionPreference = "Stop"
$bundleRoot = $PSScriptRoot
$cursorDir = Join-Path $env:USERPROFILE ".cursor"
$backupDir = Join-Path $cursorDir "backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')"

$rulesSource = Join-Path $bundleRoot "rules"
$skillsSource = Join-Path $bundleRoot "skills"
$mcpTemplate = Join-Path $bundleRoot "mcp.json.template"

# Validate source paths
foreach ($p in @($rulesSource, $skillsSource, $mcpTemplate)) {
    if (-not (Test-Path $p)) {
        Write-Error "Missing: $p"
    }
}

Write-Host "Fresh Install Bundle — Cursor + Comet MCP" -ForegroundColor Cyan
Write-Host "Bundle: $bundleRoot"
Write-Host "Target: $cursorDir"
if ($WhatIf) {
    Write-Host "`n[WhatIf] Dry run - no changes will be made.`n" -ForegroundColor Yellow
}

# Create target dirs
$rulesDest = Join-Path $cursorDir "rules"
$skillsDest = Join-Path $cursorDir "skills"
if (-not $WhatIf) {
    New-Item -ItemType Directory -Path $rulesDest -Force | Out-Null
    New-Item -ItemType Directory -Path $skillsDest -Force | Out-Null
}

# Backup existing
$mcpPath = Join-Path $cursorDir "mcp.json"
if ((Test-Path $mcpPath) -and -not $WhatIf) {
    New-Item -ItemType Directory -Path $backupDir -Force | Out-Null
    Copy-Item $mcpPath (Join-Path $backupDir "mcp.json") -Force
    Write-Host "Backed up mcp.json to $backupDir"
}
if ((Test-Path $rulesDest) -and -not $WhatIf) {
    if (-not (Test-Path $backupDir)) { New-Item -ItemType Directory -Path $backupDir -Force | Out-Null }
    $rulesBackup = Join-Path $backupDir "rules"
    if (-not (Test-Path $rulesBackup)) {
        Copy-Item $rulesDest $rulesBackup -Recurse -Force
        Write-Host "Backed up rules to $backupDir\rules"
    }
}

# Copy rules
Get-ChildItem $rulesSource -Filter "*.md" | ForEach-Object {
    $dest = Join-Path $rulesDest $_.Name
    if ($WhatIf) {
        Write-Host "[WhatIf] Would copy: $($_.Name) -> $dest"
    } else {
        Copy-Item $_.FullName $dest -Force
        Write-Host "Copied: $($_.Name)"
    }
}

# Copy skills
$cometSkillDest = Join-Path $skillsDest "comet-perplexity"
if (-not $WhatIf) {
    New-Item -ItemType Directory -Path $cometSkillDest -Force | Out-Null
}
$skillFile = Join-Path $skillsSource "comet-perplexity\SKILL.md"
if (Test-Path $skillFile) {
    $skillDest = Join-Path $cometSkillDest "SKILL.md"
    if ($WhatIf) {
        Write-Host "[WhatIf] Would copy: skills/comet-perplexity/SKILL.md -> $skillDest"
    } else {
        Copy-Item $skillFile $skillDest -Force
        Write-Host "Copied: skills/comet-perplexity/SKILL.md"
    }
}

# mcp.json — prompt for paths
$cometEnhancedPath = "C:\Users\admin\comet-mcp-enhanced\dist\index.js"
$cometAutoPath = "C:\Users\admin\.cursor\comet-auto-space.js"

if (-not $WhatIf) {
    Write-Host "`nMCP paths (press Enter to keep default):" -ForegroundColor Cyan
    $input1 = Read-Host "comet-mcp-enhanced path [$cometEnhancedPath]"
    if ($input1) { $cometEnhancedPath = $input1.Trim() }
    $input2 = Read-Host "comet-auto-space.js path [$cometAutoPath]"
    if ($input2) { $cometAutoPath = $input2.Trim() }

    $content = Get-Content $mcpTemplate -Raw
    $content = $content -replace '\{\{COMET_MCP_ENHANCED_PATH\}\}', ($cometEnhancedPath -replace '\\', '\\\\')
    $content = $content -replace '\{\{COMET_AUTO_SPACE_PATH\}\}', ($cometAutoPath -replace '\\', '\\\\')
    $content = $content -replace '\{\{YOUR_GITHUB_TOKEN\}\}', 'YOUR_GITHUB_TOKEN_HERE'
    Set-Content -Path $mcpPath -Value $content -Encoding UTF8
    Write-Host "`nWrote mcp.json. Edit to add GITHUB_PERSONAL_ACCESS_TOKEN if needed."
}

Write-Host "`nDone. Restart Cursor (Ctrl+Shift+P -> Developer: Reload Window) to apply." -ForegroundColor Green
