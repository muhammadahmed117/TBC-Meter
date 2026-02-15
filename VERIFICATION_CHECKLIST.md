# Pre-Launch Verification Checklist

## Firebase Configuration

- [ ] Firebase project created at https://firebase.google.com
- [ ] Android app registered in Firebase Console
- [ ] `google-services.json` downloaded
- [ ] `google-services.json` placed in `flutter_tbc_app_final/android/app/`
- [ ] Authentication enabled:
  - [ ] Email/Password sign-in method enabled
  - [ ] Google sign-in method enabled
- [ ] Firestore Database created
- [ ] Firestore Security Rules updated and published

## Gmail Configuration

- [ ] 2-Step Verification enabled on Gmail account
- [ ] App Password generated (16 characters)
- [ ] App Password copied to `lib/services/auth_service.dart`
  - [ ] Line ~23: `gmailEmail` updated
  - [ ] Line ~24: `gmailPassword` updated

## Code Setup

- [ ] `lib/services/auth_service.dart` - Gmail credentials updated
- [ ] `lib/screens/auth_screen.dart` - No errors
- [ ] `lib/screens/otp_verification_screen.dart` - No errors
- [ ] `lib/screens/main_app_screen.dart` - No errors
- [ ] `pubspec.yaml` - All Firebase packages installed
  - [ ] firebase_core: ^2.24.0
  - [ ] firebase_auth: ^4.14.0
  - [ ] cloud_firestore: ^4.13.0
  - [ ] google_sign_in: ^6.1.0
  - [ ] mailer: ^6.1.0

## Build & Run

- [ ] Run `flutter clean` ✓
- [ ] Run `flutter pub get` ✓
- [ ] Run `flutter run`
- [ ] App launches to Sign-In screen
- [ ] No compilation errors
- [ ] Device connected: `adb devices`

## Testing - Sign-Up Flow

- [ ] Click "Don't have account? Sign Up"
- [ ] Enter test email: `testuser@example.com`
- [ ] Enter password: `Test@123456` (6+ chars)
- [ ] Click "Continue with Email"
- [ ] OTP email received in Gmail inbox
- [ ] Copy 6-digit code from email
- [ ] Paste OTP in app
- [ ] Successfully signed up
- [ ] Redirected to Home screen

## Testing - Sign-In Flow

- [ ] Sign out (if needed)
- [ ] Enter same email: `testuser@example.com`
- [ ] Enter same password: `Test@123456`
- [ ] Click "Sign In"
- [ ] Successfully signed in
- [ ] Home screen displays

## Testing - Google Sign-In

- [ ] Sign out
- [ ] Click "Sign in with Google"
- [ ] Select Google account
- [ ] Grant permissions
- [ ] Successfully signed in
- [ ] New user created in Firebase Auth

## Testing - Home Dashboard

- [ ] Welcome message displays
- [ ] Three tabs visible: Home, History, Profile
- [ ] Temperature/HR/BP cards visible
- [ ] "Record Health Data" button present
- [ ] History tab shows records (if any)
- [ ] Profile tab shows email and logout button

## Firestore Verification

- [ ] Go to Firebase Console → Firestore
- [ ] Check `users/` collection exists
- [ ] Check user document has correct UID
- [ ] Check user data includes:
  - [ ] `email` field
  - [ ] `lastLogin` timestamp
  - [ ] `createdAt` timestamp
- [ ] Check `otp_records/` sub-collection (if OTP used)
  - [ ] Contains `otp` and `expiresAt` fields

---

## If Issues Occur

### App won't build

```bash
flutter clean
flutter pub get
rm -r build/
flutter run
```

### OTP not received

- Check Gmail spam folder
- Verify Gmail app password (not account password)
- Check `lib/services/auth_service.dart` has correct credentials
- Verify 2-Step Verification is enabled on Gmail

### Firebase connection fails

- Verify `google-services.json` is in correct location
- Check Firestore Database is created and running
- Verify Security Rules are published
- Try `flutter clean && flutter pub get`

### Google Sign-In fails

- Verify Google sign-in enabled in Firebase Console
- Check device has Google Play Services installed
- Try signing in again

---

## Completion Status

Once all checkboxes are ✓, your authentication system is ready for:

- Production deployment
- User testing
- Integration with Bluetooth devices
- Health record tracking

🎉 **You're ready to go live!**
