# Setup Google Maps & Firebase with 70127454@student.uol.edu.pk

## Step 1: Get SHA-1 Fingerprint for Android

Run this command in PowerShell (in your flutter project folder):

```powershell
keytool -list -v -keystore $env:USERPROFILE\.android\debug.keystore -alias androiddebugkey -storepass android -keypass android
```

Copy the **SHA1** value (looks like: `AA:BB:CC:DD:EE:FF:00:11:22:33:44:55:66:77:88:99:AA:BB:CC:DD`)

---

## Step 2: Create Google Cloud Project

1. Go to [https://console.cloud.google.com/](https://console.cloud.google.com/)
2. **Sign in with: `70127454@student.uol.edu.pk`**
3. Click **"Create Project"**
4. Project name: `Health Monitor`
5. Click **Create**
6. Wait for project to be created

---

## Step 3: Enable Google Maps SDK for Android

1. In Google Cloud Console, go to **APIs & Services** → **Library**
2. Search for **"Maps SDK for Android"**
3. Click on it → **ENABLE**
4. Go to **APIs & Services** → **Credentials**
5. Click **"Create Credentials"** → **API Key**
6. Copy the API key

---

## Step 4: Add Android App Restriction

1. In Credentials page, find your API Key
2. Click on it to edit
3. Under "Application restrictions":
   - Select **"Android apps"**
   - Click **"Add package name and fingerprint"**
   - Package name: `com.example.flutter_tbc_app_final`
   - SHA-1 fingerprint: (paste the one from Step 1)
4. Click **Save**

---

## Step 5: Update AndroidManifest.xml

In file: `android/app/src/main/AndroidManifest.xml`

Replace this line:

```xml
android:value="PASTE_YOUR_KEY_HERE" />
```

With your API key:

```xml
android:value="YOUR_API_KEY_HERE" />
```

---

## Step 6: Setup Firebase

1. Go to [https://console.firebase.google.com/](https://console.firebase.google.com/)
2. **Sign in with: `70127454@student.uol.edu.pk`**
3. Click **"Add project"**
4. Project name: `Health Monitor`
5. Continue through setup (enable Google Analytics optional)
6. Click **Create project**

---

## Step 7: Add Android App to Firebase

1. In Firebase Console, click **"Android"** icon
2. Package name: `com.example.flutter_tbc_app_final`
3. App nickname: `Health Monitor`
4. SHA-1 from Step 1: (paste it)
5. Register app
6. Download `google-services.json`
7. Place it in: `android/app/google-services.json`

---

## Step 8: Update build.gradle

File: `android/build.gradle.kts`

Add this in the **plugins section** (at top):

```kotlin
id("com.google.gms.google-services") version "4.3.15" apply false
```

File: `android/app/build.gradle.kts`

Add this at the **end** before closing brace:

```kotlin
apply(plugin = "com.google.gms.google-services")
```

---

## Step 9: Test Build

```powershell
cd C:\Users\s\Desktop\new_app\flutter_tbc_app_final

# Clean build
flutter clean

# Get dependencies
flutter pub get

# Run app
flutter run -d F66TQGG6C6AMYXBU
```

---

## Checklist

- [ ] SHA-1 fingerprint copied
- [ ] Google Cloud project created with `70127454@student.uol.edu.pk`
- [ ] Google Maps SDK enabled
- [ ] API key created and restricted
- [ ] API key added to AndroidManifest.xml
- [ ] Firebase project created with `70127454@student.uol.edu.pk`
- [ ] Android app registered in Firebase
- [ ] google-services.json downloaded and placed in android/app/
- [ ] build.gradle files updated
- [ ] flutter clean & flutter pub get run
- [ ] App tested on device

---

## If You Get Errors

**Error: "API key not valid"**

- Verify API key in AndroidManifest.xml is correct
- Check SHA-1 matches in Google Cloud Console

**Error: "Maps not loading"**

- Rebuild: `flutter clean && flutter pub get && flutter run`
- Check API key is enabled in Google Cloud

**Error: "Firebase not working"**

- Ensure google-services.json is in correct location
- Check build.gradle has the google-services plugin applied

---

Need help with any step? Let me know which part is unclear!
