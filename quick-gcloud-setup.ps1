# Alternative Google Cloud Setup using MSI or direct executable

Write-Host "Setting up Google Cloud authentication..." -ForegroundColor Cyan

# Method 1: Check if gcloud exists in PATH
$gcloudTest = Get-Command gcloud -ErrorAction SilentlyContinue
if ($gcloudTest) {
    Write-Host "gcloud found in PATH!" -ForegroundColor Green
    & gcloud --version
}
else {
    Write-Host "gcloud not found in PATH" -ForegroundColor Yellow
    Write-Host "`nDownloading official Google Cloud SDK installer..." -ForegroundColor Cyan
    
    # Download MSI installer to temp
    $tempDir = [System.IO.Path]::GetTempPath()
    $installerPath = Join-Path $tempDir "google-cloud-sdk-installer.msi"
    
    Write-Host "Downloading to: $installerPath" -ForegroundColor Yellow
    
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        $url = "https://dl.google.com/dl/cloudsdk/channels/rapid/GoogleCloudSDKInstaller.exe"
        
        $WebClient = New-Object System.Net.WebClient
        $WebClient.DownloadFile($url, $installerPath)
        
        if (Test-Path $installerPath) {
            Write-Host "Download complete! Running installer..." -ForegroundColor Green
            Start-Process -FilePath $installerPath -Wait
            
            # Refresh PATH
            $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")
            
            Write-Host "`nVerifying installation..." -ForegroundColor Cyan
            & gcloud --version
        }
    }
    catch {
        Write-Host "Error downloading installer: $_" -ForegroundColor Red
    }
}

# Once gcloud is available
Write-Host "`n`nInitializing Google Cloud..." -ForegroundColor Cyan

try {
    Write-Host "Step 1: Initialize gcloud configuration..." -ForegroundColor Yellow
    & gcloud init
    
    Write-Host "`nStep 2: Authenticate with Google..." -ForegroundColor Yellow
    & gcloud auth login
    
    Write-Host "`nStep 3: Set up application default credentials..." -ForegroundColor Yellow
    & gcloud auth application-default login
    
    Write-Host "`n`nConfiguration complete!" -ForegroundColor Green
    Write-Host "Your Google Cloud credentials are ready!" -ForegroundColor Green
    
    # Display current settings
    Write-Host "`n`nCurrent Settings:" -ForegroundColor Cyan
    & gcloud config list
    
    Write-Host "`nAuthenticated Accounts:" -ForegroundColor Cyan
    & gcloud auth list
}
catch {
    Write-Host "Error during setup: $_" -ForegroundColor Red
}
