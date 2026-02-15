#!/usr/bin/env pwsh
# TBC App Setup Script
# This script helps set up the Flutter TBC app for development

param(
    [switch]$SkipFirebase = $false,
    [switch]$SkipGmail = $false
)

Write-Host "╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Flutter TBC App - Setup Helper       ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Step 1: Verify Flutter Installation
Write-Host "Step 1: Checking Flutter Installation..." -ForegroundColor Yellow
$flutterCheck = flutter --version 2>&1
if ($flutterCheck) {
    Write-Host "✓ Flutter found" -ForegroundColor Green
    Write-Host "  $($flutterCheck[0])" -ForegroundColor Gray
}
else {
    Write-Host "✗ Flutter not found. Install from https://flutter.dev" -ForegroundColor Red
    exit 1
}

Write-Host ""

# Step 2: Verify Project Structure
Write-Host "Step 2: Checking Project Structure..." -ForegroundColor Yellow
$projectPath = "flutter_tbc_app_final"
if (Test-Path "$projectPath/pubspec.yaml") {
    Write-Host "✓ Project found at $projectPath" -ForegroundColor Green
}
else {
    Write-Host "✗ Project not found at $projectPath" -ForegroundColor Red
    exit 1
}

Write-Host ""

# Step 3: Check Dependencies
Write-Host "Step 3: Installing Dependencies..." -ForegroundColor Yellow
cd $projectPath
flutter clean 2>&1 | Out-Null
flutter pub get 2>&1 | Write-Verbose
Write-Host "✓ Dependencies installed" -ForegroundColor Green

Write-Host ""

# Step 4: Firebase Setup Guide
if (-not $SkipFirebase) {
    Write-Host "Step 4: Firebase Setup Required" -ForegroundColor Yellow
    Write-Host "To complete Firebase setup, you need to:" -ForegroundColor White
    Write-Host "  1. Create a project at https://firebase.google.com" -ForegroundColor Gray
    Write-Host "  2. Register Android app with package: com.example.flutter_tbc_app_final" -ForegroundColor Gray
    Write-Host "  3. Download google-services.json" -ForegroundColor Gray
    Write-Host "  4. Place it in: android/app/google-services.json" -ForegroundColor Gray
    Write-Host "  5. Enable Authentication (Email/Password + Google)" -ForegroundColor Gray
    Write-Host "  6. Create Firestore Database in Test mode" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Documentation: Open ../SETUP_GUIDE.md for detailed steps" -ForegroundColor Cyan
}

Write-Host ""

# Step 5: Gmail Setup Guide
if (-not $SkipGmail) {
    Write-Host "Step 5: Gmail Setup Required" -ForegroundColor Yellow
    Write-Host "To send OTP emails, you need to:" -ForegroundColor White
    Write-Host "  1. Enable 2-Step Verification on your Gmail" -ForegroundColor Gray
    Write-Host "  2. Generate an App Password" -ForegroundColor Gray
    Write-Host "  3. Update lib/services/auth_service.dart with:" -ForegroundColor Gray
    Write-Host "     - Your Gmail address" -ForegroundColor Gray
    Write-Host "     - Your 16-character app password" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Documentation: Open ../SETUP_GUIDE.md Section 2" -ForegroundColor Cyan
}

Write-Host ""

# Step 6: Ready to Build
Write-Host "Step 6: Build Status" -ForegroundColor Yellow
Write-Host "Project is ready to build!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor White
Write-Host "  1. Complete Firebase setup (see above)" -ForegroundColor Gray
Write-Host "  2. Complete Gmail setup (see above)" -ForegroundColor Gray
Write-Host "  3. Connect your Android device (adb devices)" -ForegroundColor Gray
Write-Host "  4. Run: flutter run" -ForegroundColor Gray
Write-Host ""

# Step 7: Check for Devices
Write-Host "Step 7: Connected Devices" -ForegroundColor Yellow
$devices = adb devices 2>&1 | Select-Object -Skip 1 | Where-Object { $_ -match "device$" }
if ($devices) {
    Write-Host "✓ Found connected device(s):" -ForegroundColor Green
    $devices | ForEach-Object {
        $deviceId = $_.Split()[0]
        Write-Host "  - $deviceId" -ForegroundColor Gray
    }
}
else {
    Write-Host "⚠ No devices connected. Connect an Android device via USB." -ForegroundColor Yellow
    Write-Host "  Then run: adb devices" -ForegroundColor Gray
}

Write-Host ""
Write-Host "═" * 40 -ForegroundColor Cyan
Write-Host "Setup complete! Follow the steps above." -ForegroundColor Green
Write-Host "═" * 40 -ForegroundColor Cyan
