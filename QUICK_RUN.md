# Setup Instructions - QUICK START

## ⚡ Quick Setup (Without Firebase First - For Testing)

If you want to test the UI **without Firebase setup**, do this:

### Option 1: Test UI Only (No Backend)

```bash
cd flutter_tbc_app_final
flutter clean
flutter pub get
flutter run
```

This will show you the Sign-In screen and UI flows. Firebase will error but you can see the interface.

---

## 🔥 Full Setup With Firebase

### Step 1: Create Firebase Project (5 min)

1. Go to https://firebase.google.com
2. Click "Create a project"
3. Name: `flutter_tbc_app`
4. Skip Google Analytics
5. Click **Create**

### Step 2: Add Android App (3 min)

1. Click **Add App** → **Android**
2. Package name: `com.example.flutter_tbc_app_final`
3. App nickname: `Flutter TBC`
4. **Download** `google-services.json`
5. Place file in: `flutter_tbc_app_final/android/app/`

### Step 3: Enable Authentication (2 min)

1. Go to **Authentication**
2. Click **Get Started**
3. Enable **Email/Password**
4. Enable **Google**

### Step 4: Create Firestore (2 min)

1. Go to **Firestore Database**
2. Click **Create database**
3. **Test mode** (for development)
4. Region: **us-central1**

### Step 5: Add Security Rules (1 min)

Go to **Rules** tab, paste this:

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

Click **Publish**.

### Step 6: Gmail OTP Setup (5 min)

1. Go to https://myaccount.google.com
2. **Security** tab
3. Enable **2-Step Verification**
4. Generate **App Password** (Mail, Windows Computer)
5. Copy 16-character password

### Step 7: Update Code

Edit: `lib/services/auth_service.dart`

Find these lines (~23-24):

```dart
final String gmailEmail = 'your_email@gmail.com';
final String gmailPassword = 'your_app_password';
```

Replace:

- `your_email@gmail.com` → Your actual Gmail
- `your_app_password` → Your 16-char app password

### Step 8: Run App

```bash
cd flutter_tbc_app_final
flutter clean
flutter pub get
flutter run
```

---

## ✅ Test the App

### Sign Up Flow

1. Tap "Don't have account? Sign Up"
2. Email: `test@example.com`
3. Password: `Test@123456`
4. Tap "Continue with Email"
5. Check Gmail for 6-digit code
6. Enter OTP
7. ✓ Signed in!

### Sign In Flow

1. Email: `test@example.com`
2. Password: `Test@123456`
3. ✓ Signed in!

### Google Sign-In

1. Tap "Sign in with Google"
2. Select account
3. Grant permissions
4. ✓ Signed in!

---

## 📊 Verify in Firebase Console

After testing, check:

- **Authentication** → See your test user
- **Firestore** → See `users/` collection with your data
- **Firestore** → See `otp_records/` with OTP logs

---

## ⏱️ Timeline

- Firebase: 10 min
- Gmail setup: 5 min
- Code update: 2 min
- Testing: 5 min
- **Total: ~22 min to full working app**

---

## 🆘 Troubleshooting

**App crashes immediately?**

```bash
flutter clean && flutter pub get && flutter run
```

**OTP not received?**

- Check Gmail spam folder
- Verify 2-Step Verification is on
- Check app password is correct (not account password)

**Firebase connection fails?**

- Verify `google-services.json` exists in `android/app/`
- Verify Firestore database is created
- Check Security Rules are published

**Ready?** Start with Firebase setup above! 🚀
