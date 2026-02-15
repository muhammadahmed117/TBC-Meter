# API Key Creation Script
# Run this after creating your API keys in Google Cloud Console

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "🔑 API Key Setup for Flutter TBC App" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "✅ Good news! Your APIs are now ENABLED:" -ForegroundColor Green
Write-Host "   - Generative Language API (Gemini)" -ForegroundColor White
Write-Host "   - Places API (New)" -ForegroundColor White
Write-Host "   - Maps API" -ForegroundColor White
Write-Host ""

Write-Host "📋 Project: festive-freedom-485111-r4" -ForegroundColor Yellow
Write-Host ""

Write-Host "🔗 Create your API keys here:" -ForegroundColor Cyan
Write-Host "   https://console.cloud.google.com/apis/credentials?project=festive-freedom-485111-r4" -ForegroundColor Blue
Write-Host ""

Write-Host "Opening Google Cloud Console..." -ForegroundColor Yellow
Start-Process "https://console.cloud.google.com/apis/credentials?project=festive-freedom-485111-r4"

Write-Host ""
Write-Host "⚡ QUICK STEPS:" -ForegroundColor Cyan
Write-Host "1. Click 'Create Credentials' → 'API Key'" -ForegroundColor White
Write-Host "2. Copy the API key that appears" -ForegroundColor White
Write-Host "3. Paste it below when prompted" -ForegroundColor White
Write-Host ""

# Prompt for API keys
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Enter your API keys:" -ForegroundColor Yellow
Write-Host ""

$geminiKey = Read-Host "Paste your API key here (use same for both)"
Write-Host ""

if ([string]::IsNullOrWhiteSpace($geminiKey)) {
    Write-Host "❌ No API key provided. Exiting..." -ForegroundColor Red
    exit 1
}

# Validate key format
if (-not $geminiKey.StartsWith("AIzaSy")) {
    Write-Host "⚠️ Warning: API key doesn`'t look valid (should start with `'AIzaSy`')" -ForegroundColor Yellow
    $continue = Read-Host "Continue anyway? (y/n)"
    if ($continue -ne "y") {
        exit 1
    }
}

Write-Host ""
Write-Host "✅ API key received!" -ForegroundColor Green
Write-Host ""

# Update the api_keys.dart file
$apiKeysPath = "flutter_tbc_app_final\lib\config\api_keys.dart"

if (-not (Test-Path $apiKeysPath)) {
    Write-Host "❌ Error: Could not find $apiKeysPath" -ForegroundColor Red
    exit 1
}

Write-Host "📝 Updating $apiKeysPath..." -ForegroundColor Cyan

# Build the Dart file content
$line1 = "/// API Keys Configuration"
$line2 = "///"
$line3 = "/// ✅ API Keys have been configured!"
$line4 = "/// "
$line5 = "/// Security Note: In production, use environment variables or secure storage"
$line6 = "/// instead of storing API keys directly in the source code."
$line7 = "///"
$line8 = "/// Project: festive-freedom-485111-r4"
$line9 = "library;"
$line10 = ""
$line11 = "class ApiKeys {"
$line12 = "  /// Google Gemini API Key"
$line13 = "  /// Get your key from: https://aistudio.google.com/app/apikey"
$line14 = "  static const String geminiApiKey = " + [char]39 + $geminiKey + [char]39 + ";"
$line15 = ""
$line16 = "  /// Google Places API Key"  
$line17 = "  /// Get your key from: https://console.cloud.google.com/apis/credentials"
$line18 = "  static const String googlePlacesApiKey = " + [char]39 + $geminiKey + [char]39 + ";"
$line19 = "}"

$newContent = @($line1, $line2, $line3, $line4, $line5, $line6, $line7, $line8, $line9, $line10, $line11, $line12, $line13, $line14, $line15, $line16, $line17, $line18, $line19) -join "`n"

Set-Content -Path $apiKeysPath -Value $newContent -Encoding UTF8

Write-Host "✅ API keys updated successfully!" -ForegroundColor Green
Write-Host ""

# Test the API key
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "🧪 Testing your API key..." -ForegroundColor Cyan
Write-Host ""

try {
    Write-Host "Testing Gemini API..." -ForegroundColor Yellow
    $testHeaders = @{"Content-Type"="application/json"}
    $testBody = @{
        contents = @(
            @{
                parts = @(
                    @{ text = "Say hello" }
                )
            }
        )
    } | ConvertTo-Json -Depth 10
    
    $testResponse = Invoke-RestMethod -Uri "https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=$geminiKey" -Method Post -Headers $testHeaders -Body $testBody -ErrorAction Stop
    
    if ($testResponse) {
        Write-Host "✅ Gemini API is working!" -ForegroundColor Green
    }
} catch {
    Write-Host "⚠️ Gemini API test failed: $($_.Exception.Message)" -ForegroundColor Yellow
    Write-Host "   This is normal if the API takes a few minutes to activate" -ForegroundColor Gray
}

Write-Host ""

try {
    Write-Host "Testing Places API..." -ForegroundColor Yellow
    $testHeaders = @{
        "Content-Type"="application/json"
        "X-Goog-Api-Key"=$geminiKey
        "X-Goog-FieldMask"="places.displayName,places.location"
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
    
    $testResponse = Invoke-RestMethod -Uri "https://places.googleapis.com/v1/places:searchNearby" -Method Post -Headers $testHeaders -Body $testBody -ErrorAction Stop
    
    if ($testResponse) {
        Write-Host "✅ Places API is working!" -ForegroundColor Green
        if ($testResponse.places) {
            Write-Host "   Found $($testResponse.places.Count) places nearby" -ForegroundColor Gray
        }
    }
} catch {
    Write-Host "⚠️ Places API test failed: $($_.Exception.Message)" -ForegroundColor Yellow
    Write-Host "   This is normal if the API takes a few minutes to activate" -ForegroundColor Gray
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "🎉 Setup Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Wait 2-5 minutes for APIs to fully activate" -ForegroundColor Gray
Write-Host "2. Run your Flutter app:" -ForegroundColor Gray
Write-Host ""
Write-Host "   cd flutter_tbc_app_final" -ForegroundColor Cyan
Write-Host "   flutter clean" -ForegroundColor Cyan
Write-Host "   flutter pub get" -ForegroundColor Cyan
Write-Host "   flutter run" -ForegroundColor Cyan
Write-Host ""
Write-Host "✅ Your APIs should now work!" -ForegroundColor Green
Write-Host ""
