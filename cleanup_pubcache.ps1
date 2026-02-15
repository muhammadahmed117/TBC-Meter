$pattern = 'flutter_bluetooth_serial'
$pub1 = "$env:USERPROFILE\.pub-cache"
$pub2 = "$env:APPDATA\Pub\Cache"
$pub = if (Test-Path $pub1) { $pub1 } elseif (Test-Path $pub2) { $pub2 } else { $null }
Write-Host "Searching for $pattern in pub-cache locations"
if (-Not $pub) {
    Write-Host "No pub-cache found in $pub1 or $pub2"
    exit 0
}
Write-Host "Using pub-cache: $pub"
Get-ChildItem -Path $pub -Recurse -Directory -ErrorAction SilentlyContinue |
Where-Object { $_.Name -like "*$pattern*" -or $_.FullName -like "*$pattern*" } |
ForEach-Object {
    Write-Host "Removing: $($_.FullName)"
    try {
        Remove-Item -LiteralPath $_.FullName -Recurse -Force -ErrorAction Stop
    }
    catch {
        Write-Host "Failed to remove $($_.FullName): $_"
    }
}

Write-Host "Cleanup complete. Now run: flutter pub get" 
