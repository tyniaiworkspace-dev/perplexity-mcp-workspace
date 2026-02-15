# Apply-CursorCometSetup.ps1
# Copies global Cursor rules from this reinstall-pack into %USERPROFILE%\.cursor\rules\
# Run from the project root (parent of reinstall-pack) or from reinstall-pack's parent.

$ErrorActionPreference = "Stop"
$packDir = $PSScriptRoot
$rulesSource = Join-Path $packDir "global-rules"
$rulesTarget = Join-Path $env:USERPROFILE ".cursor" "rules"

if (-not (Test-Path $rulesSource)) {
    Write-Error "global-rules folder not found at: $rulesSource"
}
if (-not (Test-Path $rulesTarget)) {
    New-Item -ItemType Directory -Path $rulesTarget -Force | Out-Null
    Write-Host "Created: $rulesTarget"
}

$files = @("comet-mcp-usage.md", "user-prompting-patterns.md")
foreach ($f in $files) {
    $src = Join-Path $rulesSource $f
    $dst = Join-Path $rulesTarget $f
    if (Test-Path $src) {
        Copy-Item -Path $src -Destination $dst -Force
        Write-Host "Copied: $f -> $rulesTarget"
    } else {
        Write-Warning "Skip (not found): $f"
    }
}
Write-Host "Done. Restart Cursor if it was open. Check REINSTALL.md for MCP config and verification."
