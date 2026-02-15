# ✅ API FIX CHECKLIST

## Your APIs Are Not Working! Here's What To Do:

### [ ] Step 1: Gemini API (2 min)

1. Open: https://aistudio.google.com/app/apikey
2. Click "Create API Key"
3. **Copy the key** → Save it somewhere

### [ ] Step 2: Google Places API (3 min)

1. Open: https://console.cloud.google.com/
2. Select/Create a project
3. Click "APIs & Services" → "Library"
4. **Enable these**:
   - Places API (New)
   - Maps JavaScript API
5. Go to "Credentials" → "Create Credentials" → "API Key"
6. **Copy the key** → Save it somewhere

### [ ] Step 3: Update Code (30 sec)

1. Open: `flutter_tbc_app_final\lib\config\api_keys.dart`
2. Paste your keys:

```dart
class ApiKeys {
  static const String geminiApiKey = 'PASTE_GEMINI_KEY_HERE';
  static const String googlePlacesApiKey = 'PASTE_PLACES_KEY_HERE';
}
```

3. Save file

### [ ] Step 4: Run App (1 min)

```powershell
cd flutter_tbc_app_final
flutter clean
flutter pub get
flutter run
```

### [ ] Step 5: Verify (Check console)

Look for:

- ✅ `Gemini Health Service initialized`
- ✅ `Successfully parsed X hospitals`

If you see:

- ⚠️ `WARNING: API key not configured`
- Double-check you pasted the keys correctly
- Make sure APIs are enabled

---

## 🔥 FASTEST WAY (Advanced Users)

```powershell
# Test current APIs (will fail with 403/404)
cd C:\Users\s\Desktop\new_app
$headers = @{"Content-Type"="application/json"}
$body = '{"contents":[{"parts":[{"text":"Hello"}]}]}'
Invoke-RestMethod -Uri "https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=YOUR_KEY_HERE" -Method Post -Headers $headers -Body $body
```

Replace `YOUR_KEY_HERE` with your new key. If it returns data (not error), it works!

---

## That's All! 🎉

**Total Time**: ~6 minutes  
**Files to Edit**: 1 file (`api_keys.dart`)  
**Keys Needed**: 2 keys (or use 1 key for both)

---

## 📚 More Help?

- Quick Guide: [QUICK_API_FIX.md](QUICK_API_FIX.md)
- Detailed Guide: [FIX_APIs_NOW.md](FIX_APIs_NOW.md)
- Summary: [API_FIX_SUMMARY.md](API_FIX_SUMMARY.md)
