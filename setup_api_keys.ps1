# API Key Setup - Simple Version
param(
    [string]$ApiKey = ""
)

Clear-Host

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  API Key Setup for Flutter TBC App" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Good news! Your APIs are now ENABLED:" -ForegroundColor Green
Write-Host "  - Generative Language API" -ForegroundColor White
Write-Host "  - Places API (New)" -ForegroundColor White
Write-Host "  - Maps API" -ForegroundColor White
Write-Host ""

Write-Host "Project: festive-freedom-485111-r4" -ForegroundColor Yellow
Write-Host ""

# If no API key provided as parameter, prompt for it
if ([string]::IsNullOrWhiteSpace($ApiKey)) {
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "CREATE YOUR API KEY:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Opening Google Cloud Console..." -ForegroundColor Gray
    Write-Host ""
    
    Start-Process "https://console.cloud.google.com/apis/credentials?project=festive-freedom-485111-r4"
    Start-Sleep -Seconds 2
    
    Write-Host "2. In the browser:" -ForegroundColor Gray
    Write-Host "   - Click 'Create Credentials' > 'API Key'" -ForegroundColor Gray
    Write-Host "   - Copy the API key that appears" -ForegroundColor Gray
    Write-Host "   - Come back here and paste it below" -ForegroundColor Gray
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
    
    $ApiKey = Read-Host "Paste your API key here"
}

if ([string]::IsNullOrWhiteSpace($ApiKey)) {
    Write-Host "ERROR: No API key provided!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Run the script again like this:" -ForegroundColor Yellow
    Write-Host '  .\setup_api_keys.ps1 -ApiKey "YOUR_API_KEY_HERE"' -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Or just run:" -ForegroundColor Yellow
    Write-Host "  .\setup_api_keys.ps1" -ForegroundColor Cyan
    Write-Host "  (and paste when prompted)" -ForegroundColor Gray
    exit 1
}

Write-Host ""
Write-Host "API key received: $($ApiKey.Substring(0, [Math]::Min(20, $ApiKey.Length)))..." -ForegroundColor Green
Write-Host ""

# Update the api_keys.dart file
$apiKeysPath = "flutter_tbc_app_final\lib\config\api_keys.dart"

if (-not (Test-Path $apiKeysPath)) {
    Write-Host "ERROR: Could not find $apiKeysPath" -ForegroundColor Red
    exit 1
}

Write-Host "Updating $apiKeysPath..." -ForegroundColor Cyan

# Build the Dart file content with proper escaping
$dartCode =  @"
/// API Keys Configuration
///
/// ✅ API Keys have been configured!
/// 
/// Security Note: In production, use environment variables or secure storage
/// instead of storing API keys directly in the source code.
///
/// Project: festive-freedom-485111-r4
library;

class ApiKeys {
  /// Google Gemini API Key
  /// Get your key from: https://aistudio.google.com/app/apikey
  static const String geminiApiKey = '$ApiKey';

  /// Google Places API Key
  /// Get your key from: https://console.cloud.google.com/apis/credentials
  static const String googlePlacesApiKey = '$ApiKey';
}
"@

try {
    Set-Content -Path $apiKeysPath -Value $dartCode -Encoding UTF8 -ErrorAction Stop
    Write-Host "SUCCESS: API keys updated!" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Failed to update file: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Testing your API key..." -ForegroundColor Cyan
Write-Host ""

# Test Gemini API
Write-Host "Testing Gemini API..." -ForegroundColor Yellow
try {
    $testHeaders = @{
        "Content-Type" = "application/json"
    }
    $testBody = @{
        contents = @(
            @{
                parts = @(
                    @{ text = "Say hello" }
                )
            }
        )
    } | ConvertTo-Json -Depth 10
    
    $testUrl = "https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=$ApiKey"
    $testResponse = Invoke-RestMethod -Uri $testUrl -Method Post -Headers $testHeaders -Body $testBody -ErrorAction Stop
    
    Write-Host "  SUCCESS - Gemini API is working!" -ForegroundColor Green
} catch {
    $statusCode = $_.Exception.Response.StatusCode.value__
    Write-Host "  FAILED - Error $statusCode" -ForegroundColor Red
    
    if ($statusCode -eq 403) {
        Write-Host "  Reason: API not enabled or key restricted" -ForegroundColor Yellow
        Write-Host "  Solution: Enable Generative Language API in console" -ForegroundColor Yellow
    } elseif ($statusCode -eq 404) {
        Write-Host "  Reason: Invalid endpoint or API not enabled" -ForegroundColor Yellow
    }
    
    Write-Host "  Note: May take 2-5 minutes for APIs to activate" -ForegroundColor Gray
}

Write-Host ""

# Test Places API
Write-Host "Testing Places API..." -ForegroundColor Yellow
try {
    $testHeaders = @{
        "Content-Type" = "application/json"
        "X-Goog-Api-Key" = $ApiKey
        "X-Goog-FieldMask" = "places.displayName,places.location"
    }
    $testBody = @{
        includedTypes = @("hospital")
        maxResultCount = 5
        rankPreference = "DISTANCE"
        locationRestriction = @{
            circle = @{
                center = @{
                    latitude = 31.5204
                    longitude = 74.3587
                }
                radius = 5000
            }
        }
    } | ConvertTo-Json -Depth 10
    
    $testUrl = "https://places.googleapis.com/v1/places:searchNearby"
    $testResponse = Invoke-RestMethod -Uri $testUrl -Method Post -Headers $testHeaders -Body $testBody -ErrorAction Stop
    
    Write-Host "  SUCCESS - Places API is working!" -ForegroundColor Green
    
    if ($testResponse.places) {
        Write-Host "  Found $($testResponse.places.Count) places nearby" -ForegroundColor Gray
    }
} catch {
    $statusCode = $_.Exception.Response.StatusCode.value__
    Write-Host "  FAILED - Error $statusCode" -ForegroundColor Red
    
    if ($statusCode -eq 403) {
        Write-Host "  Reason: API not enabled or key restricted" -ForegroundColor Yellow
        Write-Host "  Solution: Enable Places API (New) in console" -ForegroundColor Yellow
    } elseif ($statusCode -eq 404) {
        Write-Host "  Reason: Invalid endpoint or API not enabled" -ForegroundColor Yellow
    }
    
    Write-Host "  Note: May take 2-5 minutes for APIs to activate" -ForegroundColor Gray
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Wait 2-5 minutes if tests failed" -ForegroundColor Gray
Write-Host "2. Run your Flutter app:" -ForegroundColor Gray
Write-Host ""
Write-Host " cd flutter_tbc_app_final" -ForegroundColor Cyan
Write-Host "   flutter clean" -ForegroundColor Cyan
Write-Host "   flutter pub get" -ForegroundColor Cyan
Write-Host "   flutter run" -ForegroundColor Cyan
Write-Host ""
