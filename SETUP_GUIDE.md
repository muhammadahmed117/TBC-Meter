# Complete Setup Guide

## Step 1: Firebase Project Creation (5 minutes)

### 1.1 Create Firebase Project

1. Go to https://firebase.google.com
2. Click **"Get Started"** or go to Firebase Console
3. Click **"Create a project"**
   - Project name: `flutter_tbc_app_final` (or your preferred name)
   - Uncheck "Enable Google Analytics" (for simplicity)
   - Click **Create**

### 1.2 Register Android App

1. In Firebase Console, click **"Add App"** → **Android**
2. Android package name: `com.example.flutter_tbc_app_final`
3. App nickname: `Flutter TBC App`
4. Leave Debug signing certificate blank for now
5. Click **Register app**
6. **Download** `google-services.json`
7. Place it in: `flutter_tbc_app_final/android/app/`

### 1.3 Enable Authentication

1. In Firebase Console, go to **Authentication**
2. Click **Get Started**
3. Enable:
   - ✅ **Email/Password** (Sign-in method)
   - ✅ **Google** (Sign-in method)
4. For Google, you'll need your project's Web Client ID

### 1.4 Create Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click **Create database**
3. Start in **Test mode** (for development)
4. Choose region: **us-central1** (or closest to you)
5. Click **Create**

### 1.5 Update Security Rules

1. In Firestore, go to **Rules** tab
2. Replace with:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{uid} {
      allow read, write: if request.auth.uid == uid;
      match /health_records/{record} {
        allow read, write: if request.auth.uid == uid;
      }
      match /otp_records/{otp} {
        allow read, write: if request.auth.uid == uid;
      }
    }
  }
}
```

3. Click **Publish**

---

## Step 2: Gmail App Password Setup (5 minutes)

### 2.1 Enable 2-Step Verification

1. Go to https://myaccount.google.com
2. Click **Security** (left sidebar)
3. Find **2-Step Verification**
4. Click **Get Started** or **Enable**
5. Follow steps (you'll need to verify via phone)

### 2.2 Generate App Password

1. Back in Security settings
2. Scroll to **App passwords**
3. Select: **Mail** and **Windows Computer**
4. Click **Generate**
5. Copy the **16-character password** (spaces will be removed)
6. Example: `abcd efgh ijkl mnop` → `abcdefghijklmnop`

### 2.3 Update Auth Service

1. Open: `lib/services/auth_service.dart`
2. Find line ~23:

```dart
final String gmailEmail = 'your_email@gmail.com';
final String gmailPassword = 'your_app_password';
```

3. Replace:
   - `your_email@gmail.com` → Your actual Gmail (e.g., `myemail@gmail.com`)
   - `your_app_password` → Your 16-char app password (no spaces)

---

## Step 3: Verify google-services.json Placement

✓ File should be at:

```
flutter_tbc_app_final/android/app/google-services.json
```

Check:

```powershell
ls flutter_tbc_app_final/android/app/google-services.json
```

---

## Step 4: Run the App

```bash
cd flutter_tbc_app_final
flutter clean
flutter pub get
flutter run
```

The app should now:

1. Show **Sign-In Screen** (first screen)
2. Allow you to sign up with email + OTP
3. Verify OTP from Gmail
4. Sign in with email/password
5. Alternative: Sign in with Google
6. See dashboard with health records

---

## Step 5: Test Flows

### Test Sign-Up Flow:

1. Tap **"Don't have an account? Sign Up"**
2. Enter email: `test@example.com`
3. Enter password: `Test@123456` (6+ chars)
4. Tap **"Continue with Email"**
5. Check Gmail for 6-digit OTP
6. Enter OTP code
7. Should be signed in!

### Test Sign-In Flow:

1. Use email/password you just created
2. Tap **"Sign In"**
3. Should show dashboard

### Test Google Sign-In:

1. Tap **"Sign in with Google"**
2. Select Google account
3. Grant permissions
4. Should be signed in!

---

## Troubleshooting

### "Invalid firebase config"

- ✓ Verify `google-services.json` is in `android/app/`
- ✓ Run `flutter clean` and try again

### "OTP not received"

- ✓ Check Gmail spam folder
- ✓ Verify Gmail credentials in `auth_service.dart`
- ✓ Verify Gmail app password (not account password)

### "Sign in fails"

- ✓ Check Firestore is running (Console → Firestore)
- ✓ Check security rules are published
- ✓ Verify user was created in Firebase Auth Console

### App crashes on startup

- ✓ Run `flutter clean && flutter pub get`
- ✓ Check Android SDK version 21+
- ✓ Check device has internet connection

---

## Time Estimate

- Firebase setup: 5 minutes
- Gmail setup: 5 minutes
- Configuration: 3 minutes
- **Total: ~13 minutes to production!**

After completion, you'll have a fully functional authentication system with:

- ✅ Email/Password sign-up with OTP verification
- ✅ Email/Password sign-in
- ✅ Google Sign-In
- ✅ 5-day health records auto-delete
- ✅ Beautiful responsive UI
