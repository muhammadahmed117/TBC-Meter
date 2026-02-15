# Google Cloud SDK Direct Installation
# No admin privileges required

Write-Host "🔹 Google Cloud SDK Installation Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Create installation directory in user home
$INSTALL_DIR = "$env:USERPROFILE\AppData\Local\google-cloud-sdk"
$GCLOUD_BIN = "$INSTALL_DIR\bin\gcloud.cmd"

Write-Host "`n📍 Installation directory: $INSTALL_DIR" -ForegroundColor Yellow

# Check if already installed
if (Test-Path $GCLOUD_BIN) {
    Write-Host "✅ Google Cloud SDK already installed!" -ForegroundColor Green
}
else {
    Write-Host "`n📦 Downloading Google Cloud SDK..." -ForegroundColor Cyan
    
    # Create directories
    New-Item -ItemType Directory -Path $INSTALL_DIR -Force -ErrorAction SilentlyContinue | Out-Null
    
    # Download using direct link
    $DownloadUrl = "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk-windows-x86_64-bundled-python.zip"
    $ZipFile = "$INSTALL_DIR\..\gcloud-sdk.zip"
    
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Write-Host "⬇️  Downloading from Google servers..." -ForegroundColor Yellow
        
        $WebClient = New-Object System.Net.WebClient
        $WebClient.DownloadFile($DownloadUrl, $ZipFile)
        
        if (Test-Path $ZipFile) {
            Write-Host "✅ Download complete! Extracting..." -ForegroundColor Green
            
            # Extract
            Expand-Archive -Path $ZipFile -DestinationPath "$INSTALL_DIR\.." -Force
            
            # Cleanup
            Remove-Item $ZipFile -Force
            
            Write-Host "✅ Installation complete!" -ForegroundColor Green
        }
        else {
            Write-Host "❌ Download failed!" -ForegroundColor Red
            exit 1
        }
    }
    catch {
        Write-Host "❌ Error: $_" -ForegroundColor Red
        exit 1
    }
}

# Add to PATH for current session
$env:PATH = "$INSTALL_DIR\bin;$env:PATH"

Write-Host "`n📝 Initializing gcloud..." -ForegroundColor Cyan

# Initialize without opening browser
& gcloud init --skip-diagnostics --disable-usage-reporting --quiet 2>$null

Write-Host "`n🔑 Logging into Google Cloud..." -ForegroundColor Cyan
Write-Host "A browser will open for authentication. Please sign in with your Google account." -ForegroundColor Yellow

# Authenticate
& gcloud auth login --no-launch-browser

Write-Host "`n📝 Setting up application default credentials..." -ForegroundColor Cyan
& gcloud auth application-default login --no-launch-browser

# Verify
Write-Host "`n✅ Checking authentication status..." -ForegroundColor Green
Write-Host "`nAuthenticated users:" -ForegroundColor Cyan
& gcloud auth list

Write-Host "`nCurrent configuration:" -ForegroundColor Cyan
& gcloud config list --format=text

Write-Host "`n✅ Setup complete! Google Cloud SDK is ready to use." -ForegroundColor Green
Write-Host "`n📌 Note: To persist the PATH in new terminals, add this to your PowerShell profile:" -ForegroundColor Yellow
Write-Host "`$env:PATH = `"$INSTALL_DIR\bin`"; `$env:PATH" -ForegroundColor White
