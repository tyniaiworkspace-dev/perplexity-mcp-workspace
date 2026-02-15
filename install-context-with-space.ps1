# Enhanced Context Installer with Auto Space Creation
# Installs project context AND creates dedicated Perplexity Space

param(
    [ValidateSet("Lean", "Minimal")]
    [string]$Version = "Lean",
    
    [switch]$AutoCreateSpace = $true,
    
    [string]$ProjectName = ""
)

Write-Host "`n🚀 Installing Cursor Context with Space Registry" -ForegroundColor Cyan
Write-Host "=" * 60 -ForegroundColor Gray

$projectPath = Get-Location
if (-not $ProjectName) {
    $ProjectName = Split-Path -Leaf $projectPath
}

Write-Host "`nProject: $ProjectName" -ForegroundColor Yellow
Write-Host "Version: $Version" -ForegroundColor Yellow
Write-Host "Auto-create Space: $AutoCreateSpace" -ForegroundColor Yellow

# Step 1: Install context templates
Write-Host "`n📄 Step 1: Installing context templates..." -ForegroundColor Cyan

& "$PSScriptRoot\install-context-fixed.ps1" -Version $Version

if ($LASTEXITCODE -ne 0) {
    Write-Error "Context installation failed"
    exit 1
}

# Step 2: Create/Register Perplexity Space
if ($AutoCreateSpace) {
    Write-Host "`n📦 Step 2: Setting up Perplexity Space..." -ForegroundColor Cyan
    
    # Check if Space already exists
    . "$PSScriptRoot\space-registry\registry-manager.ps1"
    Initialize-SpaceRegistry | Out-Null
    
    $existingSpace = Get-ProjectSpace -ProjectPath $projectPath
    
    if ($existingSpace) {
        Write-Host "  ✓ Space already exists!" -ForegroundColor Green
        Write-Host "  URL: $($existingSpace.spaceUrl)" -ForegroundColor Gray
    } else {
        Write-Host "  Creating new Space for this project..." -ForegroundColor Yellow
        Write-Host "  (This will open browser briefly - it's normal)" -ForegroundColor Gray
        
        try {
            & "$PSScriptRoot\space-registry\New-PerplexitySpace.ps1" `
                -ProjectPath $projectPath `
                -ProjectName $ProjectName
            
            if ($LASTEXITCODE -eq 0) {
                Write-Host "  ✓ Space created and configured!" -ForegroundColor Green
            } else {
                Write-Warning "Space creation failed - you can create one manually later"
                Write-Host "  Use: Set-ProjectSpace -SpaceUrl <url>" -ForegroundColor Gray
            }
        } catch {
            Write-Warning "Space creation encountered an error: $_"
            Write-Host "  You can create Space manually and use Set-ProjectSpace" -ForegroundColor Gray
        }
    }
} else {
    Write-Host "`n⏭️  Step 2: Skipped (Space creation disabled)" -ForegroundColor Gray
}

# Step 3: Summary
Write-Host "`n" + ("=" * 60) -ForegroundColor Gray
Write-Host "✅ Setup Complete!" -ForegroundColor Green
Write-Host ("=" * 60) -ForegroundColor Gray

Write-Host "`n📊 What was installed:" -ForegroundColor Cyan
Write-Host "  ✓ Context files ($Version version)" -ForegroundColor Green
Write-Host "  ✓ Project-memory skill" -ForegroundColor Green
Write-Host "  ✓ Context management rule" -ForegroundColor Green

if ($AutoCreateSpace) {
    Write-Host "  ✓ Perplexity Space (project-specific)" -ForegroundColor Green
    Write-Host "  ✓ MCP configuration (local)" -ForegroundColor Green
}

Write-Host "`n💡 Next steps:" -ForegroundColor Yellow
Write-Host "  1. Fill in context files (ask AI for help)"
Write-Host "  2. Start using Perplexity - searches go to project Space!"
Write-Host "  3. View your Space: Open-ProjectSpace"

Write-Host "`n📚 Useful commands:" -ForegroundColor Cyan
Write-Host "  Get-ProjectSpace          # View this project's Space"
Write-Host "  Get-PerplexitySpaces      # List all registered Spaces"
Write-Host "  Open-ProjectSpace         # Open Space in browser"
Write-Host "  Set-ProjectSpace -Status archived  # Archive when done"

Write-Host "`n🎉 Your project now has organized, auto-managed research!" -ForegroundColor Green
Write-Host ""
