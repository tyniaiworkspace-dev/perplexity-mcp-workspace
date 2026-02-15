# Check if Perplexity MCP server is running
Write-Host "`n🔍 Checking for Perplexity MCP Server..." -ForegroundColor Cyan

$bunProcesses = Get-Process -Name "bun" -ErrorAction SilentlyContinue

if ($bunProcesses) {
    Write-Host "`n✅ MCP Server is RUNNING!" -ForegroundColor Green
    Write-Host "`nActive Bun Processes:" -ForegroundColor Yellow
    $bunProcesses | Format-Table Id, ProcessName, StartTime, WorkingSet -AutoSize
    
    Write-Host "`nCommand Line Details:" -ForegroundColor Yellow
    foreach ($proc in $bunProcesses) {
        $cmd = (Get-CimInstance Win32_Process -Filter "ProcessId = $($proc.Id)").CommandLine
        Write-Host "  PID $($proc.Id): $cmd" -ForegroundColor White
    }
} else {
    Write-Host "`n❌ MCP Server is NOT running" -ForegroundColor Red
    Write-Host "This means either:" -ForegroundColor Yellow
    Write-Host "  1. Cursor hasn't been restarted yet" -ForegroundColor White
    Write-Host "  2. The MCP configuration wasn't loaded" -ForegroundColor White
    Write-Host "  3. There's an error in the configuration" -ForegroundColor White
}

Write-Host "`n"
