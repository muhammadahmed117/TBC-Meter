# Google Cloud SDK Setup Script for Windows
# This script downloads, installs, and configures Google Cloud SDK

# Try using Chocolatey first
Write-Host "🔍 Checking for Chocolatey..." -ForegroundColor Yellow
if (Get-Command choco -ErrorAction SilentlyContinue) {
    Write-Host "✅ Chocolatey found! Installing Google Cloud SDK..." -ForegroundColor Green
    choco install google-cloud-sdk -y
    
    # Refresh PATH
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")
}
else {
    Write-Host "⚠️  Chocolatey not found. Please install it first:" -ForegroundColor Yellow
    Write-Host "Run in PowerShell (Admin):" -ForegroundColor Cyan
    Write-Host 'Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString("https://community.chocolatey.org/install.ps1"))' -ForegroundColor White
    exit 1
}

# Set Google Cloud SDK path
$GCLOUD_SDK_PATH = "C:\Program Files\Google\Cloud SDK"
$GCLOUD_BIN = "$GCLOUD_SDK_PATH\bin\gcloud.cmd"

# Check if gcloud is now installed
if (Test-Path $GCLOUD_BIN) {
    Write-Host "✅ Google Cloud SDK is installed at $GCLOUD_SDK_PATH" -ForegroundColor Green
}
else {
    Write-Host "❌ Google Cloud SDK installation failed" -ForegroundColor Red
    exit 1
}



# Add gcloud to PATH for this session
$env:PATH = "$GCLOUD_SDK_PATH\bin;$env:PATH"

Write-Host "`n🔐 Starting Google Cloud Authentication..." -ForegroundColor Yellow
Write-Host "This will open a browser for authentication." -ForegroundColor Cyan

# Initialize gcloud
Write-Host "`n📋 Initializing gcloud..." -ForegroundColor Cyan
& gcloud init

# Authenticate
Write-Host "`n🔑 Authenticating with Google Cloud..." -ForegroundColor Cyan
& gcloud auth login

# Get application default credentials
Write-Host "`n📝 Setting up application default credentials..." -ForegroundColor Cyan
& gcloud auth application-default login

# Verify authentication
Write-Host "`n✅ Verifying authentication..." -ForegroundColor Green
& gcloud auth list
Write-Host "`n📋 Current project configuration:" -ForegroundColor Cyan
& gcloud config list

Write-Host "`n✅ Google Cloud setup complete!" -ForegroundColor Green
Write-Host "Your credentials are ready for use in your Flutter app." -ForegroundColor Green

