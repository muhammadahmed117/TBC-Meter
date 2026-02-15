Write-Host "Creating API Key..." -ForegroundColor Cyan
$token = (gcloud auth print-access-token).Trim()
$project = (gcloud config get-value project 2>$null).Trim()
if (-not $project) { $project = "gen-lang-client-0884994398" }

Write-Host "Project: $project"

$url = "https://apikeys.googleapis.com/v2/projects/$project/locations/global/keys"
$headers = @{ "Authorization" = "Bearer $token"; "Content-Type" = "application/json" }
$body = @{ displayName = "TBC-App"; restrictions = @{ apiTargets = @( @{ service = "generativelanguage.googleapis.com" }) }} | ConvertTo-Json -Depth 5

try {
    $result = Invoke-RestMethod -Uri $url -Method Post -Headers $headers -Body $body
    $keyPath = $result.name
    $keyUrl = "https://apikeys.googleapis.com/v2/$keyPath/keyString"
    $keyData = Invoke-RestMethod -Uri $keyUrl -Method Get -Headers $headers
    $apiKey = $keyData.keyString
    
    Write-Host "API Key: $apiKey" -ForegroundColor Green
    
    $config = "class ApiKeys {`n  static const String geminiApiKey = '$apiKey';`n  static const String googlePlacesApiKey = '$apiKey';`n}"
    Set-Content -Path "flutter_tbc_app_final\lib\config\api_keys.dart" -Value $config
    
    Write-Host "Config updated!" -ForegroundColor Green
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}
