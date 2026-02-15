# Firebase Configuration - SHA-1 Fingerprint Registration

## CRITICAL: Add SHA-1 to Firebase Console

The app is failing with `CONFIGURATION_NOT_FOUND` error because your app's SHA-1 fingerprint is not registered in the Firebase Console.

### Your SHA-1 Fingerprint (for this app):

```
C3:54:7B:BF:E7:CD:BC:C9:E0:65:F7:A6:47:5A:35:0C:F3:51:3E:CE
```

### Steps to Register:

1. **Go to Firebase Console:**
   - Open: https://console.firebase.google.com/
   - Select Project: `flutter-tbc-app-final`

2. **Navigate to Android App Settings:**
   - Settings (gear icon) ⚙️ in top-left
   - Select "Project Settings"
   - Go to "Your apps" tab
   - Click on your Android app (com.example.flutter_tbc_app_final)

3. **Add SHA-1 Fingerprint:**
   - Under "SHA certificate fingerprints"
   - Click "Add fingerprint"
   - Paste: `C3:54:7B:BF:E7:CD:BC:C9:E0:65:F7:A6:47:5A:35:0C:F3:51:3E:CE`
   - Click "Save"

4. **Download New google-services.json:**
   - After saving, download the updated google-services.json
   - Replace the file at: `android/app/google-services.json`

5. **Run the App:**
   ```bash
   flutter clean
   flutter pub get
   flutter run -d F66TQGG6C6AMYXBU
   ```

### If Still Not Working:

The app has `appVerificationDisabledForTesting` enabled as a temporary workaround. But to properly fix:

1. Make sure Firestore API is enabled in Google Cloud Console
2. Make sure Firestore database exists in test mode
3. Verify the SHA-1 is correctly copied (no extra spaces)

### Test the Fix:

Once SHA-1 is registered:

1. Sign up with a new email
2. Enter OTP (check console logs for OTP code)
3. You should see: `✅ Firebase signInWithEmailAndPassword successful`
4. Then navigate to MainAppScreen

The error `[firebase_auth/unknown] An internal error has occurred. [ CONFIGURATION_NOT_FOUND ]` will be resolved once SHA-1 is properly registered.
