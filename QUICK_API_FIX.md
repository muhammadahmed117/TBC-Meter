# ⚡ QUICK FIX - APIs Not Working

## 🔴 PROBLEM

Your APIs are not working! Tests show:

- ❌ **Gemini API**: 404 Not Found
- ❌ **Google Places API**: 403 Forbidden

## ✅ QUICK SOLUTION (5 minutes)

### Step 1: Get Gemini API Key

1. Go to: **https://aistudio.google.com/app/apikey**
2. Click "Create API Key"
3. Copy the key (starts with `AIzaSy...`)

### Step 2: Get Places API Key

1. Go to: **https://console.cloud.google.com/**
2. Create or select a project
3. Click "APIs & Services" → "Library"
4. Search and **Enable** these:
   - **Places API (New)**
   - **Maps JavaScript API**
5. Go to "Credentials" → "Create Credentials" → "API Key"
6. Copy the key

### Step 3: Update Your Code

Open: `flutter_tbc_app_final\lib\config\api_keys.dart`

Replace the placeholder keys:

```dart
class ApiKeys {
  static const String geminiApiKey = 'PASTE_YOUR_GEMINI_KEY_HERE';
  static const String googlePlacesApiKey = 'PASTE_YOUR_PLACES_KEY_HERE';
}
```

### Step 4: Run Your App

```powershell
cd flutter_tbc_app_final
flutter clean
flutter pub get
flutter run
```

## 📋 VERIFICATION

Your APIs are working when you see these console messages:

- ✅ `Gemini Health Service initialized with API key`
- ✅ `Successfully parsed X hospitals`

Your APIs are NOT working when you see:

- ⚠️ `WARNING: API key not configured or invalid!`
- ⚠️ `Falling back to mock data...`

## 🆘 NEED MORE HELP?

See the detailed guide: **FIX_APIs_NOW.md**

## 💡 TIP: Use Same Key for Both (Quick Test)

You can use the same API key for both services:

1. Create ONE key at: https://aistudio.google.com/app/apikey
2. Use it for both `geminiApiKey` and `googlePlacesApiKey`
3. Just make sure to enable all APIs in Google Cloud Console

---

**What was fixed:**

- ✅ Added centralized API key configuration
- ✅ Added helpful error messages when APIs fail
- ✅ Added fallback to mock data when APIs not available
- ✅ Updated code to detect invalid/expired API keys
- ✅ Created detailed setup guides
