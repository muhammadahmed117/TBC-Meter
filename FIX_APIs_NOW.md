# 🔧 FIX YOUR APIs - Step by Step Guide

## ⚠️ PROBLEM IDENTIFIED

Your APIs are not working because:

1. **Gemini API**: Returns 404 (API not enabled or invalid key)
2. **Google Places API**: Returns 403 Forbidden (API not enabled or invalid key)

---

## ✅ SOLUTION - Follow These Steps

### STEP 1: Go to Google Cloud Console

1. Open: **https://console.cloud.google.com/**
2. Sign in with your Google account
3. Select or create a project

---

### STEP 2: Enable Required APIs

1. In the left menu, click **"APIs & Services"** → **"Library"**

2. Search and Enable these APIs **(Click ENABLE button)**:

   **For Places/Maps:**
   - ✅ **Places API (New)**
   - ✅ **Maps JavaScript API**
   - ✅ **Geocoding API**
   - ✅ **Directions API**

   **For Gemini AI:**
   - ✅ **Generative Language API** (for Gemini)

3. Wait for each API to be enabled (takes 2-5 minutes)

---

### STEP 3: Create New API Keys

#### Option A: Create Separate Keys (Recommended)

**For Maps/Places:**

1. Go to **"APIs & Services"** → **"Credentials"**
2. Click **"Create Credentials"** → **"API Key"**
3. Copy the key immediately (starts with `AIzaSy...`)
4. Click **"Restrict Key"**
5. Under **"API restrictions"**, select:
   - Places API (New)
   - Maps JavaScript API
   - Geocoding API
   - Directions API
6. Click **Save**

**For Gemini:**

1. Go to **https://aistudio.google.com/app/apikey**
2. Click **"Create API Key"**
3. Select your Google Cloud project
4. Copy the key

#### Option B: Use One Key for Everything

1. Go to **"APIs & Services"** → **"Credentials"**
2. Click **"Create Credentials"** → **"API Key"**
3. Copy the key
4. **Don't restrict it** (or select all APIs above)

---

### STEP 4: Update Your Flutter App

Open this file: **`flutter_tbc_app_final\lib\config\api_keys.dart`**

Replace the API keys:

```dart
class ApiKeys {
  /// Google Gemini API Key
  static const String geminiApiKey = 'YOUR_NEW_GEMINI_KEY_HERE';

  /// Google Places API Key
  static const String googlePlacesApiKey = 'YOUR_NEW_PLACES_KEY_HERE';
}
```

---

### STEP 5: Update google_places_service.dart

Open: **`flutter_tbc_app_final\lib\services\google_places_service.dart`**

Find line 8 and update:

```dart
static const String _apiKey = 'YOUR_NEW_PLACES_KEY_HERE';
```

**OR BETTER:** Make it use the centralized config:

```dart
import '../config/api_keys.dart';

class GooglePlacesService {
  static final String _apiKey = ApiKeys.googlePlacesApiKey;
  // ... rest of code
}
```

---

### STEP 6: Test Your APIs

After updating the keys, run this command:

```powershell
cd flutter_tbc_app_final
flutter clean
flutter pub get
flutter run
```

---

## 📋 QUICK CHECKLIST

- [ ] Opened Google Cloud Console
- [ ] Enabled "Places API (New)"
- [ ] Enabled "Maps JavaScript API"
- [ ] Enabled "Generative Language API"
- [ ] Created API Key for Places/Maps
- [ ] Created API Key for Gemini (via AI Studio)
- [ ] Updated `lib/config/api_keys.dart`
- [ ] Updated `lib/services/google_places_service.dart`
- [ ] Ran `flutter clean` and `flutter pub get`
- [ ] Tested the app

---

## 🎯 GETTING API KEYS - DIRECT LINKS

### Google Places & Maps API:

1. **Enable APIs**: https://console.cloud.google.com/apis/library
2. **Create Key**: https://console.cloud.google.com/apis/credentials

### Gemini API:

1. **Get Key**: https://aistudio.google.com/app/apikey

---

## ⚡ FASTEST FIX (If in a hurry)

1. Go to: https://aistudio.google.com/app/apikey
2. Create ONE API key
3. Use it for BOTH Gemini and Places
4. Update both keys in `api_keys.dart` with the same key
5. Enable all APIs mentioned above

---

## 🔍 HOW TO VERIFY IT WORKS

After updating keys, test in PowerShell:

```powershell
# Test Gemini API
$headers = @{"Content-Type"="application/json"}
$body = '{"contents":[{"parts":[{"text":"Say hello"}]}]}'
Invoke-RestMethod -Uri "https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=YOUR_GEMINI_KEY" -Method Post -Headers $headers -Body $body

# Test Places API
$headers = @{
    "Content-Type"="application/json"
    "X-Goog-Api-Key"="YOUR_PLACES_KEY"
    "X-Goog-FieldMask"="places.displayName,places.location"
}
$body = '{"includedTypes":["hospital"],"maxResultCount":5,"rankPreference":"DISTANCE","locationRestriction":{"circle":{"center":{"latitude":31.5204,"longitude":74.3587},"radius":5000}}}'
Invoke-RestMethod -Uri "https://places.googleapis.com/v1/places:searchNearby" -Method Post -Headers $headers -Body $body
```

If you get results (not errors), it's working! ✅

---

## 💡 COMMON ISSUES

### "API not enabled"

- Go back to Google Cloud Console
- Make sure you enabled the APIs
- Wait 5 minutes for changes to propagate

### "403 Forbidden"

- Check API key restrictions
- Make sure the key has access to the APIs you're using
- Try creating a new unrestricted key for testing

### "404 Not Found"

- Wrong endpoint URL
- API not enabled in your project
- Check the API key is for the correct project

---

## 📞 NEED HELP?

If you're still having issues:

1. Check the Google Cloud Console error messages
2. Make sure billing is enabled (some APIs need it)
3. Try creating a new Google Cloud project and start fresh
