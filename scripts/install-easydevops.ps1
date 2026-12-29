# Installatiescript voor EasyDevOps (Windows)
$ErrorActionPreference = "Stop"

$RepoUrl = "https://github.com/StachZeelenberg/EasyDevOps.git"
$TargetDir = Join-Path $env:USERPROFILE "EasyDevOps-demo"

Write-Host "=== 1. .NET SDK 8 controleren / installeren ===" -ForegroundColor Cyan
if (-not (Get-Command dotnet -ErrorAction SilentlyContinue) -or -not ((dotnet --list-sdks) -match "^8\.")) {
    winget install --id Microsoft.DotNet.SDK.8 -e --accept-source-agreements --accept-package-agreements
} else {
    Write-Host ".NET SDK 8 is al geinstalleerd."
}

Write-Host "=== 2. Git controleren / installeren ===" -ForegroundColor Cyan
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    winget install --id Git.Git -e --accept-source-agreements --accept-package-agreements
} else {
    Write-Host "Git is al geinstalleerd."
}

Write-Host "=== 3. Repository klonen / bijwerken ===" -ForegroundColor Cyan
if (-not (Test-Path $TargetDir)) {
    git clone $RepoUrl $TargetDir
} else {
    Write-Host "Map bestaat al; wijzigingen ophalen..."
    git -C $TargetDir pull
}

Write-Host "=== 4. EasyDevOps Frontend starten ===" -ForegroundColor Cyan
$FrontendDir = Join-Path $TargetDir "frontend\EasyDevOpsFrontend"
dotnet run --project $FrontendDir
