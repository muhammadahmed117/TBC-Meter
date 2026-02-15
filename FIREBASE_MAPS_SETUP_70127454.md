# Google Maps & Firebase Setup for 70127454@student.uol.edu.pk

## Your SHA-1 Fingerprint

```
C3:54:7B:BF:E7:CD:BC:C9:E0:65:F7:A6:47:5A:35:0C:F3:51:3E:CE
```

**Keep this safe - you'll need it for both Google Cloud and Firebase!**

---

## Quick Setup Steps

### 1. Google Cloud Console (for Maps API)

1. Go to: https://console.cloud.google.com/
2. **Sign in with: `70127454@student.uol.edu.pk`**
3. Create new project → Name: `Health Monitor` → Create
4. Enable Google Maps SDK for Android:
   - APIs & Services → Library
   - Search: "Maps SDK for Android"
   - Click → ENABLE
5. Get API Key:
   - APIs & Services → Credentials
   - Create Credentials → API Key
   - **Copy this key**
6. Restrict the key:
   - Click on your API key to edit
   - Application restrictions: Android apps
   - Add package name and fingerprint:
     - Package name: `com.example.flutter_tbc_app_final`
     - SHA-1: `C3:54:7B:BF:E7:CD:BC:C9:E0:65:F7:A6:47:5A:35:0C:F3:51:3E:CE`
   - Save

---

### 2. Update AndroidManifest.xml

File: `android/app/src/main/AndroidManifest.xml`

Find this line:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="PASTE_YOUR_KEY_HERE" />
```

Replace `PASTE_YOUR_KEY_HERE` with your API key from Google Cloud Console.

Example:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="AIzaSyB_Zm0N-7..." />
```

---

### 3. Firebase Console (for Authentication)

1. Go to: https://console.firebase.google.com/
2. **Sign in with: `70127454@student.uol.edu.pk`**
3. Add Project → Name: `Health Monitor` → Create
4. Add Android App:
   - Click Android icon
   - Package name: `com.example.flutter_tbc_app_final`
   - App nickname: `Health Monitor`
   - SHA-1: `C3:54:7B:BF:E7:CD:BC:C9:E0:65:F7:A6:47:5A:35:0C:F3:51:3E:CE`
   - Register
5. Download `google-services.json`
6. Place in: `android/app/google-services.json`

---

### 4. Update build.gradle Files

**File: `android/build.gradle.kts`**

Add this in plugins section at top:

```kotlin
id("com.google.gms.google-services") version "4.3.15" apply false
```

**File: `android/app/build.gradle.kts`**

Add this at the very end before closing brace:

```kotlin
apply(plugin = "com.google.gms.google-services")
```

---

### 5. Test Your Setup

```powershell
cd C:\Users\s\Desktop\new_app\flutter_tbc_app_final

# Clean old build
flutter clean

# Get dependencies
flutter pub get

# Run on device
flutter run -d F66TQGG6C6AMYXBU
```

---

## Troubleshooting

**"API Key not valid"**

- Verify exact API key in AndroidManifest.xml
- Check SHA-1 matches in Google Cloud

**"Maps not loading"**

- Run: `flutter clean && flutter pub get`
- Rebuild: `flutter run -d F66TQGG6C6AMYXBU`

**"Firebase not working"**

- Ensure `google-services.json` exists in `android/app/`
- Check build.gradle has google-services plugin
- Run clean build

**"Permission denied"**

- Check device has location permission enabled
- Grant permission when app requests it

---

## Verification Checklist

- [ ] SHA-1 fingerprint copied: `C3:54:7B:BF:E7:CD:BC:C9:E0:65:F7:A6:47:5A:35:0C:F3:51:3E:CE`
- [ ] Google Cloud project created with 70127454@student.uol.edu.pk
- [ ] Maps SDK for Android enabled
- [ ] API key created and copied
- [ ] API key restricted with SHA-1 and package name
- [ ] API key added to AndroidManifest.xml
- [ ] Firebase project created with 70127454@student.uol.edu.pk
- [ ] Android app added to Firebase
- [ ] google-services.json downloaded
- [ ] google-services.json placed in android/app/
- [ ] build.gradle.kts files updated
- [ ] flutter clean && flutter pub get executed
- [ ] App builds and runs successfully

---

## Your Configuration

- **Email**: `70127454@student.uol.edu.pk`
- **SHA-1**: `C3:54:7B:BF:E7:CD:BC:C9:E0:65:F7:A6:47:5A:35:0C:F3:51:3E:CE`
- **Package Name**: `com.example.flutter_tbc_app_final`
- **Device**: `F66TQGG6C6AMYXBU` (Android 12)

---

Done! Now follow the steps above with your email. Let me know if you hit any issues!
