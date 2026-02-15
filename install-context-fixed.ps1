# Simple Cursor Context Installer - Fixed Version
param(
    [string]$Version = "Lean"
)

Write-Host ""
Write-Host "Installing Cursor Context ($Version version)..." -ForegroundColor Cyan

$projectPath = Get-Location
$cursorDir = Join-Path $projectPath ".cursor"
$contextDir = Join-Path $cursorDir "context"
$skillsDir = Join-Path $cursorDir "skills\project-memory"
$rulesDir = Join-Path $cursorDir "rules"

# Create directories
Write-Host "Creating directories..." -ForegroundColor Yellow
New-Item -ItemType Directory -Path $contextDir -Force | Out-Null
New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null
New-Item -ItemType Directory -Path $rulesDir -Force | Out-Null

# Source template path
$templatePath = "$env:USERPROFILE\.cursor\templates\templates\project-context-lean\.cursor"

if ($Version -eq "Lean") {
    # Copy 6 lean files
    Write-Host "Copying Lean template files..." -ForegroundColor Yellow
    $files = @("PROJECT.md", "ARCH.md", "TASKS.md", "PROGRESS.md", "DECISIONS.md", "CONVENTIONS.md")
    foreach ($file in $files) {
        $sourcePath = Join-Path $templatePath "context\$file"
        $destPath = Join-Path $contextDir $file
        if (Test-Path $sourcePath) {
            Copy-Item -Path $sourcePath -Destination $destPath -Force
            Write-Host "  Copied $file" -ForegroundColor Green
        }
    }
} else {
    # Copy minimal single file
    Write-Host "Copying Minimal template..." -ForegroundColor Yellow
    $sourcePath = Join-Path $templatePath "context\CONTEXT.md"
    $destPath = Join-Path $contextDir "CONTEXT.md"
    Copy-Item -Path $sourcePath -Destination $destPath -Force
    Write-Host "  Copied CONTEXT.md" -ForegroundColor Green
}

# Copy skill
Write-Host "Copying skill..." -ForegroundColor Yellow
$skillSource = Join-Path $templatePath "skills\project-memory\SKILL.md"
$skillDest = Join-Path $skillsDir "SKILL.md"
if (Test-Path $skillSource) {
    Copy-Item -Path $skillSource -Destination $skillDest -Force
    Write-Host "  Copied project-memory skill" -ForegroundColor Green
}

# Create simple rule using single-quoted heredoc (NO variable expansion)
Write-Host "Creating rule..." -ForegroundColor Yellow
$ruleContent = @'
# Context Management

Update context files after:
- Feature completion
- Major decisions
- Milestones

Keep files under 500 tokens each.
'@

Set-Content -Path (Join-Path $rulesDir "context-management.md") -Value $ruleContent -Force
Write-Host "  Created context-management rule" -ForegroundColor Green

Write-Host ""
Write-Host "Installation complete!" -ForegroundColor Green
Write-Host "Files installed in: $cursorDir" -ForegroundColor Cyan
Write-Host ""
Write-Host "Try asking: Catch me up on this project" -ForegroundColor Yellow
Write-Host ""
