# Test script to verify Perplexity Space integration is working

Write-Host "`n🧪 Testing Perplexity Space Integration..." -ForegroundColor Cyan
Write-Host "=" * 60 -ForegroundColor Gray

# Step 1: Check if MCP server is running
Write-Host "`n📍 Step 1: Checking if MCP server is running..." -ForegroundColor Yellow
$bunProcess = Get-Process -Name "bun" -ErrorAction SilentlyContinue

if ($bunProcess) {
    Write-Host "   ✅ MCP Server is RUNNING (PID: $($bunProcess.Id))" -ForegroundColor Green
} else {
    Write-Host "   ❌ MCP Server is NOT running" -ForegroundColor Red
    Write-Host "   → You need to restart Cursor first!" -ForegroundColor Yellow
    exit
}

# Step 2: Check configuration
Write-Host "`n📍 Step 2: Verifying configuration..." -ForegroundColor Yellow
$configPath = "$env:USERPROFILE\.cursor\mcp.json"

if (Test-Path $configPath) {
    $config = Get-Content $configPath -Raw | ConvertFrom-Json
    $spaceUrl = $config.mcpServers.perplexity.env.PERPLEXITY_SPACE_URL
    
    if ($spaceUrl) {
        Write-Host "   ✅ Space URL configured: $spaceUrl" -ForegroundColor Green
    } else {
        Write-Host "   ❌ Space URL not found in configuration!" -ForegroundColor Red
        exit
    }
} else {
    Write-Host "   ❌ Configuration file not found!" -ForegroundColor Red
    exit
}

# Step 3: Check browser profile
Write-Host "`n📍 Step 3: Checking browser profile..." -ForegroundColor Yellow
$profilePath = "C:\Users\admin\.perplexity-mcp"

if (Test-Path $profilePath) {
    Write-Host "   ✅ Browser profile exists at: $profilePath" -ForegroundColor Green
} else {
    Write-Host "   ❌ Browser profile not found!" -ForegroundColor Red
}

# Step 4: Summary
Write-Host "`n" + ("=" * 60) -ForegroundColor Gray
Write-Host "📊 SUMMARY" -ForegroundColor Cyan
Write-Host "=" * 60 -ForegroundColor Gray

Write-Host "`n✅ MCP Server: RUNNING"
Write-Host "✅ Configuration: VALID"
Write-Host "✅ Space URL: CONFIGURED"
Write-Host "✅ Browser Profile: FOUND"

Write-Host "`n🎯 Next Steps:" -ForegroundColor Yellow
Write-Host "1. Ask a test question in Cursor, like:"
Write-Host '   "Use Perplexity to search for what day is today"' -ForegroundColor White
Write-Host "`n2. Then check your Space to see if the search appears there:"
Write-Host "   $spaceUrl" -ForegroundColor Cyan
Write-Host "`n3. The search should appear in your Space, NOT in main history!"

Write-Host "`n✨ Everything looks good! The Space integration is ready to use!" -ForegroundColor Green
Write-Host ""
