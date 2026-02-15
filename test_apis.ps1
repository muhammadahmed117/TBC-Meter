# API Testing Script - TBC Health Monitoring App

Write-Host "🔍 Testing API Keys..." -ForegroundColor Cyan
Write-Host ""

# API Keys from your configuration
$GEMINI_API_KEY = "AIzaSyAMXdMq3jPnYman3ZpuvWSGiKPGQ_bmcSU"
$PLACES_API_KEY = "AIzaSyD1Su-AZ16bK7TepsIKSr7aPqyGFFMfWEE"

# Test 1: Google Gemini API
Write-Host "1. Testing Gemini API..." -ForegroundColor Yellow
try {
    $geminiUrl = "https://generativelanguage.googleapis.com/v1/models/gemini-pro:generateContent?key=$GEMINI_API_KEY"
    $geminiBody = @{
        contents = @(
            @{
                parts = @(
                    @{
                        text = "Say hello"
                    }
                )
            }
        )
    } | ConvertTo-Json -Depth 10

    $geminiResponse = Invoke-RestMethod -Uri $geminiUrl -Method Post -Body $geminiBody -ContentType "application/json" -ErrorAction Stop
    Write-Host "   ✅ Gemini API is working!" -ForegroundColor Green
} catch {
    Write-Host "   ❌ Gemini API failed: $($_.Exception.Message)" -ForegroundColor Red
    if ($_.Exception.Response) {
        $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
        $responseBody = $reader.ReadToEnd()
        Write-Host "   Error details: $responseBody" -ForegroundColor Red
    }
}

Write-Host ""

# Test 2: Google Places API (New API v1)
Write-Host "2. Testing Google Places API v1..." -ForegroundColor Yellow
try {
    $placesUrl = "https://places.googleapis.com/v1/places:searchNearby"
    $placesHeaders = @{
        "Content-Type" = "application/json"
        "X-Goog-Api-Key" = $PLACES_API_KEY
        "X-Goog-FieldMask" = "places.displayName,places.location"
    }
    $placesBody = @{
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

    $placesResponse = Invoke-RestMethod -Uri $placesUrl -Method Post -Headers $placesHeaders -Body $placesBody -ErrorAction Stop
    Write-Host "   ✅ Places API is working!" -ForegroundColor Green
    if ($placesResponse.places) {
        Write-Host "   Found $($placesResponse.places.Count) places" -ForegroundColor Green
    }
} catch {
    Write-Host "   ❌ Places API failed: $($_.Exception.Message)" -ForegroundColor Red
    if ($_.Exception.Response) {
        $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
        $responseBody = $reader.ReadToEnd()
        Write-Host "   Error details: $responseBody" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "🔧 TROUBLESHOOTING GUIDE" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "If APIs are not working, follow these steps:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Enable APIs in Google Cloud Console:" -ForegroundColor White
Write-Host "   - Go to: https://console.cloud.google.com/" -ForegroundColor Cyan
Write-Host "   - Select your project" -ForegroundColor White
Write-Host "   - Go to 'APIs & Services' > 'Library'" -ForegroundColor White
Write-Host "   - Enable these APIs:" -ForegroundColor White
Write-Host "     * Places API (New)" -ForegroundColor Green
Write-Host "     * Maps JavaScript API" -ForegroundColor Green
Write-Host "     * Generative Language API (Gemini)" -ForegroundColor Green
Write-Host ""
Write-Host "2. Check API Key Restrictions:" -ForegroundColor White
Write-Host "   - Go to 'APIs & Services' > 'Credentials'" -ForegroundColor White
Write-Host "   - Edit your API key" -ForegroundColor White
Write-Host "   - Under 'API restrictions', select:" -ForegroundColor White
Write-Host "     * Places API (New)" -ForegroundColor Green
Write-Host "     * Generative Language API" -ForegroundColor Green
Write-Host ""
Write-Host "3. Create New API Keys if needed:" -ForegroundColor White
Write-Host "   - Click 'Create Credentials' > 'API Key'" -ForegroundColor White
Write-Host "   - Copy the new key" -ForegroundColor White
Write-Host "   - Update lib/config/api_keys.dart" -ForegroundColor White
Write-Host ""
