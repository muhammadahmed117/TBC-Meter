<#
run_flutter_device.ps1
Purpose:
  - Navigate to the specified Flutter project folder
  - Run `flutter clean`
  - Run `flutter pub get`
  - Detect a connected Android device (prefers Realme/C25s)
  - Run the app on the detected device

Usage:
  Update `$projectPath` below if needed, then run:
    powershell -ExecutionPolicy Bypass -File .\run_flutter_device.ps1
#>

## --- Configuration: set your project path here ---
$projectPath = 'C:\Users\Ahmed\Projects\flutter_tbc_app_final'

function FailAndExit([string]$msg, [int]$code = 1) {
    Write-Error $msg
    exit $code
}

Write-Host "Checking project path: $projectPath" -ForegroundColor Cyan
if (-not (Test-Path -Path $projectPath -PathType Container)) {
    FailAndExit "Project folder not found: $projectPath"
}

$pubspec = Join-Path $projectPath 'pubspec.yaml'
if (-not (Test-Path -Path $pubspec -PathType Leaf)) {
    FailAndExit "pubspec.yaml not found in project folder: $projectPath`nMake sure the project path is correct."
}

Push-Location $projectPath
Write-Host "Working directory: $(Get-Location)" -ForegroundColor Cyan

Write-Host "Running: flutter clean" -ForegroundColor Yellow
& flutter clean
if ($LASTEXITCODE -ne 0) {
    FailAndExit "flutter clean failed (exit code $LASTEXITCODE)." $LASTEXITCODE
}

Write-Host "Running: flutter pub get" -ForegroundColor Yellow
& flutter pub get
if ($LASTEXITCODE -ne 0) {
    FailAndExit "flutter pub get failed (exit code $LASTEXITCODE)." $LASTEXITCODE
}

Write-Host "Detecting connected devices..." -ForegroundColor Yellow
$deviceId = $null
try {
    $raw = & flutter devices --machine 2>$null
    if ($raw) {
        $devices = $raw | ConvertFrom-Json
        $match = $devices | Where-Object { $_.name -match 'Realme|C25s' } | Select-Object -First 1
        if (-not $match) { $match = $devices | Where-Object { $_.platform -match 'android' } | Select-Object -First 1 }
        if ($match) { $deviceId = $match.id; Write-Host "Selected device: $($match.name) [$deviceId]" -ForegroundColor Green }
    }
}
catch {
    Write-Host "--machine JSON parsing failed, will parse text output instead." -ForegroundColor DarkYellow
}

if (-not $deviceId) {
    $text = & flutter devices 2>$null
    $lines = $text -split "`n"
    $foundLine = $null
    foreach ($line in $lines) {
        if ($line -match 'Realme|C25s' -and $line -match '^([\S]+)\s+device') { $foundLine = $line; break }
    }
    if (-not $foundLine) {
        foreach ($line in $lines) {
            if ($line -match '\s+device\s' -and $line -match 'android') { $foundLine = $line; break }
        }
    }
    if ($foundLine -and $foundLine -match '^([\S]+)') { $deviceId = $matches[1]; Write-Host "Selected device (text): $foundLine" -ForegroundColor Green }
}

if (-not $deviceId) {
    Pop-Location
    FailAndExit "No matching Android device found. Ensure your Realme device is connected and authorized. Run 'flutter devices' to verify."
}

Write-Host "Running app on device id: $deviceId" -ForegroundColor Yellow
& flutter run -d $deviceId
$rc = $LASTEXITCODE

Pop-Location
if ($rc -ne 0) { FailAndExit "flutter run exited with code $rc" $rc }
Write-Host "App launched successfully on device $deviceId" -ForegroundColor Green
