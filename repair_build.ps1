# Repair Flutter Build
# This script kills active Dart, Flutter, and Chrome processes to release file locks
# and then cleans the build directories.

Write-Host "Stopping active processes..." -ForegroundColor Cyan
Get-Process | Where-Object { $_.ProcessName -match "dart|flutter|chrome" } | ForEach-Object {
    Write-Host "Killing process: $($_.Name) (ID: $($_.Id))" -ForegroundColor Yellow
    Stop-Process -Id $_.Id -Force -ErrorAction SilentlyContinue
}

Write-Host "Removing build and .dart_tool directories..." -ForegroundColor Cyan
$dirs = @("build", ".dart_tool")
foreach ($dir in $dirs) {
    if (Test-Path $dir) {
        Write-Host "Deleting $dir..." -ForegroundColor Yellow
        Remove-Item -Path $dir -Recurse -Force -ErrorAction SilentlyContinue
    }
}

Write-Host "Restoring dependencies..." -ForegroundColor Cyan
flutter pub get

Write-Host "Repair complete!" -ForegroundColor Green
